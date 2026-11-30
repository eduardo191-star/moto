.class public Lcom/android/server/wifi/WifiConnectivityManager;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"


# static fields
.field private static final DEFAULT_SCANNING_SCHEDULE_SEC:[I

.field private static final DEFAULT_SCANNING_TYPE:[I

.field public static final INITIAL_SCAN_STATE_START:I = 0x0

.field public static final MAX_SCAN_RESTART_ALLOWED:I = 0x5


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mAllSingleScanListener:Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;

.field private mAutoJoinEnabled:Z

.field private mAutoJoinEnabledExternal:Z

.field private mAutoJoinEnabledExternalSetByDeviceAdmin:Z

.field private mAutojoinDisallowedSecurityTypes:I

.field private mCachedWifiCandidates:Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private mConnectedSingleSavedNetworkSingleScanScheduleSec:[I

.field private mConnectedSingleSavedNetworkSingleScanType:[I

.field private mConnectedSingleScanScheduleSec:[I

.field private mConnectedSingleScanType:[I

.field private final mConnectionAttemptTimeStamps:Ljava/util/LinkedList;

.field private final mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mCurrentSingleScanScheduleIndex:I

.field private mCurrentSingleScanScheduleSec:[I

.field private mCurrentSingleScanType:[I

.field private mDbg:Z

.field private mDelayedCarrierCandidateFrequencies:Ljava/util/Set;

.field private mDelayedCarrierCandidateTimestamps:Ljava/util/Map;

.field private mDelayedCarrierPartialScanScheduled:Z

.field private mDelayedCarrierPartialScanToken:Ljava/lang/Object;

.field private mDelayedCarrierSelectionTimeMs:J

.field private mDelayedPnoScanPending:Z

.field private mDelayedPnoScanToken:Ljava/lang/Object;

.field private mDelayedSelectionCarrierIds:Ljava/util/Set;

.field private mDelayedStartPeriodicScanToken:Ljava/lang/Object;

.field private final mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

.field private mDeviceMobilityState:I

.field private mDialogCandidateNetId:I

.field private mDisconnectedSingleScanScheduleSec:[I

.field private mDisconnectedSingleScanType:[I

.field private mEnablePnoScanAfterWifiToggle:Z

.field private final mEventHandler:Lcom/android/server/wifi/RunnerHandler;

.field private final mExternalPnoScanRequestManager:Lcom/android/server/wifi/ExternalPnoScanRequestManager;

.field private mExternalSingleScanScheduleSec:[I

.field private mExternalSingleScanType:[I

.field private mFailedInitialPartialScan:Z

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mHighMvmtDelayedPartialScanListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mHighMvmtDelayedPartialScanTimerSet:Z

.field private mInitialPartialScanChannelCount:I

.field private mInitialScanState:I

.field private final mInternalAllSingleScanListener:Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

.field private final mInternalPnoScanListener:Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

.field private mIsLocationModeEnabled:Z

.field private mLastNetworkSelectionTimeStamp:J

.field private mLastPeriodicSingleScanTimeStamp:J

.field private mLatestCandidates:Ljava/util/List;

.field private mLatestCandidatesTimestampMs:J

.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private mMobilityFilterCarrierIdBlocklist:Ljava/util/Set;

.field private mMovingScanIntervalMillis:I

.field private mMultiInternetConnectionRequestorWs:Landroid/os/WorkSource;

.field private mMultiInternetConnectionState:I

.field private final mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

.field private final mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

.field private mNetworkSwitchDialog:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

.field private mNetworkSwitchDialogRejected:Z

.field private mNextScreenOnConnectivityScanDelayMs:I

.field private mOemPaidConnectionAllowed:Z

.field private mOemPaidConnectionRequestorWs:Landroid/os/WorkSource;

.field private mOemPrivateConnectionAllowed:Z

.field private mOemPrivateConnectionRequestorWs:Landroid/os/WorkSource;

.field private final mOpenNetworkNotifier:Lcom/android/server/wifi/OpenNetworkNotifier;

.field private final mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

.field private mPeriodicScanTimerSet:Z

.field private mPeriodicScanTimerToken:Ljava/lang/Object;

.field private mPnoScanEnabledByFramework:Z

.field private final mPnoScanListener:Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;

.field private mPnoScanPasspointSsids:Ljava/util/Set;

.field private mPnoScanStarted:Z

.field private final mPowerManager:Landroid/os/PowerManager;

.field private final mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

.field private final mRestartScanListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mRestrictedConnectionAllowedUids:Ljava/util/Set;

.field private mRunning:Z

.field private mScanIterations:I

.field private mScanMultiplier:I

.field private mScanRestartCount:I

.field private mScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

.field private final mScoringParams:Lcom/android/server/wifi/ScoringParams;

.field private mScreenOn:Z

.field private mSingleScanRestartCount:I

.field private mSpecificNetworkRequestInProgress:Z

.field private final mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private mStationaryScanIntervalMillis:I

.field private mTimeToReenableNetworkSwitchDialogsMs:J

.field private mTotalConnectivityAttemptsRateLimited:I

.field private mTrustedConnectionAllowed:Z

.field private mUntrustedConnectionAllowed:Z

.field private mVerboseLoggingEnabled:Z

.field private mWaitForFullBandScanResults:Z

.field private final mWatchdogListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mWatchdogScanTimerSet:Z

.field private final mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

.field private final mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field private final mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

.field private final mWifiCountryCode:Lcom/android/server/wifi/WifiCountryCode;

.field private final mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

.field private mWifiEnabled:Z

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private final mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

.field private mWifiState:I

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method public static synthetic $r8$lambda$-WUu0-4N7DBdA9xR1zLkV-1-E_o(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;Lcom/android/server/wifi/ClientModeManager;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$triggerConnectToNetworkUsingMbbIfAvailable$13(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;Lcom/android/server/wifi/ClientModeManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$24wiDwuLQrtAOyR7YsWnHAZIVKM(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$triggerScanOnNetworkChanges$14()V

    return-void
.end method

.method public static synthetic $r8$lambda$CRtVAq44ci8w3ueFaHFMT_JPAFQ(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$handleConnectToMultiInternetConnectionInternal$2(Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Eeb0dtm7VDlSOre1t8wIugTmDww(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$handleScreenStateChanged$17()V

    return-void
.end method

.method public static synthetic $r8$lambda$EudLVAqWa6rwNhqtzjwje06HpV8(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$schedulePeriodicScanTimer$16()V

    return-void
.end method

.method public static synthetic $r8$lambda$G3TtY5EMwaa0R4MXMtAfMY2LH30(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$new$9()V

    return-void
.end method

.method public static synthetic $r8$lambda$HbzT0FQ-KYJ6b6GJNKwHGIKfAVI(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;Lcom/android/server/wifi/ClientModeManager;)V
    .registers 10

    .line 0
    invoke-direct/range {p0 .. p9}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$handleCandidatesFromScanResultsUsingSecondaryCmmIfAvailable$6(Ljava/lang/String;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;Lcom/android/server/wifi/ClientModeManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JpEHrUxU4DwdTvBuwI3DXYkY1lA(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/Runnable;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$connectToNetworkForPrimaryCmmUsingMbbIfAvailable$11(Ljava/lang/Runnable;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Oo40fdb0m5ztH6IoTXxpcaSLTAk(Lcom/android/server/wifi/WifiConnectivityManager;ILcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$filterCandidatesHighMovement$7(ILcom/android/server/wifi/WifiCandidates$Candidate;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Pw-Yypqqh75-Z6plAdqr8XxZkTk(Ljava/util/Map;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$handleConnectToMultiInternetConnectionInternal$3(Ljava/util/Map;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$YqQU4JZUp3L-QFSVk27KQh6VId0(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$handleConnectToMultiInternetConnectionInternal$1(Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ZYvDUgaTiInqsrTP1icFKF9858U(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ClientModeManager;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$connectToNetworkForPrimaryCmmUsingMbbIfAvailable$12(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ClientModeManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$coef9hSeZHRACNkvh-KZWXioXV4(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$connectToNetworkForPrimaryCmmUsingMbbIfAvailable$10(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method public static synthetic $r8$lambda$d-Uvp2aI9BYN6w7HiS2PdB2WqSE(Lcom/android/server/wifi/WifiConnectivityManager;ZLcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/MacAddress;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$retryConnectionOnLatestCandidates$18(ZLcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/MacAddress;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$iaFPg2qrV-p1VS9-pl2sNwMS44M(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$scheduleDelayedCarrierPartialScanIfNeeded$8()V

    return-void
.end method

.method public static synthetic $r8$lambda$odqepYqWfFZLJTJLEhxwhffuNdk(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 3

    .line 489
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/wifi/WifiCandidates$Key;->bssid:Landroid/net/MacAddress;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->isAffiliatedLinkBssid(Landroid/net/MacAddress;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 491
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object p1

    iget-object p1, p1, Lcom/android/server/wifi/WifiCandidates$Key;->bssid:Landroid/net/MacAddress;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getConnectedBssid()Ljava/lang/String;

    move-result-object p0

    .line 490
    invoke-static {p1, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_22

    const/4 p0, 0x1

    return p0

    :cond_22
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$sCfa25nIhPJOV1mCZqkGt5NYhaQ(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$getAllScanOptimizationNetworks$15(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$uXeSJ4sUOzXi5w2lcQ7aO4i6q1k(Lcom/android/server/wifi/WifiCandidates$Candidate;)Ljava/lang/Boolean;
    .registers 2

    .line 764
    invoke-interface {p0}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isOemPaid()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-interface {p0}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isOemPrivate()Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 p0, 0x1

    :goto_10
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$xljI80yZLYdLGk753s7ALbmvwmk(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;ZLandroid/net/wifi/WifiConfiguration;Ljava/lang/String;Lcom/android/server/wifi/ClientModeManager;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/WifiConnectivityManager;->lambda$handleConnectToMultiInternetConnectionInternal$4(Ljava/lang/String;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;ZLandroid/net/wifi/WifiConfiguration;Ljava/lang/String;Lcom/android/server/wifi/ClientModeManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/ActiveModeWarden;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAutoJoinEnabled(Lcom/android/server/wifi/WifiConnectivityManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCachedWifiCandidates(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCachedWifiCandidates:Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/WifiConnectivityManager;)Landroid/net/wifi/WifiContext;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDbg(Lcom/android/server/wifi/WifiConnectivityManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDbg:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmExternalPnoScanRequestManager(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/ExternalPnoScanRequestManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mExternalPnoScanRequestManager:Lcom/android/server/wifi/ExternalPnoScanRequestManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFailedInitialPartialScan(Lcom/android/server/wifi/WifiConnectivityManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mFailedInitialPartialScan:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmInitialPartialScanChannelCount(Lcom/android/server/wifi/WifiConnectivityManager;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInitialPartialScanChannelCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmInitialScanState(Lcom/android/server/wifi/WifiConnectivityManager;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInitialScanState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsLocationModeEnabled(Lcom/android/server/wifi/WifiConnectivityManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mIsLocationModeEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMultiInternetConnectionState(Lcom/android/server/wifi/WifiConnectivityManager;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetConnectionState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPnoScanPasspointSsids(Lcom/android/server/wifi/WifiConnectivityManager;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanPasspointSsids:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPnoScanStarted(Lcom/android/server/wifi/WifiConnectivityManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanStarted:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmScanRestartCount(Lcom/android/server/wifi/WifiConnectivityManager;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScanRestartCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmScreenOn(Lcom/android/server/wifi/WifiConnectivityManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScreenOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSingleScanRestartCount(Lcom/android/server/wifi/WifiConnectivityManager;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mSingleScanRestartCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWaitForFullBandScanResults(Lcom/android/server/wifi/WifiConnectivityManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWaitForFullBandScanResults:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiEnabled(Lcom/android/server/wifi/WifiConnectivityManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmFailedInitialPartialScan(Lcom/android/server/wifi/WifiConnectivityManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mFailedInitialPartialScan:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmHighMvmtDelayedPartialScanTimerSet(Lcom/android/server/wifi/WifiConnectivityManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mHighMvmtDelayedPartialScanTimerSet:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmInitialPartialScanChannelCount(Lcom/android/server/wifi/WifiConnectivityManager;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInitialPartialScanChannelCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmMultiInternetConnectionRequestorWs(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/os/WorkSource;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetConnectionRequestorWs:Landroid/os/WorkSource;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmMultiInternetConnectionState(Lcom/android/server/wifi/WifiConnectivityManager;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetConnectionState:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmScanRestartCount(Lcom/android/server/wifi/WifiConnectivityManager;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScanRestartCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSingleScanRestartCount(Lcom/android/server/wifi/WifiConnectivityManager;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mSingleScanRestartCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWaitForFullBandScanResults(Lcom/android/server/wifi/WifiConnectivityManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWaitForFullBandScanResults:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckAllStatesAndEnableAutoJoin(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->checkAllStatesAndEnableAutoJoin()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleScanResults(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/util/List;Ljava/lang/String;ZLcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/WifiConnectivityManager;->handleScanResults(Ljava/util/List;Ljava/lang/String;ZLcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/WifiConnectivityManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->handleScreenStateChanged(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlocalLog(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpnoPasspointResultFound(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/util/List;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->pnoPasspointResultFound(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mscheduleDelayedConnectivityScan(Lcom/android/server/wifi/WifiConnectivityManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->scheduleDelayedConnectivityScan(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mscheduleDelayedSingleScan(Lcom/android/server/wifi/WifiConnectivityManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->scheduleDelayedSingleScan(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetInitialScanState(Lcom/android/server/wifi/WifiConnectivityManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->setInitialScanState(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetWifiEnabled(Lcom/android/server/wifi/WifiConnectivityManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->setWifiEnabled(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartConnectivityScan(Lcom/android/server/wifi/WifiConnectivityManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->startConnectivityScan(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartPartialScan(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/util/Set;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->startPartialScan(Ljava/util/Set;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartSingleScan(Lcom/android/server/wifi/WifiConnectivityManager;ZLandroid/os/WorkSource;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->startSingleScan(ZLandroid/os/WorkSource;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtriggerConnectToNetworkUsingCmm(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->triggerConnectToNetworkUsingCmm(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtriggerConnectToNetworkUsingMbbIfAvailable(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->triggerConnectToNetworkUsingMbbIfAvailable(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtriggerRoamToNetworkUsingCmm(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->triggerRoamToNetworkUsingCmm(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtriggerScanOnNetworkChanges(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->triggerScanOnNetworkChanges()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mwatchdogHandler(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->watchdogHandler()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0x50

    const/16 v1, 0xa0

    const/16 v2, 0x14

    const/16 v3, 0x28

    .line 256
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiConnectivityManager;->DEFAULT_SCANNING_SCHEDULE_SEC:[I

    const/4 v0, 0x2

    .line 262
    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiConnectivityManager;->DEFAULT_SCANNING_TYPE:[I

    return-void
.end method

.method constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSelector;Lcom/android/server/wifi/WifiConnectivityHelper;Lcom/android/server/wifi/WifiLastResortWatchdog;Lcom/android/server/wifi/OpenNetworkNotifier;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/RunnerHandler;Lcom/android/server/wifi/Clock;Lcom/android/wifi/x/android/util/LocalLog;Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/WifiBlocklistMonitor;Lcom/android/server/wifi/WifiChannelUtilization;Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/MultiInternetManager;Lcom/android/server/wifi/DeviceConfigFacade;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/ExternalPnoScanRequestManager;Lcom/android/server/wifi/SsidTranslator;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiCountryCode;Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDeviceStateChangeManager;Lcom/android/server/wifi/WifiNative;)V
    .registers 36

    move-object/from16 v0, p10

    .line 1565
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 181
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectionAttemptTimeStamps:Ljava/util/LinkedList;

    const/4 v1, 0x0

    .line 198
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDbg:Z

    .line 199
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mVerboseLoggingEnabled:Z

    .line 200
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiEnabled:Z

    .line 201
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabled:Z

    .line 202
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRunning:Z

    .line 203
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScreenOn:Z

    .line 204
    iput v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    const/4 v2, 0x2

    .line 205
    iput v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInitialScanState:I

    const/4 v2, 0x1

    .line 206
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabledExternal:Z

    .line 207
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabledExternalSetByDeviceAdmin:Z

    .line 208
    iput v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutojoinDisallowedSecurityTypes:I

    .line 209
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mUntrustedConnectionAllowed:Z

    .line 210
    new-instance v3, Landroid/util/ArraySet;

    invoke-direct {v3}, Landroid/util/ArraySet;-><init>()V

    iput-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRestrictedConnectionAllowedUids:Ljava/util/Set;

    .line 211
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPaidConnectionAllowed:Z

    .line 212
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPrivateConnectionAllowed:Z

    .line 213
    iput v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetConnectionState:I

    const/4 v3, 0x0

    .line 215
    iput-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPaidConnectionRequestorWs:Landroid/os/WorkSource;

    .line 216
    iput-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPrivateConnectionRequestorWs:Landroid/os/WorkSource;

    .line 217
    iput-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetConnectionRequestorWs:Landroid/os/WorkSource;

    .line 218
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mTrustedConnectionAllowed:Z

    .line 219
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mSpecificNetworkRequestInProgress:Z

    .line 220
    iput v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScanRestartCount:I

    .line 221
    iput v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mSingleScanRestartCount:I

    .line 222
    iput v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mTotalConnectivityAttemptsRateLimited:I

    const-wide/high16 v4, -0x8000000000000000L

    .line 223
    iput-wide v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLastPeriodicSingleScanTimeStamp:J

    .line 224
    iput-wide v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLastNetworkSelectionTimeStamp:J

    .line 225
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanStarted:Z

    .line 226
    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedPnoScanToken:Ljava/lang/Object;

    .line 227
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedPnoScanPending:Z

    .line 228
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPeriodicScanTimerSet:Z

    .line 229
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierPartialScanScheduled:Z

    .line 230
    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPeriodicScanTimerToken:Ljava/lang/Object;

    .line 231
    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedStartPeriodicScanToken:Ljava/lang/Object;

    .line 232
    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierPartialScanToken:Ljava/lang/Object;

    .line 233
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mHighMvmtDelayedPartialScanTimerSet:Z

    .line 234
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWatchdogScanTimerSet:Z

    .line 238
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mFailedInitialPartialScan:Z

    .line 242
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWaitForFullBandScanResults:Z

    .line 252
    iput v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNextScreenOnConnectivityScanDelayMs:I

    .line 267
    iput-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidates:Ljava/util/List;

    const-wide/16 v4, 0x0

    .line 268
    iput-wide v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidatesTimestampMs:J

    .line 271
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanEnabledByFramework:Z

    .line 272
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mEnablePnoScanAfterWifiToggle:Z

    .line 278
    iput-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCachedWifiCandidates:Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    .line 279
    iput v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDeviceMobilityState:I

    .line 281
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMobilityFilterCarrierIdBlocklist:Ljava/util/Set;

    .line 284
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierCandidateTimestamps:Ljava/util/Map;

    .line 285
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierCandidateFrequencies:Ljava/util/Set;

    .line 286
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedSelectionCarrierIds:Ljava/util/Set;

    .line 305
    new-instance v2, Lcom/android/server/wifi/WifiConnectivityManager$1;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiConnectivityManager$1;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    iput-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRestartScanListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 329
    new-instance v2, Lcom/android/server/wifi/WifiConnectivityManager$2;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiConnectivityManager$2;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    iput-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWatchdogListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 336
    new-instance v2, Lcom/android/server/wifi/WifiConnectivityManager$3;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiConnectivityManager$3;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    iput-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mHighMvmtDelayedPartialScanListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 1733
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSwitchDialogRejected:Z

    .line 1734
    iput-wide v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mTimeToReenableNetworkSwitchDialogsMs:J

    .line 1735
    iput-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSwitchDialog:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    const/4 v2, -0x1

    .line 1736
    iput v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDialogCandidateNetId:I

    .line 1566
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 1567
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 1568
    iput-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 1569
    iput-object p4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 1570
    iput-object p5, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 1571
    iput-object p6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    .line 1572
    iput-object p7, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    .line 1573
    iput-object p8, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOpenNetworkNotifier:Lcom/android/server/wifi/OpenNetworkNotifier;

    .line 1574
    iput-object p9, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 1575
    iput-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mEventHandler:Lcom/android/server/wifi/RunnerHandler;

    .line 1576
    new-instance p2, Lcom/android/server/wifi/WifiThreadRunner;

    invoke-direct {p2, v0}, Lcom/android/server/wifi/WifiThreadRunner;-><init>(Landroid/os/Handler;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move-object/from16 p2, p11

    .line 1577
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    move-object/from16 p2, p12

    .line 1578
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    move-object/from16 p2, p13

    .line 1579
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    move-object/from16 p2, p14

    .line 1580
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-object/from16 p2, p15

    .line 1581
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

    move-object/from16 p2, p16

    .line 1582
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-object/from16 p2, p17

    .line 1583
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    move-object/from16 p2, p18

    .line 1584
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    move-object/from16 p2, p19

    .line 1585
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    move-object/from16 p2, p20

    .line 1586
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    move-object/from16 p2, p21

    .line 1587
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 1589
    const-class p2, Landroid/app/AlarmManager;

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/AlarmManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAlarmManager:Landroid/app/AlarmManager;

    .line 1590
    const-class p2, Landroid/os/PowerManager;

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/PowerManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPowerManager:Landroid/os/PowerManager;

    move-object/from16 p2, p22

    .line 1591
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mExternalPnoScanRequestManager:Lcom/android/server/wifi/ExternalPnoScanRequestManager;

    move-object/from16 p2, p23

    .line 1592
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    move-object/from16 p2, p24

    .line 1593
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object/from16 p2, p25

    .line 1594
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-object/from16 p2, p26

    .line 1595
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiCountryCode:Lcom/android/server/wifi/WifiCountryCode;

    move-object/from16 p2, p27

    .line 1596
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    move-object/from16 p2, p29

    .line 1597
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 1598
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    .line 1600
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f050028

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p2

    int-to-long p2, p2

    iput-wide p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierSelectionTimeMs:J

    .line 1602
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f010007

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p1

    if-eqz p1, :cond_16e

    .line 1604
    array-length p2, p1

    if-eqz p2, :cond_16e

    .line 1605
    array-length p2, p1

    move p3, v1

    :goto_15e
    if-ge p3, p2, :cond_16e

    aget p4, p1, p3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    .line 1606
    iget-object p5, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedSelectionCarrierIds:Ljava/util/Set;

    invoke-interface {p5, p4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, 0x1

    goto :goto_15e

    .line 1610
    :cond_16e
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const p2, 0x7f010012

    invoke-virtual {p1, p2}, Landroid/net/wifi/util/WifiResourceCache;->getIntArray(I)[I

    move-result-object p1

    if-eqz p1, :cond_18d

    .line 1612
    array-length p2, p1

    if-eqz p2, :cond_18d

    .line 1614
    array-length p2, p1

    :goto_17d
    if-ge v1, p2, :cond_18d

    aget p3, p1, v1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    .line 1615
    iget-object p4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMobilityFilterCarrierIdBlocklist:Ljava/util/Set;

    invoke-interface {p4, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_17d

    .line 1620
    :cond_18d
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mEventHandler:Lcom/android/server/wifi/RunnerHandler;

    new-instance p2, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/RunnerHandler;->postToFront(Ljava/lang/Runnable;)Z

    .line 1623
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    new-instance p2, Lcom/android/server/wifi/WifiConnectivityManager$OnSuggestionUpdateListener;

    invoke-direct {p2, p0, v3}, Lcom/android/server/wifi/WifiConnectivityManager$OnSuggestionUpdateListener;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConnectivityManager-IA;)V

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->addOnSuggestionUpdateListener(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnSuggestionUpdateListener;)V

    .line 1625
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    new-instance p2, Lcom/android/server/wifi/WifiConnectivityManager$ModeChangeCallback;

    invoke-direct {p2, p0, v3}, Lcom/android/server/wifi/WifiConnectivityManager$ModeChangeCallback;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConnectivityManager-IA;)V

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->registerModeChangeCallback(Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;)V

    .line 1626
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    new-instance p2, Lcom/android/server/wifi/WifiConnectivityManager$InternalMultiInternetConnectionStatusListener;

    invoke-direct {p2, p0, v3}, Lcom/android/server/wifi/WifiConnectivityManager$InternalMultiInternetConnectionStatusListener;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConnectivityManager-IA;)V

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/MultiInternetManager;->setConnectionStatusListener(Lcom/android/server/wifi/MultiInternetManager$ConnectionStatusListener;)V

    .line 1628
    new-instance p1, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;

    invoke-direct {p1, p0, v3}, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConnectivityManager-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAllSingleScanListener:Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;

    .line 1629
    new-instance p2, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

    iget-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    invoke-direct {p2, p1, p3}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;-><init>(Landroid/net/wifi/WifiScanner$ScanListener;Lcom/android/server/wifi/WifiThreadRunner;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInternalAllSingleScanListener:Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

    .line 1631
    new-instance p1, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;

    invoke-direct {p1, p0, v3}, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConnectivityManager-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanListener:Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;

    .line 1632
    new-instance p2, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

    iget-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    invoke-direct {p2, p1, p3}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;-><init>(Landroid/net/wifi/WifiScanner$ScanListener;Lcom/android/server/wifi/WifiThreadRunner;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInternalPnoScanListener:Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

    .line 1634
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanPasspointSsids:Ljava/util/Set;

    .line 1635
    new-instance p1, Lcom/android/server/wifi/WifiConnectivityManager$4;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/WifiConnectivityManager$4;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    move-object/from16 p0, p28

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->registerStateChangeCallback(Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;)V

    return-void
.end method

.method private addChannelFromWifiScoreCardWithLimitPerNetwork(Ljava/util/Set;Ljava/lang/String;IIJ)Z
    .registers 9

    if-gtz p4, :cond_5

    const p4, 0x7fffffff

    .line 2213
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object v0

    .line 2214
    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p5

    invoke-virtual {v0, p5}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getFrequencies(Ljava/lang/Long;)Ljava/util/List;

    move-result-object p5

    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :cond_17
    :goto_17
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result p6

    const/4 v0, 0x1

    if-eqz p6, :cond_5c

    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Ljava/lang/Integer;

    if-lez p3, :cond_3f

    .line 2215
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v1

    if-lt v1, p3, :cond_3f

    .line 2216
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "addChannelFromWifiScoreCardWithLimitPerNetwork: size limit reached for network:"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_3f
    if-gtz p4, :cond_53

    .line 2224
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "addChannelFromWifiScoreCardWithLimitPerNetwork: per-network size limit reached for network:"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return v0

    .line 2230
    :cond_53
    invoke-interface {p1, p6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p6

    if-eqz p6, :cond_17

    add-int/lit8 p4, p4, -0x1

    goto :goto_17

    :cond_5c
    return v0
.end method

.method private cancelDelayedPartialScans()V
    .registers 4

    .line 2979
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mHighMvmtDelayedPartialScanTimerSet:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    .line 2980
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mHighMvmtDelayedPartialScanListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, v2}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    .line 2981
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mHighMvmtDelayedPartialScanTimerSet:Z

    .line 2983
    :cond_e
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierPartialScanScheduled:Z

    if-eqz v0, :cond_1b

    .line 2984
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierPartialScanToken:Ljava/lang/Object;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiThreadRunner;->removeCallbacks(Ljava/lang/Object;)V

    .line 2985
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierPartialScanScheduled:Z

    :cond_1b
    return-void
.end method

.method private cancelPeriodicScanTimer()V
    .registers 3

    .line 3010
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPeriodicScanTimerSet:Z

    if-eqz v0, :cond_13

    .line 3011
    const-string v0, "cancelPeriodicScanTimer"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3012
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPeriodicScanTimerToken:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;->removeCallbacks(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 3013
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPeriodicScanTimerSet:Z

    :cond_13
    return-void
.end method

.method private cancelWatchdogScan()V
    .registers 3

    .line 2963
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWatchdogScanTimerSet:Z

    if-eqz v0, :cond_e

    .line 2964
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWatchdogListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    const/4 v0, 0x0

    .line 2965
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWatchdogScanTimerSet:Z

    :cond_e
    return-void
.end method

.method private checkAllStatesAndEnableAutoJoin()V
    .registers 3

    .line 3517
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabledExternal:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_29

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mUntrustedConnectionAllowed:Z

    if-nez v0, :cond_23

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPaidConnectionAllowed:Z

    if-nez v0, :cond_23

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPrivateConnectionAllowed:Z

    if-nez v0, :cond_23

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mTrustedConnectionAllowed:Z

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRestrictedConnectionAllowedUids:Ljava/util/Set;

    .line 3520
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_23

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->hasMultiInternetConnection()Z

    move-result v0

    if-eqz v0, :cond_29

    :cond_23
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mSpecificNetworkRequestInProgress:Z

    if-nez v0, :cond_29

    move v0, v1

    goto :goto_2a

    :cond_29
    const/4 v0, 0x0

    .line 3517
    :goto_2a
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->setAutoJoinEnabled(Z)V

    .line 3522
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->startConnectivityScan(Z)V

    return-void
.end method

.method private clearConnectionAttemptTimeStamps()V
    .registers 1

    .line 1689
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectionAttemptTimeStamps:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->clear()V

    return-void
.end method

.method private static coalesce(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    if-eqz p0, :cond_3

    return-object p0

    :cond_3
    return-object p1
.end method

.method private connectToNetworkForPrimaryCmmUsingMbbIfAvailable(Landroid/net/wifi/WifiConfiguration;)V
    .registers 11

    .line 1806
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    .line 1807
    new-instance v1, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, v0, p1}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V

    .line 1863
    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    if-eqz v2, :cond_101

    .line 1864
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->isUserSelected()Z

    move-result v3

    if-eqz v3, :cond_101

    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 1865
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiNetworkSelector;->isSufficiencyCheckEnabled()Z

    move-result v3

    if-eqz v3, :cond_101

    iget v3, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v4, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-eq v3, v4, :cond_101

    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 1867
    invoke-virtual {v3}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f020016

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-nez v3, :cond_36

    goto/16 :goto_101

    .line 1875
    :cond_36
    iget-boolean v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSwitchDialogRejected:Z

    const-string v4, "WifiConnectivityManager"

    if-eqz v3, :cond_52

    .line 1876
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "User rejected switching networks. Do not connect to candidate "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1877
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1876
    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1880
    :cond_52
    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mTimeToReenableNetworkSwitchDialogsMs:J

    cmp-long v3, v5, v7

    if-gez v3, :cond_74

    .line 1881
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Network switching dialog temporarily disabled. Do not connect to candidate "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1882
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1881
    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1885
    :cond_74
    iget v3, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v5, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDialogCandidateNetId:I

    if-ne v3, v5, :cond_7f

    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSwitchDialog:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    if-eqz v3, :cond_7f

    return-void

    .line 1889
    :cond_7f
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Need user approval for connecting to candidate "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1890
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1889
    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1891
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->resetNetworkSwitchDialog()V

    .line 1892
    new-instance v3, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda11;

    invoke-direct {v3, p0, v1, v0, p1}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/Runnable;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V

    .line 1898
    new-instance v1, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ClientModeManager;)V

    .line 1905
    new-instance v0, Lcom/android/server/wifi/WifiConnectivityManager$NetworkSwitchDialogCallback;

    invoke-direct {v0, p0, v3, v1}, Lcom/android/server/wifi/WifiConnectivityManager$NetworkSwitchDialogCallback;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 1907
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiDialogManager;->createSimpleDialogBuilder()Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 1908
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->hasNoInternetAccess()Z

    move-result v4

    if-eqz v4, :cond_b8

    const v4, 0x7f08006f

    goto :goto_bb

    :cond_b8
    const v4, 0x7f08006e

    .line 1910
    :goto_bb
    iget-object v2, v2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1911
    invoke-static {v2}, Landroid/net/wifi/WifiInfo;->removeDoubleQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v5, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1912
    invoke-static {v5}, Landroid/net/wifi/WifiInfo;->removeDoubleQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v2, v5}, [Ljava/lang/Object;

    move-result-object v2

    .line 1908
    invoke-virtual {v3, v4, v2}, Landroid/net/wifi/WifiContext;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setTitle(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    const v3, 0x7f08006d

    .line 1914
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1913
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setPositiveButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    const v3, 0x7f08006c

    .line 1916
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiContext;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1915
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setNegativeButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 1917
    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setCallback(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object v0

    .line 1918
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->build()Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSwitchDialog:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    .line 1919
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    .line 1920
    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iput p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDialogCandidateNetId:I

    return-void

    .line 1870
    :cond_101
    :goto_101
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private connectToNetworkUsingCmm(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/WifiConnectivityManager$ConnectHandler;)V
    .registers 13

    .line 1994
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v0

    const-string v1, "connectToNetwork("

    if-nez v0, :cond_29

    .line 1995
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "): bad candidate - "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " scanResult is null!"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return-void

    .line 1999
    :cond_29
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    .line 2000
    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->getAssociationId(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2002
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->isClientModeManagerConnectedOrConnectingToCandidate(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v3

    if-eqz v3, :cond_55

    .line 2003
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "): either already connected or is connecting to "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return-void

    .line 2008
    :cond_55
    iget-object v3, p2, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    const-string v4, "any"

    if-eqz v3, :cond_90

    .line 2009
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_90

    iget-object v3, p2, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 2010
    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_90

    .line 2011
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "): target BSSID "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " does not match the config specified BSSID "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Drop it!"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return-void

    .line 2016
    :cond_90
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->hasMultiInternetConnection()Z

    move-result v3

    if-eqz v3, :cond_b6

    invoke-interface {p1}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v3

    sget-object v5, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v3, v5, :cond_b6

    .line 2018
    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    sget-object v5, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    .line 2019
    invoke-virtual {v3, v5}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagerInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v3

    if-eqz v3, :cond_b6

    .line 2020
    invoke-direct {p0, v3, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->isClientModeManagerConnectedOrConnectingToCandidate(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v5

    if-eqz v5, :cond_b6

    .line 2022
    const-string v5, "Disconnect secondary first."

    invoke-direct {p0, v5}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 2023
    invoke-virtual {v3}, Lcom/android/server/wifi/ConcreteClientModeManager;->disconnect()V

    .line 2028
    :cond_b6
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    .line 2029
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->getConnectingWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v5

    .line 2027
    invoke-static {v3, v5}, Lcom/android/server/wifi/WifiConnectivityManager;->coalesce(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiConfiguration;

    .line 2031
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->getConnectedBssid()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->getConnectingBssid()Ljava/lang/String;

    move-result-object v6

    .line 2030
    invoke-static {v5, v6}, Lcom/android/server/wifi/WifiConnectivityManager;->coalesce(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 2032
    invoke-direct {p0, v3, v5}, Lcom/android/server/wifi/WifiConnectivityManager;->getAssociationId(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2037
    const-string v6, " from "

    if-eqz v3, :cond_116

    iget v7, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v8, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-eq v7, v8, :cond_f5

    iget-object v7, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2039
    invoke-virtual {v7}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f020029

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v7

    if-eqz v7, :cond_116

    .line 2040
    invoke-virtual {v3, p2}, Landroid/net/wifi/WifiConfiguration;->isLinked(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v7

    if-eqz v7, :cond_116

    .line 2041
    :cond_f5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "): Roam to "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 2043
    invoke-interface {p3, v3, p2, v0}, Lcom/android/server/wifi/WifiConnectivityManager$ConnectHandler;->triggerRoamWhenConnected(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    return-void

    .line 2052
    :cond_116
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->shouldUseBssidAny(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-eqz v2, :cond_11d

    move-object v0, v4

    .line 2055
    :cond_11d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "): Connect to "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2056
    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->getAssociationId(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2055
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    if-nez v3, :cond_144

    .line 2059
    invoke-interface {p3, p2, v0}, Lcom/android/server/wifi/WifiConnectivityManager$ConnectHandler;->triggerConnectWhenDisconnected(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    return-void

    .line 2062
    :cond_144
    invoke-interface {p3, v3, p2, v0}, Lcom/android/server/wifi/WifiConnectivityManager$ConnectHandler;->triggerConnectWhenConnected(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    return-void
.end method

.method private connectToNetworkUsingCmmWithoutMbb(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V
    .registers 4

    .line 1928
    new-instance v0, Lcom/android/server/wifi/WifiConnectivityManager$6;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager$6;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;)V

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->connectToNetworkUsingCmm(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/WifiConnectivityManager$ConnectHandler;)V

    return-void
.end method

.method private deviceMobilityStateToPnoScanIntervalMs(I)I
    .registers 3

    if-eqz p1, :cond_24

    const/4 v0, 0x1

    if-eq p1, v0, :cond_24

    const/4 v0, 0x2

    if-eq p1, v0, :cond_24

    const/4 v0, 0x3

    if-eq p1, v0, :cond_d

    const/4 p0, -0x1

    return p0

    .line 2603
    :cond_d
    iget p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mStationaryScanIntervalMillis:I

    if-lez p1, :cond_12

    return p1

    .line 2604
    :cond_12
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f05007f

    .line 2605
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    .line 2604
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->getScanIntervalWithPowerSaveMultiplier(I)I

    move-result p0

    return p0

    .line 2599
    :cond_24
    iget p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMovingScanIntervalMillis:I

    if-lez p1, :cond_29

    return p1

    .line 2600
    :cond_29
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f05006b

    .line 2601
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    .line 2600
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->getScanIntervalWithPowerSaveMultiplier(I)I

    move-result p0

    return p0
.end method

.method private dismissNetworkSwitchDialog()V
    .registers 2

    .line 1773
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSwitchDialog:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    if-eqz v0, :cond_7

    .line 1774
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->dismissDialog()V

    :cond_7
    const/4 v0, 0x0

    .line 1776
    iput-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSwitchDialog:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    const/4 v0, -0x1

    .line 1777
    iput v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDialogCandidateNetId:I

    return-void
.end method

.method private filterCandidatesHighMovement(Ljava/util/List;Ljava/lang/String;Z)Ljava/util/List;
    .registers 10

    if-nez p3, :cond_d

    .line 917
    const-string p3, "PnoScanListener"

    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_b

    goto :goto_d

    :cond_b
    const/4 p2, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 p2, 0x1

    :goto_e
    const/4 p3, 0x0

    if-eqz p1, :cond_b5

    .line 918
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_19

    goto/16 :goto_b5

    .line 927
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05005f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    int-to-long v0, v0

    .line 929
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCachedWifiCandidates:Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    if-eqz v2, :cond_83

    iget-object v2, v2, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;->candidateRssiMap:Ljava/util/Map;

    if-eqz v2, :cond_83

    .line 931
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iget-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCachedWifiCandidates:Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    iget-wide v4, v4, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;->timeSinceBootMs:J

    sub-long/2addr v2, v4

    cmp-long v2, v2, v0

    if-gez v2, :cond_44

    .line 933
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumHighMovementConnectionSkipped()V

    return-object p3

    .line 937
    :cond_44
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f05005e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    .line 939
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda9;

    invoke-direct {v4, p0, v2}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;I)V

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 943
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 945
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_83

    if-eqz p2, :cond_7d

    .line 947
    new-instance p2, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    iget-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 948
    invoke-virtual {p3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    invoke-direct {p2, p0, v0, v1, p1}, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;JLjava/util/List;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCachedWifiCandidates:Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    .line 951
    :cond_7d
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumHighMovementConnectionStarted()V

    return-object v2

    :cond_83
    if-eqz p2, :cond_af

    .line 959
    new-instance p2, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    invoke-direct {p2, p0, v2, v3, p1}, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;JLjava/util/List;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCachedWifiCandidates:Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    .line 961
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "Found "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " candidates at high mobility state. Re-doing scan to confirm network quality."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 963
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->scheduleHighMvmtDelayedPartialScan(J)V

    .line 965
    :cond_af
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumHighMovementConnectionSkipped()V

    return-object p3

    :cond_b5
    :goto_b5
    if-eqz p2, :cond_c4

    .line 921
    new-instance p1, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    iget-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    invoke-direct {p1, p0, v0, v1, p3}, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;JLjava/util/List;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCachedWifiCandidates:Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    :cond_c4
    return-object p3
.end method

.method private filterCarrierCandidatesWhileInMotion(Ljava/util/List;)Ljava/util/List;
    .registers 7

    .line 971
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDeviceMobilityState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_a

    const/4 v1, 0x1

    if-ne v0, v1, :cond_9

    goto :goto_a

    :cond_9
    return-object p1

    :cond_a
    :goto_a
    if-eqz p1, :cond_6a

    .line 976
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_6a

    .line 981
    :cond_13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 982
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :goto_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_51

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiCandidates$Candidate;

    .line 984
    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 985
    invoke-interface {v2}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getNetworkConfigId()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    if-eqz v3, :cond_4d

    .line 986
    iget-boolean v4, v3, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    if-nez v4, :cond_4d

    iget v3, v3, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_4d

    iget-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMobilityFilterCarrierIdBlocklist:Ljava/util/Set;

    .line 988
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4d

    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 991
    :cond_4d
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    .line 994
    :cond_51
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Filtered "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " carrier candidates while in motion"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiConnectivityManager"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_6a
    :goto_6a
    return-object p1
.end method

.method private filterDelayedCarrierSelectionCandidates(Ljava/util/List;Ljava/lang/String;Z)Ljava/util/List;
    .registers 14

    .line 1003
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedSelectionCarrierIds:Ljava/util/Set;

    if-eqz v0, :cond_dc

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_dc

    :cond_c
    const/4 v0, 0x0

    if-nez p3, :cond_1a

    .line 1008
    const-string p3, "PnoScanListener"

    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_18

    goto :goto_1a

    :cond_18
    move p2, v0

    goto :goto_1b

    :cond_1a
    :goto_1a
    const/4 p2, 0x1

    :goto_1b
    if-eqz p1, :cond_d3

    .line 1009
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_25

    goto/16 :goto_d3

    .line 1017
    :cond_25
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 1018
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1019
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_33
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_61

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiCandidates$Candidate;

    .line 1020
    iget-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 1021
    invoke-interface {v3}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getNetworkConfigId()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    if-eqz v4, :cond_5d

    .line 1022
    iget-object v5, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedSelectionCarrierIds:Ljava/util/Set;

    iget v4, v4, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 1023
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5d

    .line 1024
    invoke-interface {p3, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_33

    .line 1026
    :cond_5d
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_33

    :cond_61
    if-eqz p2, :cond_66

    .line 1031
    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->updateDelayedCarrierCandidateCache(Ljava/util/List;)V

    .line 1033
    :cond_66
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6d

    return-object p1

    .line 1039
    :cond_6d
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    .line 1040
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1041
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v4

    :cond_7c
    :goto_7c
    if-ge v0, v4, :cond_a6

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v0, v0, 0x1

    check-cast v5, Lcom/android/server/wifi/WifiCandidates$Candidate;

    .line 1042
    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierCandidateTimestamps:Ljava/util/Map;

    .line 1043
    invoke-interface {v5}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object v7

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v6, v7, v8}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long v6, v2, v6

    .line 1044
    iget-wide v8, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierSelectionTimeMs:J

    cmp-long v6, v6, v8

    if-lez v6, :cond_7c

    .line 1045
    invoke-interface {p1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7c

    .line 1048
    :cond_a6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " of "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " delayed carrier candidates are eligible for network selection"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "WifiConnectivityManager"

    invoke-static {v0, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1050
    invoke-interface {p1, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1051
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->scheduleDelayedCarrierPartialScanIfNeeded(Z)V

    return-object p1

    :cond_d3
    :goto_d3
    if-eqz p2, :cond_da

    .line 1012
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierCandidateTimestamps:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    :cond_da
    const/4 p0, 0x0

    return-object p0

    :cond_dc
    :goto_dc
    return-object p1
.end method

.method private getAllScanOptimizationNetworks()Ljava/util/List;
    .registers 3

    .line 2786
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getSavedNetworks(I)Ljava/util/List;

    move-result-object v0

    .line 2787
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getAllScanOptimizationSuggestionNetworks()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2790
    new-instance v1, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    invoke-interface {v0, v1}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    return-object v0
.end method

.method private getAssociationId(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p1, :cond_5

    .line 1982
    const-string p0, "Disconnected"

    return-object p0

    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " : "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;
    .registers 1

    .line 1651
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p0

    return-object p0
.end method

.method private getPrimaryWifiInfo()Landroid/net/wifi/WifiInfo;
    .registers 1

    .line 1646
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    return-object p0
.end method

.method private getScanBand()I
    .registers 2

    const/4 v0, 0x1

    .line 2140
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->getScanBand(Z)I

    move-result p0

    return p0
.end method

.method private getScanBand(Z)I
    .registers 2

    if-eqz p1, :cond_1f

    .line 2145
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p1

    if-eqz p1, :cond_1c

    .line 2146
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f020027

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0xf

    return p0

    :cond_1a
    const/4 p0, 0x7

    return p0

    :cond_1c
    const/16 p0, 0x1f

    return p0

    :cond_1f
    const/4 p0, 0x0

    return p0
.end method

.method private getScanIntervalWithPowerSaveMultiplier(I)I
    .registers 3

    .line 2458
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isWifiBatterySaverEnabled()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_13

    .line 2461
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPowerManager:Landroid/os/PowerManager;

    invoke-virtual {p0}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result p0

    if-eqz p0, :cond_13

    mul-int/lit8 p1, p1, 0x2

    :cond_13
    :goto_13
    return p1
.end method

.method private getScheduledSingleScanIntervalMs(I)I
    .registers 4

    .line 2442
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mExternalSingleScanScheduleSec:[I

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleSec:[I

    :cond_6
    if-nez v0, :cond_17

    .line 2445
    const-string p0, "WifiConnectivityManager"

    const-string p1, "Invalid attempt to get schedule interval, Schedule array is null "

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2448
    sget-object p0, Lcom/android/server/wifi/WifiConnectivityManager;->DEFAULT_SCANNING_SCHEDULE_SEC:[I

    const/4 p1, 0x0

    aget p0, p0, p1

    mul-int/lit16 p0, p0, 0x3e8

    return p0

    .line 2451
    :cond_17
    array-length v1, v0

    if-lt p1, v1, :cond_1d

    .line 2452
    array-length p1, v0

    add-int/lit8 p1, p1, -0x1

    .line 2454
    :cond_1d
    aget p1, v0, p1

    mul-int/lit16 p1, p1, 0x3e8

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->getScanIntervalWithPowerSaveMultiplier(I)I

    move-result p0

    return p0
.end method

.method private getScheduledSingleScanType(I)I
    .registers 3

    .line 2428
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mExternalSingleScanType:[I

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanType:[I

    :cond_6
    if-nez v0, :cond_15

    .line 2431
    const-string p0, "WifiConnectivityManager"

    const-string p1, "Invalid attempt to get schedule scan type. Type array is null "

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2432
    sget-object p0, Lcom/android/server/wifi/WifiConnectivityManager;->DEFAULT_SCANNING_TYPE:[I

    const/4 p1, 0x0

    aget p0, p0, p1

    return p0

    .line 2434
    :cond_15
    array-length p0, v0

    if-lt p1, p0, :cond_1b

    .line 2435
    array-length p0, v0

    add-int/lit8 p1, p0, -0x1

    .line 2437
    :cond_1b
    aget p0, v0, p1

    return p0
.end method

.method private getSingleScanningSchedule()[I
    .registers 1

    .line 2477
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleSec:[I

    return-object p0
.end method

.method private handleCandidatesFromScanResultsForPrimaryCmmUsingMbbIfAvailable(Ljava/lang/String;Ljava/util/List;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Ljava/util/List;)V
    .registers 5

    .line 904
    iget-object p4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    invoke-virtual {p4, p2}, Lcom/android/server/wifi/WifiNetworkSelector;->selectNetwork(Ljava/util/List;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p2

    if-eqz p2, :cond_2c

    .line 906
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":  WNS candidate-"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 907
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->connectToNetworkForPrimaryCmmUsingMbbIfAvailable(Landroid/net/wifi/WifiConfiguration;)V

    .line 908
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result p1

    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->handleScanResultsWithCandidate(Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Z)V

    return-void

    .line 910
    :cond_2c
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":  No candidate"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 911
    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->handleScanResultsWithNoCandidate(Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;)V

    return-void
.end method

.method private handleCandidatesFromScanResultsUsingSecondaryCmmIfAvailable(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Ljava/util/List;)V
    .registers 18

    move-object/from16 v3, p4

    move-object/from16 v6, p5

    .line 811
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 812
    invoke-virtual {v0, p3}, Lcom/android/server/wifi/WifiNetworkSelector;->selectNetwork(Ljava/util/List;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v8

    if-eqz v8, :cond_84

    .line 815
    invoke-virtual {v8}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v0

    if-eqz v0, :cond_84

    iget-boolean v0, v8, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    if-nez v0, :cond_1f

    iget-boolean v0, v8, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    if-nez v0, :cond_1f

    goto :goto_84

    .line 827
    :cond_1f
    invoke-virtual {v8}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v0

    iget-object v9, v0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    .line 832
    iget-boolean v0, v8, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    if-eqz v0, :cond_31

    .line 833
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPaidConnectionRequestorWs:Landroid/os/WorkSource;

    :goto_2f
    move-object v10, v0

    goto :goto_34

    :cond_31
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPrivateConnectionRequestorWs:Landroid/os/WorkSource;

    goto :goto_2f

    :goto_34
    if-nez v10, :cond_64

    .line 836
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": Requestor worksource is null in long live STA use-case,  falling back to single client mode manager flow."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 840
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    invoke-interface {p3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p3

    invoke-static {p2, p3}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 841
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    .line 838
    invoke-direct {p0, p1, p2, v3, v6}, Lcom/android/server/wifi/WifiConnectivityManager;->handleCandidatesFromScanResultsForPrimaryCmmUsingMbbIfAvailable(Ljava/lang/String;Ljava/util/List;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Ljava/util/List;)V

    return-void

    .line 847
    :cond_64
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 848
    invoke-virtual {v0, p2}, Lcom/android/server/wifi/WifiNetworkSelector;->selectNetwork(Ljava/util/List;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v7

    .line 850
    iget-object v11, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    new-instance v0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    iget-object p1, v8, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 892
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityHelper;->isFirmwareRoamingSupported()Z

    move-result p0

    if-eqz p0, :cond_80

    const/4 v9, 0x0

    .line 850
    :cond_80
    invoke-virtual {v11, v0, v10, p1, v9}, Lcom/android/server/wifi/ActiveModeWarden;->requestSecondaryLongLivedClientModeManager(Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 817
    :cond_84
    :goto_84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": No secondary candidate"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 820
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    invoke-interface {p3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p3

    invoke-static {p2, p3}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 821
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    .line 818
    invoke-direct {p0, p1, p2, v3, v6}, Lcom/android/server/wifi/WifiConnectivityManager;->handleCandidatesFromScanResultsForPrimaryCmmUsingMbbIfAvailable(Ljava/lang/String;Ljava/util/List;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Ljava/util/List;)V

    return-void
.end method

.method private handleConnectToMultiInternetConnectionInternal(Ljava/util/List;Ljava/lang/String;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;)Z
    .registers 14

    .line 463
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 464
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManagerNullable()Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    const/4 v3, 0x0

    if-eqz v0, :cond_1b2

    .line 465
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->isConnected()Z

    move-result v4

    if-nez v4, :cond_11

    goto/16 :goto_1b2

    .line 472
    :cond_11
    iget-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    sget-object v5, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagerInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v4

    const-string v5, ": No secondary cmm candidate"

    if-nez v4, :cond_40

    .line 473
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiInjector;->getHalDeviceManager()Lcom/android/server/wifi/HalDeviceManager;

    move-result-object v4

    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetConnectionRequestorWs:Landroid/os/WorkSource;

    .line 474
    invoke-virtual {v4, v3, v6}, Lcom/android/server/wifi/HalDeviceManager;->creatingIfaceWillDeletePrivilegedIface(ILandroid/os/WorkSource;)Z

    move-result v4

    if-eqz v4, :cond_40

    .line 476
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return v3

    .line 479
    :cond_40
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v4

    .line 480
    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v6

    invoke-static {v6}, Landroid/net/wifi/ScanResult;->toBand(I)I

    .line 483
    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    invoke-virtual {v6}, Lcom/android/server/wifi/MultiInternetManager;->isStaConcurrencyForMultiInternetMultiApAllowed()Z

    move-result v6

    if-eqz v6, :cond_89

    .line 484
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->isMlo()Z

    move-result v6

    if-eqz v6, :cond_71

    .line 488
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v6

    new-instance v7, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda13;

    invoke-direct {v7, v0}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 489
    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v6

    .line 492
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    goto :goto_a0

    .line 496
    :cond_71
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v6

    new-instance v7, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda14;

    invoke-direct {v7, p0, v4, v0}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 497
    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v6

    .line 502
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    goto :goto_a0

    .line 506
    :cond_89
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v6

    new-instance v7, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda15;

    invoke-direct {v7, p0, v4, v0}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v6

    .line 513
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 516
    :goto_a0
    iget-object v7, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    invoke-virtual {v7}, Lcom/android/server/wifi/MultiInternetManager;->getSpecifiedBssids()Ljava/util/Map;

    move-result-object v7

    .line 518
    invoke-interface {v6}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v8

    new-instance v9, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda16;

    invoke-direct {v9, v7}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda16;-><init>(Ljava/util/Map;)V

    invoke-interface {v8, v9}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v8

    .line 522
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    .line 525
    iget-object v9, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 526
    invoke-interface {v7}, Ljava/util/Map;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_c6

    goto :goto_c7

    :cond_c6
    move-object v6, v8

    :goto_c7
    invoke-virtual {v9, v6, v3}, Lcom/android/server/wifi/WifiNetworkSelector;->selectNetwork(Ljava/util/List;Z)Landroid/net/wifi/WifiConfiguration;

    move-result-object v6

    if-eqz v6, :cond_1a0

    .line 532
    invoke-virtual {v6}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v7

    if-nez v7, :cond_d9

    goto/16 :goto_1a0

    .line 538
    :cond_d9
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ":secondaryCmmCandidate "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 539
    invoke-virtual {v6}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v7

    iget-object v7, v7, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " / "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 540
    invoke-virtual {v6}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v7

    iget-object v7, v7, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 538
    invoke-direct {p0, v5}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 542
    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v5

    iget-object v7, v6, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v5, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v7, 0x1

    if-eqz v5, :cond_123

    .line 543
    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v4

    iget v5, v6, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne v4, v5, :cond_123

    move v4, v7

    goto :goto_124

    :cond_123
    move v4, v3

    .line 546
    :goto_124
    invoke-virtual {v6}, Landroid/net/wifi/WifiConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v5

    sget-object v8, Landroid/net/IpConfiguration$IpAssignment;->STATIC:Landroid/net/IpConfiguration$IpAssignment;

    if-ne v5, v8, :cond_12e

    move v5, v7

    goto :goto_12f

    :cond_12e
    move v5, v3

    :goto_12f
    if-eqz v4, :cond_148

    if-eqz v5, :cond_148

    .line 548
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": Can\'t connect to DBS AP with Static IP."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return v3

    .line 553
    :cond_148
    iget-object v8, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetConnectionRequestorWs:Landroid/os/WorkSource;

    if-nez v8, :cond_161

    .line 555
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": Requestor worksource is null in long live STA use-case,  falling back to single client mode manager flow."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return v3

    .line 560
    :cond_161
    invoke-virtual {v6}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    .line 561
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v3

    iget-object v3, v3, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    .line 562
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " targetBssid2 "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " primary cmm connected to bssid "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 563
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getConnectedBssid()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 562
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 568
    iget-object v9, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    new-instance v0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;

    move-object v1, p0

    move-object v2, p2

    move-object v5, v6

    move-object v6, v3

    move-object v3, p3

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;ZLandroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    iget-object v1, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v9, v0, v8, v1, v6}, Lcom/android/server/wifi/ActiveModeWarden;->requestSecondaryLongLivedClientModeManager(Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;Ljava/lang/String;Ljava/lang/String;)V

    return v7

    .line 535
    :cond_1a0
    :goto_1a0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    :cond_1b2
    :goto_1b2
    return v3
.end method

.method private handleScanResults(Ljava/util/List;Ljava/lang/String;ZLcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;)V
    .registers 19

    move-object/from16 v10, p2

    move/from16 v11, p3

    .line 663
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isConnectedMacRandomizationEnabled()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 664
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getDppManager()Lcom/android/server/wifi/DppManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/DppManager;->isSessionInProgress()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 665
    const-string v0, "Ignore scan results while DPP is in progress to prevent auto connect"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return-void

    .line 668
    :cond_20
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiCountryCode:Lcom/android/server/wifi/WifiCountryCode;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiCountryCode;->updateCountryCodeFromScanResults(Ljava/util/List;)V

    .line 670
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 672
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 675
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v2}, Lcom/android/server/wifi/ActiveModeWarden;->getInternetConnectivityClientModeManagers()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v12, v5

    move v5, v4

    :goto_3d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v13, 0x1

    if-eqz v6, :cond_80

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/ClientModeManager;

    .line 676
    invoke-interface {v6}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v7

    sget-object v8, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v7, v8, :cond_53

    move v5, v13

    .line 679
    :cond_53
    iget-object v7, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

    .line 680
    invoke-interface {v6}, Lcom/android/server/wifi/ClientMode;->getWifiLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object v8

    const/4 v9, -0x1

    .line 679
    invoke-virtual {v7, v8, v9}, Lcom/android/server/wifi/WifiChannelUtilization;->refreshChannelStatsAndChannelUtilization(Lcom/android/server/wifi/WifiLinkLayerStats;I)V

    .line 682
    invoke-interface {v6}, Lcom/android/server/wifi/ClientMode;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v7

    .line 683
    invoke-interface {v6}, Lcom/android/server/wifi/ClientMode;->isConnected()Z

    move-result v8

    if-eqz v8, :cond_6e

    .line 684
    invoke-virtual {v7}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 686
    :cond_6e
    new-instance v7, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;

    invoke-direct {v7, v6}, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;-><init>(Lcom/android/server/wifi/ClientModeManager;)V

    .line 688
    invoke-interface {v6}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v6

    sget-object v8, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v6, v8, :cond_7c

    move-object v12, v7

    .line 691
    :cond_7c
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    .line 693
    :cond_80
    invoke-direct {p0, v5}, Lcom/android/server/wifi/WifiConnectivityManager;->shouldSkipSufficiencyCheck(Z)Z

    move-result v8

    .line 696
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiConfigManager;->considerStopRestrictingAutoJoinToSubscriptionId()V

    if-eqz v11, :cond_9d

    .line 699
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_96

    .line 700
    const-string v2, "WifiConnectivityManager"

    const-string v5, "Clearing blocklist for REASON_FRAMEWORK_DISCONNECT_FAST_RECONNECT"

    invoke-static {v2, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 702
    :cond_96
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    const/16 v5, 0xa

    invoke-virtual {v2, v5}, Lcom/android/server/wifi/WifiBlocklistMonitor;->clearBssidBlocklistForReason(I)V

    .line 707
    :cond_9d
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    .line 708
    invoke-virtual {v2, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->tryEnablingBlockedBssids(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 709
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_a7
    :goto_a7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 710
    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v6, v5}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v5

    if-eqz v5, :cond_a7

    .line 711
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkTemporaryDisabled()Z

    move-result v6

    if-eqz v6, :cond_a7

    .line 712
    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v5, v5, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v6, v5, v4}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    goto :goto_a7

    .line 716
    :cond_d1
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->updateAndGetBssidBlocklistForSsids(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    .line 718
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/WifiConnectivityManager;->updateUserDisabledList(Ljava/util/List;)V

    .line 720
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->cleanupExpiredRecentFailureReasons()V

    .line 722
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " onResults: start network selection"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 724
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    iget-boolean v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mUntrustedConnectionAllowed:Z

    iget-boolean v5, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPaidConnectionAllowed:Z

    iget-boolean v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPrivateConnectionAllowed:Z

    iget-object v7, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRestrictedConnectionAllowedUids:Ljava/util/Set;

    iget v9, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutojoinDisallowedSecurityTypes:I

    move-object v1, p1

    invoke-virtual/range {v0 .. v9}, Lcom/android/server/wifi/WifiNetworkSelector;->getCandidatesFromScan(Ljava/util/List;Ljava/util/Set;Ljava/util/List;ZZZLjava/util/Set;ZI)Ljava/util/List;

    move-result-object v0

    .line 731
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedSelectionCarrierIds:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_111

    .line 732
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->filterCarrierCandidatesWhileInMotion(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    goto :goto_115

    .line 734
    :cond_111
    invoke-direct {p0, v0, v10, v11}, Lcom/android/server/wifi/WifiConnectivityManager;->filterDelayedCarrierSelectionCandidates(Ljava/util/List;Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v0

    .line 737
    :goto_115
    iput-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidates:Ljava/util/List;

    .line 738
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidatesTimestampMs:J

    .line 740
    iget v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDeviceMobilityState:I

    if-ne v2, v13, :cond_136

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 741
    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020031

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_136

    .line 743
    invoke-direct {p0, v0, v10, v11}, Lcom/android/server/wifi/WifiConnectivityManager;->filterCandidatesHighMovement(Ljava/util/List;Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v0

    :cond_136
    move-object v6, v0

    .line 746
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLastNetworkSelectionTimeStamp:J

    .line 747
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 748
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiNetworkSelector;->getConnectableScanDetails()Ljava/util/List;

    move-result-object v2

    .line 747
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiLastResortWatchdog;->updateAvailableNetworks(Ljava/util/List;)V

    .line 749
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiMetrics;->countScanResults(Ljava/util/List;)V

    if-eqz v6, :cond_157

    .line 751
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_15b

    :cond_157
    move-object/from16 v4, p4

    goto/16 :goto_1c8

    .line 759
    :cond_15b
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPaidConnectionAllowed:Z

    if-nez v0, :cond_167

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPrivateConnectionAllowed:Z

    if-eqz v0, :cond_164

    goto :goto_167

    :cond_164
    move-object/from16 v4, p4

    goto :goto_1a4

    :cond_167
    :goto_167
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 760
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForRestrictedConnections()Z

    move-result v0

    if-eqz v0, :cond_164

    .line 763
    invoke-interface {v6}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda5;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda5;-><init>()V

    .line 764
    invoke-static {v2}, Ljava/util/stream/Collectors;->groupingBy(Ljava/util/function/Function;)Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 766
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 768
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/util/List;

    .line 770
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_164

    move-object v0, p0

    move-object v5, p1

    move-object/from16 v4, p4

    move-object v1, v10

    .line 771
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiConnectivityManager;->handleCandidatesFromScanResultsUsingSecondaryCmmIfAvailable(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Ljava/util/List;)V

    return-void

    .line 781
    :goto_1a4
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->hasMultiInternetConnection()Z

    move-result v2

    if-eqz v2, :cond_1c4

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    invoke-virtual {v2}, Lcom/android/server/wifi/MultiInternetManager;->hasPendingConnectionRequests()Z

    move-result v2

    if-eqz v2, :cond_1c4

    .line 782
    invoke-direct {p0, v6, v10, v4}, Lcom/android/server/wifi/WifiConnectivityManager;->handleConnectToMultiInternetConnectionInternal(Ljava/util/List;Ljava/lang/String;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;)Z

    move-result v2

    if-eqz v2, :cond_1b9

    goto :goto_1c3

    :cond_1b9
    if-eqz v12, :cond_1c3

    .line 788
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 789
    invoke-virtual {v2, v12}, Lcom/android/server/wifi/WifiNetworkSelector;->isNetworkSelectionNeededForCmm(Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;)Z

    move-result v2

    if-nez v2, :cond_1c4

    :cond_1c3
    :goto_1c3
    return-void

    .line 796
    :cond_1c4
    invoke-direct {p0, v10, v6, v4, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->handleCandidatesFromScanResultsForPrimaryCmmUsingMbbIfAvailable(Ljava/lang/String;Ljava/util/List;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Ljava/util/List;)V

    return-void

    .line 752
    :goto_1c8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":  No candidates"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 753
    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiConnectivityManager;->handleScanResultsWithNoCandidate(Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;)V

    return-void
.end method

.method private handleScanResultsWithCandidate(Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Z)V
    .registers 4

    .line 417
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiMetrics;->noteFirstNetworkSelectionAfterBoot(Z)V

    .line 418
    invoke-interface {p1, v0, p2}, Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;->onHandled(ZZ)V

    return-void
.end method

.method private handleScanResultsWithNoCandidate(Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;)V
    .registers 4

    .line 403
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_10

    .line 404
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOpenNetworkNotifier:Lcom/android/server/wifi/OpenNetworkNotifier;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 405
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNetworkSelector;->getFilteredScanDetailsForOpenUnsavedNetworks()Ljava/util/List;

    move-result-object v1

    .line 404
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->handleScanResults(Ljava/util/List;)V

    .line 407
    :cond_10
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiMetrics;->noteFirstNetworkSelectionAfterBoot(Z)V

    .line 408
    invoke-interface {p1, v0, v0}, Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;->onHandled(ZZ)V

    return-void
.end method

.method private handleScreenStateChanged(Z)V
    .registers 11

    .line 3097
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleScreenStateChanged: screenOn="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3099
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScreenOn:Z

    .line 3100
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiNetworkSelector;->setScreenState(Z)V

    .line 3102
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_30

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 3103
    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f02002a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 3104
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->setInitialScanState(I)V

    .line 3107
    :cond_30
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOpenNetworkNotifier:Lcom/android/server/wifi/OpenNetworkNotifier;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->handleScreenStateChanged(Z)V

    .line 3109
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScreenOn:Z

    if-eqz p1, :cond_5a

    .line 3111
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedPnoScanPending:Z

    .line 3112
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedPnoScanToken:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiThreadRunner;->removeCallbacks(Ljava/lang/Object;)V

    .line 3114
    iget p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNextScreenOnConnectivityScanDelayMs:I

    if-lez p1, :cond_61

    .line 3115
    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v4, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    iget p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNextScreenOnConnectivityScanDelayMs:I

    int-to-long v5, p1

    const-string v7, "Trigger screen on scan"

    iget-object v8, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedStartPeriodicScanToken:Ljava/lang/Object;

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wifi/WifiThreadRunner;->postDelayed(Ljava/lang/Runnable;JLjava/lang/String;Ljava/lang/Object;)Z

    .line 3119
    iput v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNextScreenOnConnectivityScanDelayMs:I

    return-void

    .line 3123
    :cond_5a
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedStartPeriodicScanToken:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiThreadRunner;->removeCallbacks(Ljava/lang/Object;)V

    .line 3125
    :cond_61
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->startConnectivityScan(Z)V

    return-void
.end method

.method private hasNoPotentialNetworkAvailable()Z
    .registers 5

    .line 3207
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    const/16 v1, 0x3f2

    .line 3208
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getSavedNetworks(I)Ljava/util/List;

    move-result-object v0

    .line 3210
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    if-lez v0, :cond_10

    return v2

    .line 3214
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    const/4 v3, 0x1

    .line 3215
    invoke-virtual {v0, v1, v3}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getProviderConfigs(IZ)Ljava/util/List;

    move-result-object v0

    .line 3217
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1e

    return v2

    .line 3221
    :cond_1e
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 3222
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getAllApprovedNetworkSuggestions()Ljava/util/Set;

    move-result-object v0

    .line 3224
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_2b

    return v2

    .line 3229
    :cond_2b
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOpenNetworkNotifier:Lcom/android/server/wifi/OpenNetworkNotifier;

    invoke-virtual {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->isSettingEnabled()Z

    move-result p0

    if-eqz p0, :cond_34

    return v2

    :cond_34
    return v3
.end method

.method private isClientModeManagerConnectedOrConnectingToCandidate(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 8

    .line 1698
    iget v0, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 1700
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->getConnectingWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 1701
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    .line 1699
    invoke-static {v1, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->coalesce(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2f

    .line 1702
    iget v4, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-eq v0, v4, :cond_2d

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 1705
    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f020029

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1707
    invoke-virtual {v1, p2}, Landroid/net/wifi/WifiConfiguration;->isLinked(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-eqz v0, :cond_2f

    :cond_2d
    move v0, v3

    goto :goto_30

    :cond_2f
    move v0, v2

    .line 1712
    :goto_30
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConnectivityHelper;->isFirmwareRoamingSupported()Z

    move-result v1

    if-eqz v1, :cond_39

    return v0

    .line 1719
    :cond_39
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->getConnectingBssid()Ljava/lang/String;

    move-result-object v1

    .line 1720
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->getConnectedBssid()Ljava/lang/String;

    move-result-object v4

    .line 1718
    invoke-static {v1, v4}, Lcom/android/server/wifi/WifiConnectivityManager;->coalesce(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1722
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v4

    if-nez v4, :cond_72

    .line 1724
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isClientModeManagerConnectedOrConnectingToCandidate("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "): bad candidate - "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " scanResult is null!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return v0

    .line 1728
    :cond_72
    iget-object p0, v4, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    if-eqz v0, :cond_7d

    .line 1730
    invoke-static {p0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7d

    return v3

    :cond_7d
    return v2
.end method

.method private isSimultaneousBandSupported(IILjava/lang/String;)Z
    .registers 8

    const/4 v0, 0x0

    if-ne p1, p2, :cond_4

    return v0

    .line 439
    :cond_4
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v1, p3}, Lcom/android/server/wifi/WifiNative;->getSupportedBandCombinations(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p3

    .line 441
    const-string v1, "WifiConnectivityManager"

    if-nez p3, :cond_14

    .line 442
    const-string p0, "getSupportedBandCombinations is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 445
    :cond_14
    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_18
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 446
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    const/4 p0, 0x1

    return p0

    .line 450
    :cond_3a
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_5c

    .line 451
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "band "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " and "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " are not supported simultaneously"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5c
    return v0
.end method

.method private isValidScanTypeArray([I)Z
    .registers 6

    .line 3299
    array-length p0, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    if-ge v1, p0, :cond_11

    aget v2, p1, v1

    if-ltz v2, :cond_10

    const/4 v3, 0x2

    if-le v2, v3, :cond_d

    goto :goto_10

    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_10
    :goto_10
    return v0

    :cond_11
    const/4 p0, 0x1

    return p0
.end method

.method private isValidScheduleArray([I)Z
    .registers 6

    .line 3290
    array-length p0, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    const/4 v2, 0x1

    if-ge v1, p0, :cond_e

    aget v3, p1, v1

    if-ge v3, v2, :cond_b

    return v0

    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_e
    return v2
.end method

.method private synthetic lambda$connectToNetworkForPrimaryCmmUsingMbbIfAvailable$10(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V
    .registers 4

    .line 1807
    new-instance v0, Lcom/android/server/wifi/WifiConnectivityManager$5;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager$5;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;)V

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->connectToNetworkUsingCmm(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/WifiConnectivityManager$ConnectHandler;)V

    return-void
.end method

.method private synthetic lambda$connectToNetworkForPrimaryCmmUsingMbbIfAvailable$11(Ljava/lang/Runnable;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V
    .registers 4

    .line 1893
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->resetNetworkSwitchDialog()V

    .line 1894
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1895
    iget p0, p3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 1896
    invoke-virtual {p3}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object p1

    .line 1895
    invoke-interface {p2, p0, p1}, Lcom/android/server/wifi/ClientMode;->onNetworkSwitchAccepted(ILjava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$connectToNetworkForPrimaryCmmUsingMbbIfAvailable$12(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ClientModeManager;)V
    .registers 5

    .line 1899
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "User rejected network switch to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1900
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1899
    const-string v1, "WifiConnectivityManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 1901
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSwitchDialogRejected:Z

    .line 1902
    iget p0, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 1903
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object p1

    .line 1902
    invoke-interface {p2, p0, p1}, Lcom/android/server/wifi/ClientMode;->onNetworkSwitchRejected(ILjava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$filterCandidatesHighMovement$7(ILcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 5

    .line 940
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCachedWifiCandidates:Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    iget-object v0, v0, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;->candidateRssiMap:Ljava/util/Map;

    invoke-interface {p2}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCachedWifiCandidates:Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;->candidateRssiMap:Ljava/util/Map;

    .line 941
    invoke-interface {p2}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 942
    invoke-interface {p2}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getScanRssi()I

    move-result p2

    sub-int/2addr p0, p2

    .line 941
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    if-ge p0, p1, :cond_2d

    const/4 p0, 0x1

    return p0

    :cond_2d
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$getAllScanOptimizationNetworks$15(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 5

    .line 2790
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    if-eqz v0, :cond_5b

    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-nez v0, :cond_12

    .line 2791
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverConnected()Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 2792
    :cond_12
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkEnabled()Z

    move-result v0

    if-eqz v0, :cond_5b

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 2794
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v1

    if-eqz v1, :cond_27

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    goto :goto_29

    :cond_27
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 2793
    :goto_29
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->isNetworkTemporarilyDisabledByUser(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5b

    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const/4 v1, -0x1

    if-eqz v0, :cond_4a

    .line 2796
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v0

    if-eqz v0, :cond_4a

    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    if-eq v0, v1, :cond_4a

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 2799
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I

    move-result v2

    .line 2798
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isSimReady(I)Z

    move-result v0

    if-eqz v0, :cond_5b

    :cond_4a
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    if-eq v0, v1, :cond_59

    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-boolean p1, p1, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    .line 2801
    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isCarrierNetworkOffloadEnabled(IZ)Z

    move-result p0

    if-nez p0, :cond_59

    goto :goto_5b

    :cond_59
    const/4 p0, 0x0

    return p0

    :cond_5b
    :goto_5b
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$handleCandidatesFromScanResultsUsingSecondaryCmmIfAvailable$6(Ljava/lang/String;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;Lcom/android/server/wifi/ClientModeManager;)V
    .registers 12

    if-nez p9, :cond_1a

    .line 853
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": Secondary client mode manager request returned null, aborting (wifi off?)"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 855
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->handleScanResultsWithNoCandidate(Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;)V

    return-void

    .line 860
    :cond_1a
    invoke-interface {p9}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_50

    .line 861
    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p7, ": Secondary client mode manager request returned primary, falling back to single client mode manager flow."

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    invoke-direct {p0, p6}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 865
    invoke-interface {p3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p3

    .line 866
    invoke-interface {p4}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p4

    .line 865
    invoke-static {p3, p4}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object p3

    .line 867
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p4

    invoke-interface {p3, p4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    .line 863
    invoke-direct {p0, p1, p3, p2, p5}, Lcom/android/server/wifi/WifiConnectivityManager;->handleCandidatesFromScanResultsForPrimaryCmmUsingMbbIfAvailable(Ljava/lang/String;Ljava/util/List;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Ljava/util/List;)V

    return-void

    :cond_50
    if-eqz p6, :cond_72

    .line 876
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ":  WNS candidate(primary)-"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p6, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 879
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p3

    .line 878
    invoke-direct {p0, p3, p6}, Lcom/android/server/wifi/WifiConnectivityManager;->connectToNetworkUsingCmmWithoutMbb(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V

    .line 882
    :cond_72
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":  WNS candidate(secondary)-"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p7, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " / "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 886
    invoke-direct {p0, p9, p7}, Lcom/android/server/wifi/WifiConnectivityManager;->connectToNetworkUsingCmmWithoutMbb(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V

    .line 889
    invoke-virtual {p7}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result p1

    .line 888
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->handleScanResultsWithCandidate(Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Z)V

    return-void
.end method

.method private synthetic lambda$handleConnectToMultiInternetConnectionInternal$1(Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 4

    .line 499
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p1

    invoke-interface {p3}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result p3

    .line 500
    invoke-virtual {p2}, Lcom/android/server/wifi/ConcreteClientModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object p2

    .line 498
    invoke-virtual {p0, p1, p3, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->filterMultiInternetFrequency(IILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$handleConnectToMultiInternetConnectionInternal$2(Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 7

    .line 507
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v0

    invoke-interface {p3}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result v1

    .line 508
    invoke-virtual {p2}, Lcom/android/server/wifi/ConcreteClientModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v2

    .line 507
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->filterMultiInternetFrequency(IILjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4a

    .line 509
    invoke-interface {p3}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object p0

    iget-object p0, p0, Lcom/android/server/wifi/WifiCandidates$Key;->bssid:Landroid/net/MacAddress;

    invoke-virtual {p2, p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->isAffiliatedLinkBssid(Landroid/net/MacAddress;)Z

    move-result p0

    if-nez p0, :cond_4a

    .line 510
    invoke-interface {p3}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object p0

    iget-object p0, p0, Lcom/android/server/wifi/WifiCandidates$Key;->matchInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    iget-object p0, p0, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object p2

    .line 509
    invoke-static {p0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4a

    .line 511
    invoke-interface {p3}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object p0

    iget p0, p0, Lcom/android/server/wifi/WifiCandidates$Key;->networkId:I

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result p2

    if-ne p0, p2, :cond_4a

    .line 512
    invoke-interface {p3}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object p0

    iget p0, p0, Lcom/android/server/wifi/WifiCandidates$Key;->securityType:I

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getCurrentSecurityType()I

    move-result p1

    if-ne p0, p1, :cond_4a

    const/4 p0, 0x1

    return p0

    :cond_4a
    const/4 p0, 0x0

    return p0
.end method

.method private static synthetic lambda$handleConnectToMultiInternetConnectionInternal$3(Ljava/util/Map;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 4

    .line 519
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result v0

    invoke-static {v0}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result v0

    .line 520
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 521
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object p1

    iget-object p1, p1, Lcom/android/server/wifi/WifiCandidates$Key;->bssid:Landroid/net/MacAddress;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 520
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2e

    const/4 p0, 0x1

    return p0

    :cond_2e
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$handleConnectToMultiInternetConnectionInternal$4(Ljava/lang/String;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;ZLandroid/net/wifi/WifiConfiguration;Ljava/lang/String;Lcom/android/server/wifi/ClientModeManager;)V
    .registers 9

    if-nez p6, :cond_1a

    .line 571
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": Secondary client mode manager request returned null, aborting (wifi off?)"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 573
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->handleScanResultsWithNoCandidate(Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;)V

    return-void

    .line 578
    :cond_1a
    invoke-interface {p6}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-eq v0, v1, :cond_47

    .line 579
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": Secondary client mode manager request returned"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 580
    invoke-interface {p6}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " ,falling back to single client mode manager flow."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 579
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return-void

    .line 584
    :cond_47
    instance-of v0, p6, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-nez v0, :cond_60

    .line 585
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": Secondary client mode manager request returned not for concrete client mode manager, falling back to single client mode manager flow."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return-void

    .line 591
    :cond_60
    move-object v0, p6

    check-cast v0, Lcom/android/server/wifi/ConcreteClientModeManager;

    const/4 v1, 0x1

    .line 592
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->setSecondaryInternet(Z)V

    .line 593
    invoke-virtual {v0, p3}, Lcom/android/server/wifi/ConcreteClientModeManager;->setSecondaryInternetDbsAp(Z)V

    .line 594
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": WNS candidate(secondary)-"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " / "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 596
    invoke-virtual {p4}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    .line 597
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object p1

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " isDbsAp "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 594
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 600
    new-instance p1, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p1, p4}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    .line 601
    iput-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    .line 602
    iput-object p5, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 603
    invoke-direct {p0, p6, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->connectToNetworkUsingCmmWithoutMbb(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V

    .line 606
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result p1

    .line 605
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->handleScanResultsWithCandidate(Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Z)V

    return-void
.end method

.method private synthetic lambda$handleScreenStateChanged$17()V
    .registers 2

    const/4 v0, 0x0

    .line 3116
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->startConnectivityScan(Z)V

    return-void
.end method

.method private synthetic lambda$new$9()V
    .registers 4

    .line 1621
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    new-instance v1, Lcom/android/server/wifi/WifiConnectivityManager$OnNetworkUpdateListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/WifiConnectivityManager$OnNetworkUpdateListener;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConnectivityManager-IA;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->addOnNetworkUpdateListener(Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;)V

    return-void
.end method

.method private synthetic lambda$retryConnectionOnLatestCandidates$18(ZLcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/MacAddress;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_10

    .line 3448
    invoke-interface {p4}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object p1

    iget-object p1, p1, Lcom/android/server/wifi/WifiCandidates$Key;->matchInfo:Lcom/android/server/wifi/ScanResultMatchInfo;

    .line 3447
    invoke-virtual {p2, p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->matchForNetworkSelection(Lcom/android/server/wifi/ScanResultMatchInfo;)Landroid/net/wifi/SecurityParams;

    move-result-object p1

    if-eqz p1, :cond_10

    return v0

    .line 3452
    :cond_10
    invoke-interface {p4}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object p1

    iget-object p1, p1, Lcom/android/server/wifi/WifiCandidates$Key;->bssid:Landroid/net/MacAddress;

    invoke-virtual {p3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1d

    return v0

    .line 3456
    :cond_1d
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 3457
    invoke-interface {p4}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getNetworkConfigId()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-eqz p1, :cond_4d

    .line 3458
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 3459
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result p2

    if-eqz p2, :cond_34

    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    goto :goto_36

    :cond_34
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 3458
    :goto_36
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiConfigManager;->isNetworkTemporarilyDisabledByUser(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3d

    goto :goto_4d

    .line 3462
    :cond_3d
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkEnabled()Z

    move-result p0

    if-eqz p0, :cond_4d

    iget-boolean p0, p1, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    if-eqz p0, :cond_4d

    const/4 p0, 0x1

    return p0

    :cond_4d
    :goto_4d
    return v0
.end method

.method private synthetic lambda$scheduleDelayedCarrierPartialScanIfNeeded$8()V
    .registers 1

    .line 1083
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->startDelayedCarrierPartialScan()V

    return-void
.end method

.method private synthetic lambda$schedulePeriodicScanTimer$16()V
    .registers 2

    const/4 v0, 0x0

    .line 3000
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPeriodicScanTimerSet:Z

    .line 3002
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScreenOn:Z

    if-eqz v0, :cond_a

    .line 3003
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->startPeriodicSingleScan()V

    :cond_a
    return-void
.end method

.method private synthetic lambda$triggerConnectToNetworkUsingMbbIfAvailable$13(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;Lcom/android/server/wifi/ClientModeManager;)V
    .registers 6

    .line 2114
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "connectToNetwork: received requested ClientModeManager "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    if-nez p3, :cond_19

    .line 2117
    const-string p1, "connectToNetwork: Wifi has been toggled off, aborting"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return-void

    .line 2122
    :cond_19
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->isClientModeManagerConnectedOrConnectingToCandidate(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 2124
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "connectToNetwork: already connected or connecting to candidate="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " on "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return-void

    .line 2128
    :cond_39
    invoke-interface {p3}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne v0, v1, :cond_46

    .line 2129
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementMakeBeforeBreakTriggerCount()V

    .line 2131
    :cond_46
    invoke-direct {p0, p3, p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->triggerConnectToNetworkUsingCmm(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$triggerScanOnNetworkChanges$14()V
    .registers 2

    const/4 v0, 0x0

    .line 2322
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedPnoScanPending:Z

    .line 2323
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->startConnectivityScan(Z)V

    return-void
.end method

.method private loadIntArrayFromOverlay(I)[I
    .registers 2

    .line 3282
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p0

    if-eqz p0, :cond_11

    .line 3283
    array-length p1, p0

    if-nez p1, :cond_10

    goto :goto_11

    :cond_10
    return-object p0

    :cond_11
    :goto_11
    const/4 p0, 0x0

    return-object p0
.end method

.method private loadScanScheduleArrayFromOverlay(I[ILjava/lang/String;)[I
    .registers 5

    .line 3242
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->loadIntArrayFromOverlay(I)[I

    move-result-object p1

    .line 3243
    const-string v0, "WifiConnectivityManager"

    if-nez p1, :cond_1d

    .line 3245
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not configured! Using default scan schedule"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 3248
    :cond_1d
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->isValidScheduleArray([I)Z

    move-result p0

    if-nez p0, :cond_38

    .line 3250
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is misconfigured! Using default scan schedule"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    :cond_38
    return-object p1
.end method

.method private loadScanSchedulesAndScanTypesIfNeeded()V
    .registers 4

    .line 3309
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleScanScheduleSec:[I

    if-nez v0, :cond_11

    .line 3310
    sget-object v0, Lcom/android/server/wifi/WifiConnectivityManager;->DEFAULT_SCANNING_SCHEDULE_SEC:[I

    const-string v1, "mConnectedSingleScanScheduleSec"

    const v2, 0x7f010005

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->loadScanScheduleArrayFromOverlay(I[ILjava/lang/String;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleScanScheduleSec:[I

    .line 3314
    :cond_11
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleScanType:[I

    if-nez v0, :cond_22

    .line 3315
    sget-object v0, Lcom/android/server/wifi/WifiConnectivityManager;->DEFAULT_SCANNING_TYPE:[I

    const-string v1, "mConnectedSingleScanType"

    const v2, 0x7f010006

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->loadScanTypeArrayFromOverlay(I[ILjava/lang/String;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleScanType:[I

    .line 3321
    :cond_22
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDisconnectedSingleScanScheduleSec:[I

    if-nez v0, :cond_33

    .line 3322
    sget-object v0, Lcom/android/server/wifi/WifiConnectivityManager;->DEFAULT_SCANNING_SCHEDULE_SEC:[I

    const-string v1, "mDisconnectedSingleScanScheduleSec"

    const v2, 0x7f01000a

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->loadScanScheduleArrayFromOverlay(I[ILjava/lang/String;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDisconnectedSingleScanScheduleSec:[I

    .line 3326
    :cond_33
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDisconnectedSingleScanType:[I

    if-nez v0, :cond_44

    .line 3327
    sget-object v0, Lcom/android/server/wifi/WifiConnectivityManager;->DEFAULT_SCANNING_TYPE:[I

    const-string v1, "mDisconnectedSingleScanType"

    const v2, 0x7f01000b

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->loadScanTypeArrayFromOverlay(I[ILjava/lang/String;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDisconnectedSingleScanType:[I

    .line 3334
    :cond_44
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleSavedNetworkSingleScanScheduleSec:[I

    if-nez v0, :cond_55

    .line 3335
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleScanScheduleSec:[I

    const-string v1, "mConnectedSingleSavedNetworkSingleScanScheduleSec"

    const v2, 0x7f010018

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->loadScanScheduleArrayFromOverlay(I[ILjava/lang/String;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleSavedNetworkSingleScanScheduleSec:[I

    .line 3340
    :cond_55
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleSavedNetworkSingleScanType:[I

    if-nez v0, :cond_66

    .line 3341
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleScanType:[I

    const-string v1, "mConnectedSingleSavedNetworkSingleScanType"

    const v2, 0x7f010019

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->loadScanTypeArrayFromOverlay(I[ILjava/lang/String;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleSavedNetworkSingleScanType:[I

    :cond_66
    return-void
.end method

.method private loadScanTypeArrayFromOverlay(I[ILjava/lang/String;)[I
    .registers 5

    .line 3263
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->loadIntArrayFromOverlay(I)[I

    move-result-object p1

    .line 3264
    const-string v0, "WifiConnectivityManager"

    if-nez p1, :cond_1d

    .line 3266
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not configured! Using default scan types"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 3269
    :cond_1d
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->isValidScanTypeArray([I)Z

    move-result p0

    if-nez p0, :cond_38

    .line 3271
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is misconfigured! Using default scan types"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    :cond_38
    return-object p1
.end method

.method private localLog(Ljava/lang/String;)V
    .registers 3

    .line 292
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 293
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_f

    const-string p0, "WifiConnectivityManager"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_f
    return-void
.end method

.method private mergePasspointPnoScanCandidates(Ljava/util/List;)Ljava/util/List;
    .registers 5

    .line 2811
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    const/4 v1, 0x1

    .line 2812
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getWifiConfigsForPasspointProfiles(Z)Ljava/util/List;

    move-result-object v0

    .line 2813
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 2814
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getAllPasspointScanOptimizationSuggestionNetworks(Z)Ljava/util/List;

    move-result-object p0

    .line 2813
    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2816
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_17

    return-object p1

    .line 2821
    :cond_17
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    const/4 v1, 0x2

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 2822
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    .line 2823
    invoke-interface {v0, v2, p0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2824
    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2828
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {v0, p0, p1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    .line 2827
    invoke-interface {v1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v1
.end method

.method private noteConnectionAttempt(J)V
    .registers 5

    .line 1680
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "noteConnectionAttempt: timeMillis="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 1681
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectionAttemptTimeStamps:Ljava/util/LinkedList;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    return-void
.end method

.method private pnoPasspointResultFound(Ljava/util/List;)Z
    .registers 5

    .line 1430
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanPasspointSsids:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 1431
    :cond_a
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ScanDetail;

    .line 1432
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanPasspointSsids:Ljava/util/Set;

    invoke-virtual {v0}, Lcom/android/server/wifi/ScanDetail;->getSSID()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_28
    return v1
.end method

.method private resetLastPeriodicSingleScanTimeStamp()V
    .registers 3

    const-wide/high16 v0, -0x8000000000000000L

    .line 2521
    iput-wide v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLastPeriodicSingleScanTimeStamp:J

    return-void
.end method

.method private resetNetworkSwitchDialog()V
    .registers 3

    .line 1784
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->dismissNetworkSwitchDialog()V

    const/4 v0, 0x0

    .line 1785
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSwitchDialogRejected:Z

    const-wide/16 v0, 0x0

    .line 1786
    iput-wide v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mTimeToReenableNetworkSwitchDialogsMs:J

    return-void
.end method

.method private retrieveWifiScanner()V
    .registers 2

    .line 3655
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

    if-eqz v0, :cond_5

    return-void

    .line 3656
    :cond_5
    const-class v0, Lcom/android/server/wifi/scanner/WifiScannerInternal;

    invoke-static {v0}, Lcom/android/server/wifi/WifiLocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/scanner/WifiScannerInternal;

    iput-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

    if-nez v0, :cond_19

    .line 3658
    const-string p0, "WifiConnectivityManager"

    const-string v0, "Got a null instance of WifiScanner!"

    invoke-static {p0, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3662
    :cond_19
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInternalAllSingleScanListener:Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/scanner/WifiScannerInternal;->registerScanListener(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;)V

    return-void
.end method

.method private retryConnectionOnLatestCandidates(Lcom/android/server/wifi/ClientModeManager;Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 14

    .line 3434
    const-string v0, "Automatic retry on the next best WNS candidate-"

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidates:Ljava/util/List;

    if-eqz v2, :cond_1c

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_1c

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 3435
    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidatesTimestampMs:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x2710

    cmp-long v2, v2, v4

    if-lez v2, :cond_1f

    :cond_1c
    move-object v3, p2

    goto/16 :goto_9c

    .line 3440
    :cond_1f
    invoke-static {p2}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v2

    .line 3442
    invoke-static {p3}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v3

    .line 3443
    iget-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidates:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    .line 3444
    iget-object v5, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidates:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda19;

    invoke-direct {v6, p0, p4, v3, v2}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;ZLcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/MacAddress;)V

    .line 3445
    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p4

    .line 3465
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {p4, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/util/List;

    iput-object p4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidates:Ljava/util/List;

    .line 3466
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p4

    if-ne v4, p4, :cond_4f

    goto :goto_9b

    .line 3469
    :cond_4f
    iget-object p4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidates:Ljava/util/List;

    invoke-virtual {p4, v2}, Lcom/android/server/wifi/WifiNetworkSelector;->selectNetwork(Ljava/util/List;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p4

    if-eqz p4, :cond_9b

    .line 3471
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3474
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;
    :try_end_6c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_6c} :catch_99

    const/16 v7, 0xa

    const/4 v8, 0x0

    const-wide/16 v5, 0x2710

    move-object v3, p2

    move-object v4, p3

    :try_start_73
    invoke-virtual/range {v2 .. v8}, Lcom/android/server/wifi/WifiBlocklistMonitor;->blockBssidForDurationMs(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;JII)V

    .line 3477
    invoke-virtual {p4}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p2

    .line 3478
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object p2
    :try_end_7e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_73 .. :try_end_7e} :catch_9f

    .line 3479
    const-string p3, "any"

    if-nez p2, :cond_84

    move-object p2, p3

    goto :goto_86

    .line 3480
    :cond_84
    :try_start_84
    iget-object p2, p2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    .line 3481
    :goto_86
    invoke-direct {p0, p4}, Lcom/android/server/wifi/WifiConnectivityManager;->shouldUseBssidAny(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-eqz v0, :cond_8d

    goto :goto_8e

    :cond_8d
    move-object p3, p2

    .line 3484
    :goto_8e
    invoke-direct {p0, p1, p4, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->triggerConnectToNetworkUsingCmm(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    .line 3487
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    sget-object p2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->stopAllClientModeManagersInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V

    return-void

    :catch_99
    move-object v3, p2

    goto :goto_9f

    :cond_9b
    :goto_9b
    return-void

    .line 3437
    :goto_9c
    iput-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidates:Ljava/util/List;
    :try_end_9e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_84 .. :try_end_9e} :catch_9f

    return-void

    .line 3491
    :catch_9f
    :goto_9f
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "retryConnectionOnLatestCandidates: failed to create MacAddress from bssid="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3493
    iput-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidates:Ljava/util/List;

    return-void
.end method

.method private scheduleDelayedCarrierPartialScanIfNeeded(Z)V
    .registers 10

    if-eqz p1, :cond_38

    .line 1077
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierPartialScanScheduled:Z

    if-nez p1, :cond_38

    iget p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_c

    goto :goto_38

    .line 1081
    :cond_c
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Scheduling delayed carrier partial scan to run in "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierSelectionTimeMs:J

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "WifiConnectivityManager"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1083
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v3, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    iget-wide v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierSelectionTimeMs:J

    const-string v6, "Trigger delayed carrier partial scan"

    iget-object v7, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierPartialScanToken:Ljava/lang/Object;

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/WifiThreadRunner;->postDelayed(Ljava/lang/Runnable;JLjava/lang/String;Ljava/lang/Object;)Z

    .line 1087
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierPartialScanScheduled:Z

    :cond_38
    :goto_38
    return-void
.end method

.method private scheduleDelayedConnectivityScan(I)V
    .registers 10

    .line 3031
    const-string v0, "scheduleDelayedConnectivityScan"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3033
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 3034
    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    int-to-long v4, p1

    add-long v3, v2, v4

    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRestartScanListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v7, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mEventHandler:Lcom/android/server/wifi/RunnerHandler;

    const/4 v2, 0x2

    .line 3033
    const-string v5, "WifiConnectivityManager Restart Scan"

    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    return-void
.end method

.method private scheduleDelayedSingleScan(Z)V
    .registers 10

    .line 3019
    const-string v0, "scheduleDelayedSingleScan"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3021
    new-instance v6, Lcom/android/server/wifi/WifiConnectivityManager$RestartSingleScanListener;

    invoke-direct {v6, p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager$RestartSingleScanListener;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Z)V

    .line 3023
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 3024
    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x7d0

    add-long v3, v2, v4

    const-string v5, "WifiConnectivityManager Restart Single Scan"

    iget-object v7, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mEventHandler:Lcom/android/server/wifi/RunnerHandler;

    const/4 v2, 0x2

    .line 3023
    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    return-void
.end method

.method private scheduleHighMvmtDelayedPartialScan(J)V
    .registers 10

    .line 2971
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 2972
    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    add-long v2, v1, p1

    iget-object v5, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mHighMvmtDelayedPartialScanListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mEventHandler:Lcom/android/server/wifi/RunnerHandler;

    const/4 v1, 0x2

    .line 2971
    const-string v4, "WifiConnectivityManager Schedule Delayed Partial Scan Timer"

    invoke-virtual/range {v0 .. v6}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    const/4 p1, 0x1

    .line 2974
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mHighMvmtDelayedPartialScanTimerSet:Z

    return-void
.end method

.method private schedulePeriodicScanTimer(I)V
    .registers 9

    .line 2993
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPeriodicScanTimerSet:Z

    if-eqz v0, :cond_c

    .line 2994
    const-string p0, "WifiConnectivityManager"

    const-string p1, "A periodic scan was already scheduled."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2997
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "schedulePeriodicScanTimer intervalMs "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 2998
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPeriodicScanTimerSet:Z

    .line 2999
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    int-to-long v3, p1

    const-string v5, "Schedule next periodic scan"

    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPeriodicScanTimerToken:Ljava/lang/Object;

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/WifiThreadRunner;->postDelayed(Ljava/lang/Runnable;JLjava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method private scheduleWatchdogTimer()V
    .registers 9

    .line 2948
    const-string v0, "scheduleWatchdogTimer"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 2949
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020047

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 v0, 0x2

    :goto_15
    move v2, v0

    goto :goto_19

    :cond_17
    const/4 v0, 0x3

    goto :goto_15

    .line 2953
    :goto_19
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 2954
    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v3

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v5, 0x7f050078

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    int-to-long v5, v0

    add-long/2addr v3, v5

    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWatchdogListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v7, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mEventHandler:Lcom/android/server/wifi/RunnerHandler;

    .line 2953
    const-string v5, "WifiConnectivityManager Schedule Watchdog Timer"

    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    const/4 v0, 0x1

    .line 2958
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWatchdogScanTimerSet:Z

    return-void
.end method

.method private setAutoJoinEnabled(Z)V
    .registers 2

    .line 3763
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabled:Z

    .line 3764
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->updateRunningState()V

    return-void
.end method

.method private setInitialScanState(I)V
    .registers 4

    .line 2509
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SetInitialScanState to : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiConnectivityManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2510
    iput p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInitialScanState:I

    return-void
.end method

.method private setScanChannels(Landroid/net/wifi/WifiScanner$ScanSettings;)Z
    .registers 7

    .line 2165
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_3b

    .line 2167
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050061

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    const v1, 0xea60

    mul-int/2addr v0, v1

    int-to-long v0, v0

    .line 2169
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050062

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    .line 2171
    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2172
    invoke-virtual {v3}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f050063

    .line 2173
    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    .line 2176
    invoke-virtual {p0, v2, v3, v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->fetchChannelSetForPartialScan(IIJ)Ljava/util/Set;

    move-result-object v0

    goto :goto_41

    .line 2178
    :cond_3b
    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->fetchChannelSetForNetworkForPartialScan(I)Ljava/util/Set;

    move-result-object v0

    :goto_41
    const/4 v1, 0x0

    if-eqz v0, :cond_75

    .line 2181
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v2

    if-eqz v2, :cond_75

    .line 2183
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result p0

    new-array p0, p0, [Landroid/net/wifi/WifiScanner$ChannelSpec;

    iput-object p0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    .line 2184
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_56
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 2185
    iget-object v2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    add-int/lit8 v3, v1, 0x1

    new-instance v4, Landroid/net/wifi/WifiScanner$ChannelSpec;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {v4, v0}, Landroid/net/wifi/WifiScanner$ChannelSpec;-><init>(I)V

    aput-object v4, v2, v1

    move v1, v3

    goto :goto_56

    :cond_73
    const/4 p0, 0x1

    return p0

    .line 2189
    :cond_75
    const-string p1, "No history scan channels found, Perform full band scan"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return v1
.end method

.method private setSingleScanningSchedule([I)V
    .registers 2

    .line 2467
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleSec:[I

    return-void
.end method

.method private setSingleScanningType([I)V
    .registers 2

    .line 2472
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanType:[I

    return-void
.end method

.method private setWifiEnabled(Z)V
    .registers 4

    .line 3748
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiEnabled:Z

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    if-eqz p1, :cond_a

    .line 3750
    const-string v0, "enabled"

    goto :goto_c

    :cond_a
    const-string v0, "disabled"

    :goto_c
    const-string v1, "Set WiFi "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    if-nez p1, :cond_1a

    .line 3753
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->resetOnWifiDisable()V

    .line 3755
    :cond_1a
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiEnabled:Z

    .line 3756
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->updateRunningState()V

    return-void
.end method

.method private shouldConnect()Z
    .registers 5

    .line 2066
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 2067
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScreenOn:Z

    const/4 v3, 0x1

    if-nez v2, :cond_1d

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->shouldSkipConnectionAttempt(J)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 2068
    const-string v0, "connectToNetwork: Too many connection attempts. Skipping this attempt!"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 2069
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mTotalConnectivityAttemptsRateLimited:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mTotalConnectivityAttemptsRateLimited:I

    const/4 p0, 0x0

    return p0

    .line 2072
    :cond_1d
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->noteConnectionAttempt(J)V

    return v3
.end method

.method private shouldSkipConnectionAttempt(J)Z
    .registers 8

    .line 1660
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectionAttemptTimeStamps:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 1662
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 1663
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 1664
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    sub-long v1, p1, v1

    const-wide/32 v3, 0x3a980

    cmp-long v1, v1, v3

    if-lez v1, :cond_23

    .line 1666
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_6

    .line 1673
    :cond_23
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectionAttemptTimeStamps:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->size()I

    move-result p0

    const/4 p1, 0x6

    if-lt p0, p1, :cond_2e

    const/4 p0, 0x1

    return p0

    :cond_2e
    const/4 p0, 0x0

    return p0
.end method

.method private shouldSkipSufficiencyCheck(Z)Z
    .registers 7

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    return v0

    .line 622
    :cond_4
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPaidConnectionAllowed:Z

    const-string v1, "WifiConnectivityManager"

    const/4 v2, 0x1

    if-nez p1, :cond_f

    iget-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPrivateConnectionAllowed:Z

    if-eqz p1, :cond_2a

    .line 625
    :cond_f
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPaidConnectionRequestorWs:Landroid/os/WorkSource;

    if-eqz p1, :cond_14

    goto :goto_16

    .line 627
    :cond_14
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPrivateConnectionRequestorWs:Landroid/os/WorkSource;

    :goto_16
    if-nez p1, :cond_1d

    .line 629
    const-string v3, "Both mOemPaidConnectionRequestorWs & mOemPrivateConnectionRequestorWs are null!"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1d
    if-eqz p1, :cond_2a

    .line 632
    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    sget-object v4, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    .line 633
    invoke-virtual {v3, p1, v4, v0}, Lcom/android/server/wifi/ActiveModeWarden;->canRequestMoreClientModeManagersInRole(Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientRole;Z)Z

    move-result p1

    if-eqz p1, :cond_2a

    return v2

    .line 639
    :cond_2a
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->isMultiInternetConnectionRequested()Z

    move-result p1

    if-eqz p1, :cond_45

    .line 640
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetConnectionRequestorWs:Landroid/os/WorkSource;

    if-nez p1, :cond_3a

    .line 641
    const-string p1, "mMultiInternetConnectionRequestorWs is null!"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_45

    .line 642
    :cond_3a
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    sget-object v3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    invoke-virtual {v1, p1, v3, v0}, Lcom/android/server/wifi/ActiveModeWarden;->canRequestMoreClientModeManagersInRole(Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientRole;Z)Z

    move-result p1

    if-eqz p1, :cond_45

    return v2

    .line 647
    :cond_45
    :goto_45
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    sget-object p1, Lcom/android/server/wifi/ActiveModeWarden;->INTERNAL_REQUESTOR_WS:Landroid/os/WorkSource;

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    invoke-virtual {p0, p1, v1, v0}, Lcom/android/server/wifi/ActiveModeWarden;->canRequestMoreClientModeManagersInRole(Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientRole;Z)Z

    move-result p0

    if-eqz p0, :cond_52

    return v2

    :cond_52
    return v0
.end method

.method private shouldUseBssidAny(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 3

    .line 3498
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConnectivityHelper;->isFirmwareRoamingSupported()Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 3499
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->isNetworkSelectionSetTargetBssid()Z

    move-result p0

    if-nez p0, :cond_1e

    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    if-eqz p0, :cond_1c

    const-string p1, "any"

    .line 3501
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1e

    :cond_1c
    const/4 p0, 0x1

    return p0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method private start()V
    .registers 5

    .line 3669
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRunning:Z

    if-eqz v0, :cond_5

    goto :goto_53

    .line 3670
    :cond_5
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->retrieveWifiScanner()V

    .line 3671
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConnectivityHelper;->getFirmwareRoamingInfo()Z

    .line 3672
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/wifi/ClientMode;->getWifiLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiChannelUtilization;->init(Lcom/android/server/wifi/WifiLinkLayerStats;)V

    .line 3673
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->clearConnectionAttemptTimeStamps()V

    const/4 v0, 0x1

    .line 3674
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRunning:Z

    const/4 v1, 0x0

    .line 3675
    iput-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidates:Ljava/util/List;

    const-wide/16 v1, 0x0

    .line 3676
    iput-wide v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidatesTimestampMs:J

    .line 3677
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f02002a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-eqz v1, :cond_53

    const/4 v1, 0x0

    .line 3678
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->setInitialScanState(I)V

    .line 3679
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScreenOn:Z

    if-eqz v2, :cond_53

    .line 3682
    sget-object v2, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    sget-object v3, Lcom/android/server/wifi/WifiConnectivityManager;->DEFAULT_SCANNING_TYPE:[I

    aget v3, v3, v1

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/WifiConnectivityManager;->startSingleScan(ZLandroid/os/WorkSource;I)V

    .line 3686
    iget v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInitialScanState:I

    if-nez v1, :cond_53

    .line 3687
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->setInitialScanState(I)V

    .line 3688
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementInitialPartialScanCount()V

    :cond_53
    :goto_53
    return-void
.end method

.method private startConnectivityScan(Z)V
    .registers 5

    .line 3043
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->hasNoPotentialNetworkAvailable()Z

    move-result v0

    .line 3044
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startConnectivityScan: screenOn="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScreenOn:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " wifiState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    .line 3045
    invoke-static {v2}, Lcom/android/server/wifi/WifiConnectivityManager;->stateToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " scanImmediately="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " wifiEnabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mAutoJoinEnabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mAutoJoinEnabledExternal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabledExternal:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mAutoJoinEnabledExternalSetByDeviceAdmin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabledExternalSetByDeviceAdmin:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mPnoScanEnabledByFramework="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanEnabledByFramework:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mEnablePnoScanAfterWifiToggle="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mEnablePnoScanAfterWifiToggle:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mSpecificNetworkRequestInProgress="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mSpecificNetworkRequestInProgress:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mTrustedConnectionAllowed="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mTrustedConnectionAllowed:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " isSufficiencyCheckEnabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 3056
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiNetworkSelector;->isSufficiencyCheckEnabled()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " isAssociatedNetworkSelectionEnabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 3058
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiNetworkSelector;->isAssociatedNetworkSelectionEnabled()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " noPotentialNetworkAvailable="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3044
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3061
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiEnabled:Z

    if-eqz v1, :cond_d1

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabled:Z

    if-eqz v1, :cond_d1

    if-eqz v0, :cond_ac

    goto :goto_d1

    .line 3066
    :cond_ac
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->stopConnectivityScan()V

    .line 3070
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v0, v1, :cond_b7

    if-ne v0, v2, :cond_d1

    .line 3071
    :cond_b7
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->getSingleScanningSchedule()[I

    move-result-object v0

    if-nez v0, :cond_be

    goto :goto_d1

    .line 3075
    :cond_be
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScreenOn:Z

    if-eqz v0, :cond_c6

    .line 3076
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->startPeriodicScan(Z)V

    return-void

    .line 3078
    :cond_c6
    iget p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    if-ne p1, v2, :cond_d1

    iget-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanStarted:Z

    if-nez p1, :cond_d1

    .line 3079
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->startDisconnectedPnoScan()V

    :cond_d1
    :goto_d1
    return-void
.end method

.method private startDelayedCarrierPartialScan()V
    .registers 3

    .line 350
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierPartialScanScheduled:Z

    const-string v1, "WifiConnectivityManager"

    if-nez v0, :cond_c

    .line 351
    const-string p0, "Ignoring delayed carrier partial scan"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_c
    const/4 v0, 0x0

    .line 354
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierPartialScanScheduled:Z

    .line 356
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierCandidateFrequencies:Ljava/util/Set;

    if-eqz v0, :cond_25

    .line 357
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_25

    .line 361
    :cond_1a
    const-string v0, "Starting delayed carrier partial scan"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierCandidateFrequencies:Ljava/util/Set;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->startPartialScan(Ljava/util/Set;)V

    return-void

    .line 358
    :cond_25
    :goto_25
    const-string p0, "No frequencies found for the delayed carrier partial scan"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private startDisconnectedPnoScan()V
    .registers 5

    .line 2743
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanEnabledByFramework:Z

    if-nez v0, :cond_a

    .line 2744
    const-string v0, "Skipping PNO scan because it\'s disabled by the framework."

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return-void

    .line 2749
    :cond_a
    new-instance v0, Landroid/net/wifi/WifiScanner$PnoSettings;

    invoke-direct {v0}, Landroid/net/wifi/WifiScanner$PnoSettings;-><init>()V

    .line 2750
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->retrievePnoNetworkList()Ljava/util/List;

    move-result-object v1

    .line 2751
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_1f

    .line 2755
    const-string v0, "No saved network for starting disconnected PNO."

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return-void

    .line 2759
    :cond_1f
    new-array v2, v2, [Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;

    iput-object v2, v0, Landroid/net/wifi/WifiScanner$PnoSettings;->networkList:[Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;

    .line 2760
    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;

    iput-object v1, v0, Landroid/net/wifi/WifiScanner$PnoSettings;->networkList:[Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;

    .line 2761
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    const/16 v2, 0x1743

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ScoringParams;->getEntryRssi(I)I

    move-result v1

    iput v1, v0, Landroid/net/wifi/WifiScanner$PnoSettings;->min6GHzRssi:I

    .line 2762
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    const/16 v2, 0x1428

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ScoringParams;->getEntryRssi(I)I

    move-result v1

    iput v1, v0, Landroid/net/wifi/WifiScanner$PnoSettings;->min5GHzRssi:I

    .line 2763
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    const/16 v2, 0x96c

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ScoringParams;->getEntryRssi(I)I

    move-result v1

    iput v1, v0, Landroid/net/wifi/WifiScanner$PnoSettings;->min24GHzRssi:I

    .line 2765
    iget v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScanIterations:I

    if-lez v1, :cond_4e

    goto :goto_5b

    .line 2766
    :cond_4e
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050075

    .line 2767
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    :goto_5b
    iput v1, v0, Landroid/net/wifi/WifiScanner$PnoSettings;->scanIterations:I

    .line 2768
    iget v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScanMultiplier:I

    if-lez v1, :cond_62

    goto :goto_6f

    .line 2769
    :cond_62
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050074

    .line 2770
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    :goto_6f
    iput v1, v0, Landroid/net/wifi/WifiScanner$PnoSettings;->scanIntervalMultiplier:I

    .line 2773
    new-instance v1, Landroid/net/wifi/WifiScanner$ScanSettings;

    invoke-direct {v1}, Landroid/net/wifi/WifiScanner$ScanSettings;-><init>()V

    .line 2774
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->getScanBand()I

    move-result v2

    iput v2, v1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    const/4 v2, 0x4

    .line 2775
    iput v2, v1, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    const/4 v2, 0x0

    .line 2776
    iput v2, v1, Landroid/net/wifi/WifiScanner$ScanSettings;->numBssidsPerScan:I

    .line 2777
    iget v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDeviceMobilityState:I

    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiConnectivityManager;->deviceMobilityStateToPnoScanIntervalMs(I)I

    move-result v3

    iput v3, v1, Landroid/net/wifi/WifiScanner$ScanSettings;->periodInMs:I

    .line 2779
    iput-boolean v2, v0, Landroid/net/wifi/WifiScanner$PnoSettings;->isConnected:Z

    .line 2780
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInternalPnoScanListener:Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

    invoke-virtual {v2, v1, v0, v3}, Lcom/android/server/wifi/scanner/WifiScannerInternal;->startPnoScan(Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;)V

    const/4 v0, 0x1

    .line 2781
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanStarted:Z

    .line 2782
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanPasspointSsids:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    xor-int/2addr p0, v0

    const/16 v0, 0x2cf

    invoke-static {v0, p0}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IZ)V

    return-void
.end method

.method private startForcedSingleScan(ZLandroid/os/WorkSource;I)V
    .registers 7

    .line 2527
    iget-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanListener:Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->resetLowRssiNetworkRetryDelay()V

    .line 2529
    new-instance p2, Landroid/net/wifi/WifiScanner$ScanSettings;

    invoke-direct {p2}, Landroid/net/wifi/WifiScanner$ScanSettings;-><init>()V

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-nez p1, :cond_1e

    .line 2531
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->setScanChannels(Landroid/net/wifi/WifiScanner$ScanSettings;)Z

    move-result v2

    if-nez v2, :cond_19

    .line 2534
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->setInitialScanState(I)V

    move p1, v1

    goto :goto_1e

    .line 2536
    :cond_19
    iget-object v2, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    array-length v2, v2

    iput v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInitialPartialScanChannelCount:I

    .line 2539
    :cond_1e
    :goto_1e
    iput p3, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->type:I

    .line 2540
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->getScanBand(Z)I

    move-result p3

    iput p3, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    .line 2544
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p3

    const/4 v2, 0x0

    if-eqz p3, :cond_47

    if-eqz p1, :cond_30

    move v0, v1

    .line 2545
    :cond_30
    invoke-virtual {p2, v0}, Landroid/net/wifi/WifiScanner$ScanSettings;->setRnrSetting(I)V

    if-eqz p1, :cond_43

    .line 2548
    iget-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p3}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f020027

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p3

    goto :goto_44

    :cond_43
    move p3, v2

    .line 2547
    :goto_44
    invoke-virtual {p2, p3}, Landroid/net/wifi/WifiScanner$ScanSettings;->set6GhzPscOnlyEnabled(Z)V

    :cond_47
    const/4 p3, 0x3

    .line 2551
    iput p3, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    .line 2553
    iput v2, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->numBssidsPerScan:I

    .line 2554
    iget-object p3, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->hiddenNetworks:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->clear()V

    .line 2556
    iget-object p3, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->hiddenNetworks:Ljava/util/List;

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->retrieveHiddenNetworkList(Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2558
    iget-object p3, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->hiddenNetworks:Ljava/util/List;

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 2559
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->retrieveHiddenNetworkList(Z)Ljava/util/List;

    move-result-object v0

    .line 2558
    invoke-interface {p3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2561
    new-instance p3, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;

    invoke-direct {p3, p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Z)V

    .line 2563
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

    new-instance v0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    invoke-direct {v0, p3, v1}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;-><init>(Landroid/net/wifi/WifiScanner$ScanListener;Lcom/android/server/wifi/WifiThreadRunner;)V

    invoke-virtual {p1, p2, v0}, Lcom/android/server/wifi/scanner/WifiScannerInternal;->startScan(Landroid/net/wifi/WifiScanner$ScanSettings;Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;)V

    .line 2565
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementConnectivityOneshotScanCount()V

    return-void
.end method

.method private startPartialScan(Ljava/util/Set;)V
    .registers 9

    .line 366
    new-instance v0, Landroid/net/wifi/WifiScanner$ScanSettings;

    invoke-direct {v0}, Landroid/net/wifi/WifiScanner$ScanSettings;-><init>()V

    const/4 v1, 0x2

    .line 367
    iput v1, v0, Landroid/net/wifi/WifiScanner$ScanSettings;->type:I

    const/4 v1, 0x0

    .line 368
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->getScanBand(Z)I

    move-result v2

    iput v2, v0, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    const/4 v2, 0x3

    .line 369
    iput v2, v0, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    .line 371
    iput v1, v0, Landroid/net/wifi/WifiScanner$ScanSettings;->numBssidsPerScan:I

    .line 373
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v2

    new-array v2, v2, [Landroid/net/wifi/WifiScanner$ChannelSpec;

    iput-object v2, v0, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    .line 374
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v2, v1

    :goto_21
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 375
    iget-object v4, v0, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    add-int/lit8 v5, v2, 0x1

    new-instance v6, Landroid/net/wifi/WifiScanner$ChannelSpec;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {v6, v3}, Landroid/net/wifi/WifiScanner$ChannelSpec;-><init>(I)V

    aput-object v6, v4, v2

    move v2, v5

    goto :goto_21

    .line 377
    :cond_3e
    new-instance p1, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;

    invoke-direct {p1, p0, v1}, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Z)V

    .line 378
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

    new-instance v2, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    invoke-direct {v2, p1, v3}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;-><init>(Landroid/net/wifi/WifiScanner$ScanListener;Lcom/android/server/wifi/WifiThreadRunner;)V

    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/scanner/WifiScannerInternal;->startScan(Landroid/net/wifi/WifiScanner$ScanSettings;Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;)V

    .line 381
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementConnectivityOneshotScanCount()V

    return-void
.end method

.method private startPeriodicScan(Z)V
    .registers 4

    .line 2577
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanListener:Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->resetLowRssiNetworkRetryDelay()V

    .line 2580
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_13

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 2581
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNetworkSelector;->isAssociatedNetworkSelectionEnabled()Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    :cond_13
    if-eqz p1, :cond_18

    .line 2588
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->resetLastPeriodicSingleScanTimeStamp()V

    :cond_18
    const/4 p1, 0x0

    .line 2590
    iput p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleIndex:I

    .line 2591
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->startPeriodicSingleScan()V

    return-void
.end method

.method private startPeriodicSingleScan()V
    .registers 9

    .line 2334
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->getSingleScanningSchedule()[I

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 2338
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 2340
    iget-wide v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLastPeriodicSingleScanTimeStamp:J

    const-wide/high16 v4, -0x8000000000000000L

    cmp-long v4, v2, v4

    const/4 v5, 0x0

    if-eqz v4, :cond_41

    sub-long v2, v0, v2

    .line 2342
    invoke-direct {p0, v5}, Lcom/android/server/wifi/WifiConnectivityManager;->getScheduledSingleScanIntervalMs(I)I

    move-result v4

    int-to-long v6, v4

    cmp-long v4, v2, v6

    if-gez v4, :cond_41

    .line 2343
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Last periodic single scan started "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "ms ago, defer this new scan request."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 2346
    invoke-direct {p0, v5}, Lcom/android/server/wifi/WifiConnectivityManager;->getScheduledSingleScanIntervalMs(I)I

    move-result v0

    long-to-int v1, v2

    sub-int/2addr v0, v1

    .line 2345
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->schedulePeriodicScanTimer(I)V

    return-void

    .line 2354
    :cond_41
    iget-wide v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLastNetworkSelectionTimeStamp:J

    sub-long v2, v0, v2

    iget-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2356
    invoke-virtual {v4}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f050022

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    int-to-long v6, v4

    cmp-long v2, v2, v6

    const/4 v3, 0x1

    if-gtz v2, :cond_5c

    move v2, v3

    goto :goto_5d

    :cond_5c
    move v2, v5

    .line 2359
    :goto_5d
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->getPrimaryWifiInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v4

    .line 2360
    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 2361
    invoke-virtual {v6, v4}, Lcom/android/server/wifi/WifiNetworkSelector;->hasSufficientLinkQuality(Landroid/net/wifi/WifiInfo;)Z

    move-result v6

    if-eqz v6, :cond_75

    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 2362
    invoke-virtual {v6, v4}, Lcom/android/server/wifi/WifiNetworkSelector;->hasInternetOrExpectNoInternet(Landroid/net/wifi/WifiInfo;)Z

    move-result v6

    if-eqz v6, :cond_75

    if-eqz v2, :cond_75

    move v2, v3

    goto :goto_76

    :cond_75
    move v2, v5

    .line 2371
    :goto_76
    iget v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    if-ne v6, v3, :cond_aa

    .line 2373
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->isMultiInternetConnectionRequested()Z

    move-result v6

    if-nez v6, :cond_aa

    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 2374
    invoke-virtual {v6, v4}, Lcom/android/server/wifi/WifiNetworkSelector;->isNetworkSufficient(Landroid/net/wifi/WifiInfo;)Z

    move-result v6

    if-nez v6, :cond_92

    if-nez v2, :cond_92

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 2376
    invoke-virtual {v2, v4}, Lcom/android/server/wifi/WifiNetworkSelector;->hasActiveStream(Landroid/net/wifi/WifiInfo;)Z

    move-result v2

    if-eqz v2, :cond_aa

    .line 2380
    :cond_92
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiConnectivityHelper;->isFirmwareRoamingSupported()Z

    move-result v2

    if-eqz v2, :cond_a2

    .line 2381
    const-string v2, "No partial scan because firmware roaming is supported."

    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    move v4, v3

    move v2, v5

    goto :goto_ac

    .line 2384
    :cond_a2
    const-string v2, "No full band scan because current network is sufficient"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    move v2, v3

    move v4, v5

    goto :goto_ac

    :cond_aa
    move v2, v3

    move v4, v2

    :goto_ac
    if-eqz v2, :cond_112

    .line 2390
    iput-wide v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLastPeriodicSingleScanTimeStamp:J

    .line 2392
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e2

    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInitialScanState:I

    if-nez v0, :cond_e2

    .line 2394
    sget-object v0, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    iget v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleIndex:I

    .line 2395
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->getScheduledSingleScanType(I)I

    move-result v1

    .line 2394
    invoke-direct {p0, v5, v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->startSingleScan(ZLandroid/os/WorkSource;I)V

    .line 2397
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleIndex:I

    .line 2398
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->getScheduledSingleScanType(I)I

    move-result v1

    iget v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleIndex:I

    .line 2399
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->getScheduledSingleScanIntervalMs(I)I

    move-result v2

    .line 2397
    invoke-virtual {v0, v5, v5, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->reportWifiPeriodicScan(ZZII)V

    .line 2402
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInitialScanState:I

    if-nez v0, :cond_103

    .line 2403
    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiConnectivityManager;->setInitialScanState(I)V

    .line 2404
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementInitialPartialScanCount()V

    goto :goto_103

    .line 2407
    :cond_e2
    sget-object v0, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    iget v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleIndex:I

    .line 2408
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->getScheduledSingleScanType(I)I

    move-result v1

    .line 2407
    invoke-direct {p0, v4, v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->startSingleScan(ZLandroid/os/WorkSource;I)V

    .line 2409
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    if-ne v1, v3, :cond_f4

    move v5, v3

    :cond_f4
    iget v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleIndex:I

    .line 2411
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->getScheduledSingleScanType(I)I

    move-result v1

    iget v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleIndex:I

    .line 2412
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->getScheduledSingleScanIntervalMs(I)I

    move-result v2

    .line 2409
    invoke-virtual {v0, v5, v4, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->reportWifiPeriodicScan(ZZII)V

    .line 2414
    :cond_103
    :goto_103
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleIndex:I

    .line 2415
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->getScheduledSingleScanIntervalMs(I)I

    move-result v0

    .line 2414
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->schedulePeriodicScanTimer(I)V

    .line 2418
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleIndex:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleIndex:I

    return-void

    .line 2421
    :cond_112
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleIndex:I

    .line 2422
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->getScheduledSingleScanIntervalMs(I)I

    move-result v0

    .line 2421
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->schedulePeriodicScanTimer(I)V

    return-void
.end method

.method private startSingleScan(ZLandroid/os/WorkSource;I)V
    .registers 5

    .line 2569
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiEnabled:Z

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabled:Z

    if-nez v0, :cond_9

    goto :goto_c

    .line 2572
    :cond_9
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->startForcedSingleScan(ZLandroid/os/WorkSource;I)V

    :cond_c
    :goto_c
    return-void
.end method

.method private static stateToString(I)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_12

    const/4 v0, 0x2

    if-eq p0, v0, :cond_f

    const/4 v0, 0x3

    if-eq p0, v0, :cond_c

    .line 3140
    const-string p0, "unknown"

    return-object p0

    .line 3138
    :cond_c
    const-string p0, "transitioning"

    return-object p0

    .line 3136
    :cond_f
    const-string p0, "disconnected"

    return-object p0

    .line 3134
    :cond_12
    const-string p0, "connected"

    return-object p0
.end method

.method private stop()V
    .registers 4

    .line 3698
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRunning:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 3699
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRunning:Z

    .line 3700
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->stopConnectivityScan()V

    .line 3701
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->cancelWatchdogScan()V

    .line 3702
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->resetLastPeriodicSingleScanTimeStamp()V

    .line 3703
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOpenNetworkNotifier:Lcom/android/server/wifi/OpenNetworkNotifier;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/AvailableNetworkNotifier;->clearPendingNotification(Z)V

    .line 3704
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWaitForFullBandScanResults:Z

    const/4 v1, 0x0

    .line 3705
    iput-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidates:Ljava/util/List;

    const-wide/16 v1, 0x0

    .line 3706
    iput-wide v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidatesTimestampMs:J

    .line 3707
    iput v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScanRestartCount:I

    return-void
.end method

.method private stopConnectivityScan()V
    .registers 1

    .line 3088
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->cancelPeriodicScanTimer()V

    .line 3089
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->cancelDelayedPartialScans()V

    .line 3090
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->stopPnoScan()V

    return-void
.end method

.method private stopPnoScan()V
    .registers 3

    .line 2939
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanStarted:Z

    if-nez v0, :cond_5

    return-void

    .line 2941
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInternalPnoScanListener:Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/scanner/WifiScannerInternal;->stopPnoScan(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;)V

    const/4 v0, 0x0

    .line 2942
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanStarted:Z

    .line 2943
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->logPnoScanStop()V

    return-void
.end method

.method private triggerConnectToNetworkUsingCmm(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 4

    .line 2095
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->shouldConnect()Z

    move-result p0

    if-nez p0, :cond_7

    return-void

    .line 2098
    :cond_7
    iget p0, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/16 p2, 0x3f2

    invoke-interface {p1, p0, p2, p3}, Lcom/android/server/wifi/ClientMode;->startConnectToNetwork(IILjava/lang/String;)V

    return-void
.end method

.method private triggerConnectToNetworkUsingMbbIfAvailable(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 6

    .line 2112
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    new-instance v1, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    sget-object v2, Lcom/android/server/wifi/ActiveModeWarden;->INTERNAL_REQUESTOR_WS:Landroid/os/WorkSource;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 2135
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityHelper;->isFirmwareRoamingSupported()Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p2, 0x0

    .line 2112
    :cond_14
    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->requestSecondaryTransientClientModeManager(Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private triggerRoamToNetworkUsingCmm(Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 4

    .line 2083
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->shouldConnect()Z

    move-result p0

    if-nez p0, :cond_7

    return-void

    .line 2086
    :cond_7
    iget p0, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-interface {p1, p0, p3}, Lcom/android/server/wifi/ClientMode;->startRoamToNetwork(ILjava/lang/String;)V

    return-void
.end method

.method private triggerScanOnNetworkChanges()V
    .registers 8

    .line 2302
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScreenOn:Z

    if-eqz v0, :cond_14

    .line 2304
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->updateSingleScanningSchedule()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 2305
    const-string v0, "Saved networks / suggestions updated impacting single scan schedule"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 2306
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->startConnectivityScan(Z)V

    :cond_13
    return-void

    .line 2311
    :cond_14
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedPnoScanPending:Z

    if-eqz v0, :cond_1e

    .line 2312
    const-string v0, "PNO scan throttled for frequent Saved networks / suggestions update."

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return-void

    .line 2317
    :cond_1e
    const-string v0, "Saved networks / suggestions update will restart pno scan in 3000ms"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 2319
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedPnoScanPending:Z

    .line 2320
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    const-string v5, "Trigger delayed PNO scan"

    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedPnoScanToken:Ljava/lang/Object;

    const-wide/16 v3, 0xbb8

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/WifiThreadRunner;->postDelayed(Ljava/lang/Runnable;JLjava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method private updateDelayedCarrierCandidateCache(Ljava/util/List;)V
    .registers 10

    .line 1061
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1062
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1063
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    .line 1064
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_42

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/WifiCandidates$Candidate;

    .line 1065
    invoke-interface {v4}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object v5

    .line 1067
    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierCandidateTimestamps:Ljava/util/Map;

    .line 1068
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 1067
    invoke-interface {v6, v5, v7}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 1069
    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1070
    invoke-interface {v4}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_14

    .line 1072
    :cond_42
    iput-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierCandidateTimestamps:Ljava/util/Map;

    .line 1073
    iput-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDelayedCarrierCandidateFrequencies:Ljava/util/Set;

    return-void
.end method

.method private updateRunningState()V
    .registers 2

    .line 3717
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiEnabled:Z

    if-eqz v0, :cond_11

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabled:Z

    if-eqz v0, :cond_11

    .line 3718
    const-string v0, "Starting up WifiConnectivityManager"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3719
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->start()V

    return-void

    .line 3721
    :cond_11
    const-string v0, "Stopping WifiConnectivityManager"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3722
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->stop()V

    return-void
.end method

.method private updateSingleScanningSchedule()Z
    .registers 7

    .line 2482
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiEnabled:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_36

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabled:Z

    if-nez v0, :cond_a

    goto :goto_36

    .line 2485
    :cond_a
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_10

    return v1

    .line 2490
    :cond_10
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->useSingleSavedNetworkSchedule()Z

    move-result v0

    .line 2492
    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mCurrentSingleScanScheduleSec:[I

    iget-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleScanScheduleSec:[I

    if-ne v3, v4, :cond_27

    if-eqz v0, :cond_27

    .line 2494
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleSavedNetworkSingleScanScheduleSec:[I

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->setSingleScanningSchedule([I)V

    .line 2495
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleSavedNetworkSingleScanType:[I

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->setSingleScanningType([I)V

    return v2

    .line 2498
    :cond_27
    iget-object v5, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleSavedNetworkSingleScanScheduleSec:[I

    if-ne v3, v5, :cond_36

    if-nez v0, :cond_36

    .line 2500
    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiConnectivityManager;->setSingleScanningSchedule([I)V

    .line 2501
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleScanType:[I

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->setSingleScanningType([I)V

    return v2

    :cond_36
    :goto_36
    return v1
.end method

.method private updateUserDisabledList(Ljava/util/List;)V
    .registers 6

    .line 1091
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1092
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1093
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/ScanDetail;

    .line 1094
    invoke-virtual {v2}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v3

    iget-object v3, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {v3}, Landroid/net/wifi/util/ScanResultUtil;->createQuotedSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1095
    invoke-virtual {v2}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/ScanResult;->isPasspointNetwork()Z

    move-result v3

    if-nez v3, :cond_32

    goto :goto_e

    .line 1098
    :cond_32
    invoke-virtual {v2}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 1100
    :cond_3a
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4d

    .line 1101
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    .line 1102
    invoke-virtual {p1, v1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getAllMatchingPasspointProfilesForScanResults(Ljava/util/List;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    .line 1101
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1104
    :cond_4d
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->updateUserDisabledList(Ljava/util/List;)V

    return-void
.end method

.method private useSingleSavedNetworkSchedule()Z
    .registers 9

    .line 3152
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_11

    .line 3154
    const-string v0, "Current network is missing, may caused by remove network and disconnecting"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return v1

    .line 3157
    :cond_11
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    const/16 v3, 0x3f2

    .line 3158
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiConfigManager;->getSavedNetworks(I)Ljava/util/List;

    move-result-object v2

    .line 3160
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_21

    return v1

    .line 3164
    :cond_21
    iget-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    .line 3165
    invoke-virtual {v4, v3, v5}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getProviderConfigs(IZ)Ljava/util/List;

    move-result-object v3

    .line 3167
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    add-int/2addr v4, v6

    if-le v4, v5, :cond_33

    return v1

    .line 3171
    :cond_33
    iget-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiNetworkSuggestionsManager:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    .line 3172
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getAllApprovedNetworkSuggestions()Ljava/util/Set;

    move-result-object v4

    .line 3174
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    add-int/2addr v6, v7

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v7

    add-int/2addr v6, v7

    if-eq v6, v5, :cond_4a

    return v1

    .line 3179
    :cond_4a
    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 3182
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-ne v6, v5, :cond_5e

    .line 3183
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiConfiguration;

    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne p0, v0, :cond_5d

    return v5

    :cond_5d
    return v1

    .line 3187
    :cond_5e
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    if-ne v2, v5, :cond_7c

    .line 3188
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v2}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v2

    .line 3189
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-eqz p0, :cond_7b

    .line 3190
    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne p0, v0, :cond_7b

    return v5

    :cond_7b
    return v1

    .line 3194
    :cond_7c
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiNetworkSuggestion;

    .line 3195
    invoke-virtual {v2}, Landroid/net/wifi/WifiNetworkSuggestion;->getWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    .line 3196
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-eqz p0, :cond_9b

    .line 3197
    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne p0, v0, :cond_9b

    return v5

    :cond_9b
    return v1
.end method

.method private watchdogHandler()V
    .registers 4

    .line 2293
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_13

    .line 2294
    const-string v0, "start a single scan from watchdogHandler"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 2296
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->scheduleWatchdogTimer()V

    const/4 v0, 0x1

    .line 2297
    sget-object v2, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    invoke-direct {p0, v0, v2, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->startSingleScan(ZLandroid/os/WorkSource;I)V

    :cond_13
    return-void
.end method


# virtual methods
.method public addRestrictionConnectionAllowedUid(I)V
    .registers 4

    .line 3560
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "addRestrictionConnectionAllowedUid: allowedUid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3562
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRestrictedConnectionAllowedUids:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    .line 3563
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRestrictedConnectionAllowedUids:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    if-nez v0, :cond_25

    .line 3565
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->checkAllStatesAndEnableAutoJoin()V

    :cond_25
    return-void
.end method

.method public clearCachedCandidates()V
    .registers 3

    const/4 v0, 0x0

    .line 3508
    iput-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidates:Ljava/util/List;

    const-wide/16 v0, 0x0

    .line 3509
    iput-wide v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLatestCandidatesTimestampMs:J

    return-void
.end method

.method public clearExternalPnoScanRequest(I)V
    .registers 3

    .line 2862
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mExternalPnoScanRequestManager:Lcom/android/server/wifi/ExternalPnoScanRequestManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->removeRequest(I)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 2863
    const-string p1, "WifiConnectivityManager"

    const-string v0, "Restarting PNO Scan after removing external requested SSIDs"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2864
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->stopPnoScan()V

    .line 2865
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->startDisconnectedPnoScan()V

    :cond_15
    return-void
.end method

.method public disableNetworkSwitchDialog(I)V
    .registers 6

    .line 1794
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->dismissNetworkSwitchDialog()V

    .line 1795
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mTimeToReenableNetworkSwitchDialogsMs:J

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 3843
    const-string v0, "Dump of WifiConnectivityManager"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3844
    const-string v0, "WifiConnectivityManager - Log Begin ----"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3845
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIsLocationModeEnabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mIsLocationModeEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3846
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mPnoScanEnabledByFramework: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanEnabledByFramework:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3847
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mEnablePnoScanAfterWifiToggle: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mEnablePnoScanAfterWifiToggle:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3848
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mMultiInternetConnectionState "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetConnectionState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3849
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/util/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 3850
    const-string v0, "WifiConnectivityManager - Log End ----"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3851
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOpenNetworkNotifier:Lcom/android/server/wifi/OpenNetworkNotifier;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/AvailableNetworkNotifier;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 3852
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 3853
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mExternalPnoScanRequestManager:Lcom/android/server/wifi/ExternalPnoScanRequestManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 3854
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiConnectivityHelper;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 300
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public fetchChannelSetForNetworkForPartialScan(I)Ljava/util/Set;
    .registers 11

    .line 2242
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 2246
    :cond_a
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05008b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v5

    .line 2248
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 2249
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->getPrimaryWifiInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 2251
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v1

    if-lez v1, :cond_31

    .line 2252
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2255
    :cond_31
    iget-object v4, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    const/4 v6, 0x0

    const-wide/32 v7, 0x36ee80

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/android/server/wifi/WifiConnectivityManager;->addChannelFromWifiScoreCardWithLimitPerNetwork(Ljava/util/Set;Ljava/lang/String;IIJ)Z

    return-object v3
.end method

.method public fetchChannelSetForPartialScan(IIJ)Ljava/util/Set;
    .registers 14

    .line 2268
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->getAllScanOptimizationNetworks()Ljava/util/List;

    move-result-object v0

    .line 2269
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 2274
    :cond_c
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConfigManager;->getScanListComparator()Ljava/util/Comparator;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 2276
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 2278
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 2279
    iget-object v4, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    move-object v2, p0

    move v5, p1

    move v6, p2

    move-wide v7, p3

    invoke-direct/range {v2 .. v8}, Lcom/android/server/wifi/WifiConnectivityManager;->addChannelFromWifiScoreCardWithLimitPerNetwork(Ljava/util/Set;Ljava/lang/String;IIJ)Z

    move-result p0

    if-nez p0, :cond_37

    goto :goto_3c

    :cond_37
    move-object p0, v2

    move p1, v5

    move p2, v6

    move-wide p3, v7

    goto :goto_1e

    :cond_3c
    :goto_3c
    return-object v3
.end method

.method public filterMultiInternetFrequency(IILjava/lang/String;)Z
    .registers 5

    .line 427
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isSupportMultiInternetDual5G()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 428
    invoke-static {p1, p2}, Landroid/net/wifi/ScanResult;->isValidCombinedBandForDual5GHz(II)Z

    move-result p0

    return p0

    .line 430
    :cond_d
    invoke-static {p1}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result p1

    invoke-static {p2}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result p2

    .line 429
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager;->isSimultaneousBandSupported(IILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public forceConnectivityScan(Landroid/os/WorkSource;)V
    .registers 4

    .line 3642
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiEnabled:Z

    if-eqz v0, :cond_24

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRunning:Z

    if-nez v0, :cond_9

    goto :goto_24

    .line 3643
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "forceConnectivityScan in request of "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3645
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->clearConnectionAttemptTimeStamps()V

    const/4 v0, 0x1

    .line 3646
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWaitForFullBandScanResults:Z

    const/4 v1, 0x2

    .line 3647
    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->startForcedSingleScan(ZLandroid/os/WorkSource;I)V

    :cond_24
    :goto_24
    return-void
.end method

.method public getAutoJoinEnabledExternal()Z
    .registers 1

    .line 3791
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabledExternal:Z

    return p0
.end method

.method public getAutojoinDisallowedSecurityTypes()I
    .registers 1

    .line 3807
    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutojoinDisallowedSecurityTypes:I

    return p0
.end method

.method public getInitialScanState()I
    .registers 1

    .line 2515
    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mInitialScanState:I

    return p0
.end method

.method getLastPeriodicSingleScanTimeStamp()J
    .registers 3

    .line 3836
    iget-wide v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mLastPeriodicSingleScanTimeStamp:J

    return-wide v0
.end method

.method getLowRssiNetworkRetryDelay()I
    .registers 1

    .line 3831
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanListener:Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->getLowRssiNetworkRetryDelay()I

    move-result p0

    return p0
.end method

.method public getWifiState()I
    .registers 1

    .line 3551
    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    return p0
.end method

.method public handleConnectionAttemptEnded(Lcom/android/server/wifi/ClientModeManager;IILjava/lang/String;Landroid/net/wifi/WifiConfiguration;)V
    .registers 9

    .line 3407
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 3408
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getInternetConnectivityClientModeManagers()Ljava/util/List;

    move-result-object v0

    .line 3409
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    .line 3410
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Ignoring call from non primary Mode Manager "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/Throwable;

    invoke-direct {p1}, Ljava/lang/Throwable;-><init>()V

    const-string p2, "WifiConnectivityManager"

    invoke-static {p2, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :cond_25
    const/4 v0, 0x1

    if-ne p2, v0, :cond_3a

    .line 3415
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->getPrimaryWifiInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/wifi/WifiInfo;->removeDoubleQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3416
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOpenNetworkNotifier:Lcom/android/server/wifi/OpenNetworkNotifier;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->handleWifiConnected(Ljava/lang/String;)V

    return-void

    .line 3418
    :cond_3a
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOpenNetworkNotifier:Lcom/android/server/wifi/OpenNetworkNotifier;

    invoke-virtual {v1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->handleConnectionFailure()V

    .line 3421
    invoke-interface {p1}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v1

    sget-object v2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v1, v2, :cond_5e

    const/16 v1, 0xd

    if-eq p2, v1, :cond_5e

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 3423
    invoke-virtual {v1, p5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isAdminRestrictedNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v1

    if-nez v1, :cond_5e

    const/4 v1, 0x3

    if-ne p2, v1, :cond_5a

    const/4 p2, 0x4

    if-ne p3, p2, :cond_5a

    goto :goto_5b

    :cond_5a
    const/4 v0, 0x0

    .line 3424
    :goto_5b
    invoke-direct {p0, p1, p4, p5, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->retryConnectionOnLatestCandidates(Lcom/android/server/wifi/ClientModeManager;Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;Z)V

    :cond_5e
    return-void
.end method

.method public handleConnectionStateChanged(Lcom/android/server/wifi/ConcreteClientModeManager;I)V
    .registers 6

    .line 3352
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-eq v0, v1, :cond_21

    .line 3353
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Ignoring call from non primary Mode Manager "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/Throwable;

    invoke-direct {p1}, Ljava/lang/Throwable;-><init>()V

    const-string p2, "WifiConnectivityManager"

    invoke-static {p2, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    .line 3357
    :cond_21
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "handleConnectionStateChanged: state="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/android/server/wifi/WifiConnectivityManager;->stateToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3358
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->loadScanSchedulesAndScanTypesIfNeeded()V

    .line 3360
    iput p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    const/4 v0, 0x2

    const/4 v2, 0x1

    if-ne p2, v0, :cond_65

    .line 3365
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p2

    if-nez p2, :cond_48

    .line 3366
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->scheduleWatchdogTimer()V

    .line 3369
    :cond_48
    iget-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDisconnectedSingleScanScheduleSec:[I

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->setSingleScanningSchedule([I)V

    .line 3370
    iget-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDisconnectedSingleScanType:[I

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->setSingleScanningType([I)V

    .line 3371
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->startConnectivityScan(Z)V

    .line 3372
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p1

    if-eq p1, v1, :cond_61

    .line 3373
    sget-object p2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-ne p1, p2, :cond_60

    goto :goto_61

    :cond_60
    return-void

    .line 3374
    :cond_61
    :goto_61
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->resetNetworkSwitchDialog()V

    return-void

    :cond_65
    const/4 p1, 0x0

    if-ne p2, v2, :cond_8a

    .line 3377
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->cancelWatchdogScan()V

    .line 3378
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->useSingleSavedNetworkSchedule()Z

    move-result p2

    if-eqz p2, :cond_7c

    .line 3380
    iget-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleSavedNetworkSingleScanScheduleSec:[I

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->setSingleScanningSchedule([I)V

    .line 3381
    iget-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleSavedNetworkSingleScanType:[I

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->setSingleScanningType([I)V

    goto :goto_86

    .line 3384
    :cond_7c
    iget-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleScanScheduleSec:[I

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->setSingleScanningSchedule([I)V

    .line 3385
    iget-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConnectedSingleScanType:[I

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->setSingleScanningType([I)V

    .line 3387
    :goto_86
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->startConnectivityScan(Z)V

    return-void

    :cond_8a
    const/4 p2, 0x0

    .line 3390
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->setSingleScanningSchedule([I)V

    .line 3391
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->setSingleScanningType([I)V

    .line 3392
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->startConnectivityScan(Z)V

    return-void
.end method

.method public hasMultiInternetConnection()Z
    .registers 1

    .line 3816
    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetConnectionState:I

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public isMultiInternetConnectionRequested()Z
    .registers 2

    .line 3825
    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMultiInternetConnectionState:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    return v0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public prepareForForcedConnection(I)V
    .registers 4

    .line 3628
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_9

    return-void

    .line 3632
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "prepareForForcedConnection: SSID="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3634
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->clearConnectionAttemptTimeStamps()V

    .line 3635
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->clearBssidBlocklistForSsid(Ljava/lang/String;)V

    return-void
.end method

.method public removeRestrictionConnectionAllowedUid(I)V
    .registers 4

    .line 3574
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeRestrictionConnectionAllowedUid: allowedUid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3576
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRestrictedConnectionAllowedUids:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 3577
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mRestrictedConnectionAllowedUids:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    if-nez p1, :cond_25

    .line 3578
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->checkAllStatesAndEnableAutoJoin()V

    :cond_25
    return-void
.end method

.method public resetOnWifiDisable()V
    .registers 2

    .line 3730
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNetworkSelector;->resetOnDisable()V

    .line 3731
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->enableTemporaryDisabledNetworks()V

    .line 3732
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->stopRestrictingAutoJoinToSubscriptionId()V

    .line 3733
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->clearUserTemporarilyDisabledList()V

    .line 3734
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->removeAllEphemeralOrPasspointConfiguredNetworks()Z

    .line 3736
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->flushAnqpCacheOnWifiToggleOffEvent()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 3737
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPasspointManager:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->clearAnqpRequestsAndFlushCache()V

    .line 3739
    :cond_26
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mEnablePnoScanAfterWifiToggle:Z

    if-eqz v0, :cond_2d

    const/4 v0, 0x1

    .line 3740
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanEnabledByFramework:Z

    :cond_2d
    return-void
.end method

.method public retrievePnoNetworkList()Ljava/util/List;
    .registers 15

    .line 2874
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->getAllScanOptimizationNetworks()Ljava/util/List;

    move-result-object v1

    .line 2875
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mIsLocationModeEnabled:Z

    if-eqz v2, :cond_f

    .line 2876
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mExternalPnoScanRequestManager:Lcom/android/server/wifi/ExternalPnoScanRequestManager;

    invoke-virtual {v2}, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->getExternalPnoScanSsids()Ljava/util/Set;

    move-result-object v2

    goto :goto_11

    :cond_f
    sget-object v2, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 2877
    :goto_11
    iget-boolean v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mIsLocationModeEnabled:Z

    if-eqz v3, :cond_1d

    .line 2878
    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mExternalPnoScanRequestManager:Lcom/android/server/wifi/ExternalPnoScanRequestManager;

    invoke-virtual {v3}, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->getExternalPnoScanFrequencies()Ljava/util/Set;

    move-result-object v3

    :goto_1b
    move-object v7, v3

    goto :goto_20

    .line 2879
    :cond_1d
    sget-object v3, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    goto :goto_1b

    .line 2880
    :goto_20
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2f

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 2881
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object v0

    .line 2883
    :cond_2f
    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiConfigManager;->getScanListComparator()Ljava/util/Comparator;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 2884
    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v3}, Lcom/android/server/wifi/DeviceConfigFacade;->includePasspointSsidsInPnoScans()Z

    move-result v3

    if-eqz v3, :cond_44

    .line 2885
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->mergePasspointPnoScanCandidates(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    :cond_44
    move-object v8, v1

    .line 2887
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f020045

    .line 2888
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    .line 2890
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 2891
    new-instance v11, Ljava/util/HashSet;

    invoke-direct {v11}, Ljava/util/HashSet;-><init>()V

    .line 2892
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanPasspointSsids:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 2895
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_65
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_ae

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    .line 2896
    invoke-interface {v11, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_79

    goto :goto_65

    .line 2899
    :cond_79
    new-instance v13, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;

    invoke-direct {v13, v2}, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;-><init>(Ljava/lang/String;)V

    .line 2900
    invoke-interface {v10, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2901
    invoke-interface {v11, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    if-nez v9, :cond_87

    goto :goto_65

    .line 2905
    :cond_87
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const/4 v4, 0x0

    const-wide v5, 0x9a7ec800L

    const/4 v3, 0x0

    move-object v0, p0

    .line 2906
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiConnectivityManager;->addChannelFromWifiScoreCardWithLimitPerNetwork(Ljava/util/Set;Ljava/lang/String;IIJ)Z

    .line 2908
    invoke-interface {v1, v7}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 2909
    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v1

    iput-object v1, v13, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->frequencies:[I

    goto :goto_65

    .line 2911
    :cond_ae
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_b2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_132

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/net/wifi/WifiConfiguration;

    .line 2912
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    iget-object v2, v8, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 2913
    invoke-static {v2}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v2

    .line 2912
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SsidTranslator;->getAllPossibleOriginalSsids(Landroid/net/wifi/WifiSsid;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_cf
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b2

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiSsid;

    .line 2914
    invoke-virtual {v1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v11, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e6

    goto :goto_cf

    .line 2918
    :cond_e6
    invoke-static {v8}, Lcom/android/server/wifi/WifiConfigurationUtil;->createPnoNetwork(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;

    move-result-object v13

    .line 2919
    invoke-virtual {v1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v13, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->ssid:Ljava/lang/String;

    .line 2920
    invoke-interface {v10, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2921
    invoke-virtual {v1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v11, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2922
    invoke-virtual {v8}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v2

    if-eqz v2, :cond_109

    .line 2923
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanPasspointSsids:Ljava/util/Set;

    invoke-virtual {v1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_109
    if-nez v9, :cond_10c

    goto :goto_cf

    .line 2928
    :cond_10c
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 2929
    iget-object v2, v8, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    const/4 v4, 0x0

    const-wide v5, 0x9a7ec800L

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiConnectivityManager;->addChannelFromWifiScoreCardWithLimitPerNetwork(Ljava/util/Set;Ljava/lang/String;IIJ)Z

    .line 2931
    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v0

    iput-object v0, v13, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->frequencies:[I

    goto :goto_cf

    :cond_132
    return-object v10
.end method

.method public setAutoJoinEnabledExternal(ZZ)V
    .registers 5

    if-eqz p1, :cond_5

    .line 3771
    const-string v0, "enabled"

    goto :goto_7

    :cond_5
    const-string v0, "disabled"

    :goto_7
    const-string v1, "Set auto join "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3772
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabledExternal:Z

    if-nez v0, :cond_20

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabledExternalSetByDeviceAdmin:Z

    if-eqz v1, :cond_20

    if-nez p2, :cond_20

    .line 3774
    const-string p1, "Set auto join ignored since it was disabled by a device admin."

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    return-void

    .line 3777
    :cond_20
    iput-boolean p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabledExternalSetByDeviceAdmin:Z

    if-eq v0, p1, :cond_2e

    .line 3779
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutoJoinEnabledExternal:Z

    .line 3780
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->checkAllStatesAndEnableAutoJoin()V

    if-nez p1, :cond_2e

    .line 3782
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->dismissNetworkSwitchDialog()V

    :cond_2e
    return-void
.end method

.method public setAutojoinDisallowedSecurityTypes(I)V
    .registers 4

    .line 3798
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set auto join restriction on select security types - restrictions: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3800
    iput p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mAutojoinDisallowedSecurityTypes:I

    return-void
.end method

.method public setDeviceMobilityState(I)V
    .registers 6

    .line 2685
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDeviceMobilityState:I

    .line 2686
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Device mobility state changed. state="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 2687
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->deviceMobilityStateToPnoScanIntervalMs(I)I

    move-result v1

    .line 2688
    const-string v2, "WifiConnectivityManager"

    if-gez v1, :cond_2d

    .line 2689
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Invalid device mobility state: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2692
    :cond_2d
    iput p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mDeviceMobilityState:I

    .line 2693
    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

    invoke-virtual {v3, p1}, Lcom/android/server/wifi/WifiChannelUtilization;->setDeviceMobilityState(I)V

    .line 2695
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->deviceMobilityStateToPnoScanIntervalMs(I)I

    move-result v0

    if-ne v1, v0, :cond_52

    .line 2697
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanStarted:Z

    .line 2702
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    if-eqz v0, :cond_4e

    .line 2698
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->logPnoScanStop()V

    .line 2699
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiMetrics;->enterDeviceMobilityState(I)V

    .line 2700
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->logPnoScanStart()V

    goto :goto_82

    .line 2702
    :cond_4e
    invoke-virtual {v1, p1}, Lcom/android/server/wifi/WifiMetrics;->enterDeviceMobilityState(I)V

    goto :goto_82

    .line 2705
    :cond_52
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "PNO Scan Interval changed to "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ms."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2707
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanStarted:Z

    if-eqz v0, :cond_7d

    .line 2708
    const-string v0, "Restarting PNO Scan with new scan interval"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2709
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->stopPnoScan()V

    .line 2710
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiMetrics;->enterDeviceMobilityState(I)V

    .line 2711
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->startDisconnectedPnoScan()V

    goto :goto_82

    .line 2713
    :cond_7d
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiMetrics;->enterDeviceMobilityState(I)V

    .line 2716
    :goto_82
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScreenOn:Z

    if-eqz v0, :cond_8d

    const/4 v0, 0x3

    if-ne p1, v0, :cond_8d

    const/4 p1, 0x0

    .line 2718
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->startConnectivityScan(Z)V

    :cond_8d
    return-void
.end method

.method public setExternalPnoScanRequest(ILjava/lang/String;Landroid/os/IBinder;Landroid/net/wifi/IPnoScanResultsCallback;Ljava/util/List;[I)V
    .registers 14

    .line 2845
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mExternalPnoScanRequestManager:Lcom/android/server/wifi/ExternalPnoScanRequestManager;

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->setRequest(ILjava/lang/String;Landroid/os/IBinder;Landroid/net/wifi/IPnoScanResultsCallback;Ljava/util/List;[I)Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 2847
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanStarted:Z

    const-string p2, "WifiConnectivityManager"

    if-eqz p1, :cond_20

    .line 2848
    const-string p1, "Restarting PNO Scan with external requested SSIDs"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2849
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->stopPnoScan()V

    .line 2850
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->startDisconnectedPnoScan()V

    return-void

    .line 2851
    :cond_20
    iget p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    const/4 p3, 0x2

    if-ne p1, p3, :cond_2d

    .line 2852
    const-string p1, "Starting PNO Scan with external requested SSIDs"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2853
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->startDisconnectedPnoScan()V

    :cond_2d
    return-void
.end method

.method public setExternalScreenOffScanSchedule(IIII)V
    .registers 5

    .line 2658
    iput p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mMovingScanIntervalMillis:I

    .line 2659
    iput p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mStationaryScanIntervalMillis:I

    .line 2660
    iput p3, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScanIterations:I

    .line 2661
    iput p4, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScanMultiplier:I

    .line 2662
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanStarted:Z

    if-eqz p1, :cond_19

    .line 2663
    const-string p1, "WifiConnectivityManager"

    const-string p2, "Restarting PNO Scan with new scan interval"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2664
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->stopPnoScan()V

    .line 2665
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->startDisconnectedPnoScan()V

    :cond_19
    return-void
.end method

.method public setExternalScreenOnScanSchedule([I[I)V
    .registers 3

    .line 2649
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mExternalSingleScanScheduleSec:[I

    .line 2650
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mExternalSingleScanType:[I

    return-void
.end method

.method public setLocationModeEnabled(Z)V
    .registers 2

    .line 2836
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mIsLocationModeEnabled:Z

    return-void
.end method

.method public setNetworkSelectionConfig(Landroid/net/wifi/WifiNetworkSelectionConfig;)V
    .registers 6

    .line 2617
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 2618
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNetworkSelector;->isAssociatedNetworkSelectionEnabled()Z

    move-result v0

    .line 2619
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 2620
    invoke-virtual {p1}, Landroid/net/wifi/WifiNetworkSelectionConfig;->getAssociatedNetworkSelectionOverride()I

    move-result v2

    .line 2619
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNetworkSelector;->setAssociatedNetworkSelectionOverride(I)Z

    .line 2621
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 2622
    invoke-virtual {p1}, Landroid/net/wifi/WifiNetworkSelectionConfig;->isSufficiencyCheckEnabledWhenScreenOff()Z

    move-result v2

    .line 2623
    invoke-virtual {p1}, Landroid/net/wifi/WifiNetworkSelectionConfig;->isSufficiencyCheckEnabledWhenScreenOn()Z

    move-result v3

    .line 2621
    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/WifiNetworkSelector;->setSufficiencyCheckEnabled(ZZ)V

    .line 2624
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 2625
    invoke-virtual {p1}, Landroid/net/wifi/WifiNetworkSelectionConfig;->isUserConnectChoiceOverrideEnabled()Z

    move-result v2

    .line 2624
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNetworkSelector;->setUserConnectChoiceOverrideEnabled(Z)V

    .line 2626
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 2627
    invoke-virtual {p1}, Landroid/net/wifi/WifiNetworkSelectionConfig;->isLastSelectionWeightEnabled()Z

    move-result v2

    .line 2626
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNetworkSelector;->setLastSelectionWeightEnabled(Z)V

    .line 2628
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    const/4 v2, 0x1

    .line 2629
    invoke-virtual {p1, v2}, Landroid/net/wifi/WifiNetworkSelectionConfig;->getRssiThresholds(I)[I

    move-result-object v2

    .line 2628
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ScoringParams;->setRssi2Thresholds([I)V

    .line 2630
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    const/4 v2, 0x2

    .line 2631
    invoke-virtual {p1, v2}, Landroid/net/wifi/WifiNetworkSelectionConfig;->getRssiThresholds(I)[I

    move-result-object v2

    .line 2630
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ScoringParams;->setRssi5Thresholds([I)V

    .line 2632
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    const/16 v2, 0x8

    .line 2633
    invoke-virtual {p1, v2}, Landroid/net/wifi/WifiNetworkSelectionConfig;->getRssiThresholds(I)[I

    move-result-object v2

    .line 2632
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ScoringParams;->setRssi6Thresholds([I)V

    .line 2634
    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 2635
    invoke-virtual {p1}, Landroid/net/wifi/WifiNetworkSelectionConfig;->getFrequencyWeights()Landroid/util/SparseArray;

    move-result-object p1

    .line 2634
    invoke-virtual {v1, p1}, Lcom/android/server/wifi/ScoringParams;->setFrequencyWeights(Landroid/util/SparseArray;)V

    .line 2636
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNetworkSelector:Lcom/android/server/wifi/WifiNetworkSelector;

    .line 2637
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiNetworkSelector;->isAssociatedNetworkSelectionEnabled()Z

    move-result p1

    if-eqz v0, :cond_64

    if-nez p1, :cond_64

    .line 2639
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->dismissNetworkSwitchDialog()V

    return-void

    :cond_64
    if-nez v0, :cond_6b

    if-eqz p1, :cond_6b

    .line 2641
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->resetNetworkSwitchDialog()V

    :cond_6b
    return-void
.end method

.method public setOemPaidConnectionAllowed(ZLandroid/os/WorkSource;)V
    .registers 5

    .line 3588
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setOemPaidConnectionAllowed: allowed="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", requestorWs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3591
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPaidConnectionAllowed:Z

    if-eq v0, p1, :cond_24

    .line 3592
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPaidConnectionAllowed:Z

    .line 3593
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPaidConnectionRequestorWs:Landroid/os/WorkSource;

    .line 3594
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->checkAllStatesAndEnableAutoJoin()V

    :cond_24
    return-void
.end method

.method public setOemPrivateConnectionAllowed(ZLandroid/os/WorkSource;)V
    .registers 5

    .line 3602
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setOemPrivateConnectionAllowed: allowed="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", requestorWs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3605
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPrivateConnectionAllowed:Z

    if-eq v0, p1, :cond_24

    .line 3606
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPrivateConnectionAllowed:Z

    .line 3607
    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mOemPrivateConnectionRequestorWs:Landroid/os/WorkSource;

    .line 3608
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->checkAllStatesAndEnableAutoJoin()V

    :cond_24
    return-void
.end method

.method public setOneShotScreenOnConnectivityScanDelayMillis(I)V
    .registers 2

    .line 2673
    iput p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mNextScreenOnConnectivityScanDelayMs:I

    return-void
.end method

.method public setPnoScanEnabledByFramework(ZZ)V
    .registers 3

    .line 2727
    iput-boolean p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mEnablePnoScanAfterWifiToggle:Z

    .line 2728
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanEnabledByFramework:Z

    if-ne p2, p1, :cond_7

    goto :goto_1b

    .line 2731
    :cond_7
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanEnabledByFramework:Z

    if-eqz p1, :cond_1c

    .line 2733
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mScreenOn:Z

    if-nez p1, :cond_1b

    iget p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mWifiState:I

    const/4 p2, 0x2

    if-ne p1, p2, :cond_1b

    iget-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mPnoScanStarted:Z

    if-nez p1, :cond_1b

    .line 2734
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->startDisconnectedPnoScan()V

    :cond_1b
    :goto_1b
    return-void

    .line 2737
    :cond_1c
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->stopPnoScan()V

    return-void
.end method

.method public setSpecificNetworkRequestInProgress(Z)V
    .registers 4

    .line 3616
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setSpecificNetworkRequestInProgress : inProgress="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3618
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mSpecificNetworkRequestInProgress:Z

    if-eq v0, p1, :cond_1a

    .line 3619
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mSpecificNetworkRequestInProgress:Z

    .line 3620
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->checkAllStatesAndEnableAutoJoin()V

    :cond_1a
    return-void
.end method

.method public setTrustedConnectionAllowed(Z)V
    .registers 4

    .line 3529
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setTrustedConnectionAllowed: allowed="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3531
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mTrustedConnectionAllowed:Z

    if-eq v0, p1, :cond_1a

    .line 3532
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mTrustedConnectionAllowed:Z

    .line 3533
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->checkAllStatesAndEnableAutoJoin()V

    :cond_1a
    return-void
.end method

.method public setUntrustedConnectionAllowed(Z)V
    .registers 4

    .line 3541
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setUntrustedConnectionAllowed: allowed="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->localLog(Ljava/lang/String;)V

    .line 3543
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mUntrustedConnectionAllowed:Z

    if-eq v0, p1, :cond_1a

    .line 3544
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConnectivityManager;->mUntrustedConnectionAllowed:Z

    .line 3545
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->checkAllStatesAndEnableAutoJoin()V

    :cond_1a
    return-void
.end method
