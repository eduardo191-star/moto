.class public Lcom/android/internal/telephony/data/DataNetworkController;
.super Landroid/os/Handler;
.source "DataNetworkController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;,
        Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;,
        Lcom/android/internal/telephony/data/DataNetworkController$HandoverRule;
    }
.end annotation


# static fields
.field protected static final blacklist EVENT_REEVALUATE_EXISTING_DATA_NETWORKS:I = 0x10

.field protected static final blacklist EVENT_REEVALUATE_UNSATISFIED_NETWORK_REQUESTS:I = 0x5

.field protected static final blacklist EVENT_SERVICE_STATE_CHANGED:I = 0x11

.field private static final blacklist GUARD_TIMER_INTERVAL_TO_QUERY_DATA_USAGE_API_STATS_MILLIS:J

.field private static final blacklist REEVALUATE_PREFERRED_TRANSPORT_DELAY_MILLIS:J

.field private static final blacklist REEVALUATE_UNSATISFIED_NETWORK_REQUESTS_AFTER_CALL_END_DELAY_MILLIS:J

.field private static final blacklist REEVALUATE_UNSATISFIED_NETWORK_REQUESTS_AFTER_DETACHED_DELAY_MILLIS:J

.field private static final blacklist REEVALUATE_UNSATISFIED_NETWORK_REQUESTS_TAC_CHANGED_DELAY_MILLIS:J

.field private static final blacklist SUPPORTED_IMS_FEATURES:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist mDataRejectDialog:Landroid/app/AlertDialog;


# instance fields
.field private final blacklist mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected final blacklist mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected blacklist mAnyDataNetworkExisting:Z

.field private blacklist mBootStrapSimTotalDataUsageBytes:J

.field private blacklist mBootstrapSimLastDataUsageQueryTime:J

.field private final blacklist mCongestedOverrideNetworkTypes:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mConnectedInternetNetworks:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/android/internal/telephony/data/DataNetwork;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mDataActivity:I

.field protected final blacklist mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDataNetworkControllerCallbacks:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;",
            ">;"
        }
    .end annotation
.end field

.field protected final blacklist mDataNetworkList:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataNetwork;",
            ">;"
        }
    .end annotation
.end field

.field protected final blacklist mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected final blacklist mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDataServiceBound:Landroid/util/SparseBooleanArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected final blacklist mDataServiceManagers:Landroid/util/SparseArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/internal/telephony/data/DataServiceManager;",
            ">;"
        }
    .end annotation
.end field

.field protected final blacklist mDataSettingsManager:Lcom/android/internal/telephony/data/DataSettingsManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDataStallRecoveryManager:Lcom/android/internal/telephony/data/DataStallRecoveryManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mImsDataNetworkState:I

.field private final blacklist mImsFeaturePackageName:Landroid/util/SparseArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mImsFeatureRegistrationCallbacks:Landroid/util/SparseArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/telephony/ims/RegistrationManager$RegistrationCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mImsManager:Landroid/telephony/ims/ImsManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mImsStateCallbacks:Landroid/util/SparseArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/telephony/ims/ImsStateCallback;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist mImsThrottleCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mInternetDataNetworkState:I

.field private blacklist mInternetLinkStatus:I

.field private blacklist mIsSrvccHandoverInProcess:Z

.field private blacklist mLastImsOperationIsRelease:Z

.field protected blacklist mLastReleasedImsRequestCapabilities:[I

.field protected final blacklist mLocalLog:Lcom/android/internal/telephony/LocalLog;

.field protected final blacklist mLogTag:Ljava/lang/String;

.field private final blacklist mNetworkPolicyManager:Landroid/net/NetworkPolicyManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mNetworkUnwantedCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mNrAdvancedCapableByPco:Z

.field private final blacklist mPendingImsDeregDataNetworks:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/internal/telephony/data/DataNetwork;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field protected final blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field private final blacklist mPreviousConnectedDataNetworkList:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataNetwork;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mPsRestricted:Z

.field private final blacklist mRegisteredImsFeatures:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mServiceState:Landroid/telephony/ServiceState;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mSetupDataCallWlanFailureCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mSetupDataCallWwanFailureCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mSimState:I

.field private blacklist mSubId:I

.field private final blacklist mSubscriptionPlans:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionPlan;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mTelecomManager:Landroid/telecom/TelecomManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mUnmeteredOverrideNetworkTypes:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$02RaP4VesP9r6O0jTM4hTJd4H1A(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$isInternetUnmetered$7(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$0O5YYvZJmjQd9xjlnXbdL9qHncM(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkConnected$26(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$1LKWQD4hVCFPETGJMLlTJPbkyps(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onTearDownAllDataNetworks$54(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$1nmCF4PMAG30MDsiQ5NBdu_4R88(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onTearDownAllDataNetworks$53(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$2LztTRkwt1MP0wKjA9XTQra6XGk(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkConnected$27(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$2YYnDeyJaw_6BeaXY41Ngawcl8I(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$updateOverallInternetDataState$49(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$3gWoxwfAiwOhFGwBAZYg5mUU1Ww(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$isDataDormant$13(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$4wOiyVeuL1fv0w3VA9ZAQfOJfIs(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkSetupFailed$25(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$5iUH1HP0QOGAfOVOonequnraZyc(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$findSatisfiableNetworkRequests$19(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$6RhlR2ONUh0KLbVS_gVhyvwVL7g(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;I)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataServiceBindingChanged$39(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$93noZkweF9QHq6ap42TrRG2-jOw(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$handleMessage$3(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$9lfUImTK37A2UlMSDmojF3EV5DY(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$getInternetEvaluation$5(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$A5dd97RRK_-FjRoZKs2-FA0qaAM(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->isValidRestrictedRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$Bfp4u0c0Fpdc3LnR0w_nYS6Qops(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$findCompatibleDataNetworkAndAttach$4(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$CSR4F7WObq_vCi217LouAhnqSTA(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$evaluateNetworkRequest$8(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$DDGzmkK6sN4FxE2W4E68piz3EMk(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$evaluateDataNetworkHandover$12(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$DRgGdvC6rDlU40yAlA9rX0GQ4W8(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkSetupRetry$28(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$DdvtGWFfMjmK_wFN3RzfjmqxBsU(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$evaluateDataNetwork$9(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$EtqVm7l6udOnI7aA_fnTUU1Or8c(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$handleMessage$1(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$GXwyIeLaCrD4AoTjbJ261rOJwr4(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkDisconnected$34(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$GxTTHZk1rmeqVguck9KuiKXXR2Q(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;I)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkValidationStatusChanged$31(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$KIVDxUXucCcwLAQEIDoCzlR0Ppg(ILcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$requestNetworkValidation$55(ILcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$KLafyoP7W25gsiu1iQa0BWhvgY8(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$findSatisfiableNetworkRequests$20(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$KZuiCVOz-MKVgCxTadbcICQYv5c(ILcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataServiceBindingChanged$40(ILcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$LS5609EvxdXgajI9yreKh0QsCl8(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$setupDataNetwork$21(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$M3goxEO7khD5KBwx2JtMboeJfdI(Ljava/util/Set;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$updateOverallInternetDataState$52(Ljava/util/Set;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$N67PotRpLODK4JOBkrUiJjcFHfI(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkSetupFailed$23(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Ng6dNZjeWAIo9jrpgaU2k4yDq-Q(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onSimStateChanged$42(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$O_FpgfFH9OfwqBvmmSSH-nmxCWs(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$isDataDormant$14(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$Sk2h5s-d9OOVpOAlkn3xeZp8YFs(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkDisconnected$37(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$TROJq72PCVjiWixRItquSsGujDU(Lcom/android/internal/telephony/data/DataNetworkController;ILjava/lang/Integer;)Landroid/telephony/ims/ImsStateCallback;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$registerImsStateCallback$18(ILjava/lang/Integer;)Landroid/telephony/ims/ImsStateCallback;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$UtzpDSFRkxg2SCL2iSAERP5UwDE(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataStallReestablishInternet$38(Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$W7vDQa5wgOHjVXaMdwISLhDAvKk(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkDisconnected$33(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$WBus4CMyZi28N16LQnUbMTEvPQs(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onLinkStatusChanged$45(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$WW8FdWcq-Ai07b_jKn4q5sEqt5k(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onPcoDataChanged$48(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$XeUxsD9YVaLjvosmg5Ot2VLpOWk(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onPcoDataChanged$47(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$aCblB5tZINL23xVsVCJW4FBPO3w(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkDisconnected$35(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$aKGl0sWuxYlh1ApHuau47C1Nd8g(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onLinkStatusChanged$46(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$dPwxTtcY3MnxAEANV2lXQHz9rhQ(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$handleMessage$2(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$fc37XFyDvECJNX1q_p1UgQOt5hs(Ljava/util/List;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkSetupRetry$30(Ljava/util/List;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$glN6b2xr2tiPU1HKCHx26V4tuK4(ILcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkValidationStatusChanged$32(ILcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$iZ_hBWwRVpzfsi7gc80mxAEWiXA(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkDisconnected$36(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$kqW3-0Twnp8aRPqE5KJMVFSbbSg(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onLinkStatusChanged$44(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$lK9wsTCEYYa9UGeQbw0qsWVZnSE(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onLinkStatusChanged$43(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$lMTFSDcJV7uM67EkhCHa_kZ4FGA(Ljava/util/function/Consumer;Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$requestNetworkValidation$56(Ljava/util/function/Consumer;Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$m7mrcDIZ9xhe0zoZ5leuBqsWoB8(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$evaluateDataNetwork$10(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$mxXKEXSdXUCIa1Y3UMDCwVBuLV0(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$getDataNetworkByInterface$16(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$pFsdGSsErZ-abTi3W4_gv84X4nw(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;Ljava/util/Set;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$updateOverallInternetDataState$51(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;Ljava/util/Set;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$qMES_v9Q7xBqo4mxjgmg9ds6z3c(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkSetupFailed$24(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$tIWTCynz1Q8FovG4DIXDMRm-nhs(Ljava/lang/String;Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$getDataNetworkByInterface$17(Ljava/lang/String;Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$uB_QbIfu6q_8KgDjKrXV4ko90TQ(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onSimStateChanged$41(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$uNTk5oU5aPAHGCuR6LN93cjkbww(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$isInternetUnmetered$6(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$umkYMq3LhfZGwDgWzHDSWc9hHU4(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$setupDataNetwork$22(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$vj2OeBZ8nmx2jBblZqO2VY3CXho(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onRemoveNetworkRequest$15(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$w1NdrdvgaxKzWwhd5rIAyElMO9Y(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$onDataNetworkSetupRetry$29(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$xWumT9JS447_LVqBKbnsq8xxcGc(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$handleMessage$0(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$yRMRnVD4VN3TP_Ku_3dZ6ZFI2ms(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$updateOverallInternetDataState$50(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$zEmo9VvwRXnivwKsa9qx_iKX8EU(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->lambda$evaluateDataNetwork$11(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmAccessNetworksManager(Lcom/android/internal/telephony/data/DataNetworkController;)Lcom/android/internal/telephony/data/AccessNetworksManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDataNetworkControllerCallbacks(Lcom/android/internal/telephony/data/DataNetworkController;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmImsFeaturePackageName(Lcom/android/internal/telephony/data/DataNetworkController;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsFeaturePackageName:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRegisteredImsFeatures(Lcom/android/internal/telephony/data/DataNetworkController;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mRegisteredImsFeatures:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSubId(Lcom/android/internal/telephony/data/DataNetworkController;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mevaluatePendingImsDeregDataNetworks(Lcom/android/internal/telephony/data/DataNetworkController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->evaluatePendingImsDeregDataNetworks()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlog(Lcom/android/internal/telephony/data/DataNetworkController;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monAttachNetworkRequestsFailed(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->onAttachNetworkRequestsFailed(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monCarrierConfigUpdated(Lcom/android/internal/telephony/data/DataNetworkController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->onCarrierConfigUpdated()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monDataNetworkConnected(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onDataNetworkConnected(Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monDataNetworkDisconnected(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;II)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/DataNetworkController;->onDataNetworkDisconnected(Lcom/android/internal/telephony/data/DataNetwork;II)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monDataNetworkHandoverFailed(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;IJI)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/data/DataNetworkController;->onDataNetworkHandoverFailed(Lcom/android/internal/telephony/data/DataNetwork;IJI)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monDataNetworkHandoverRetry(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onDataNetworkHandoverRetry(Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monDataNetworkHandoverRetryStopped(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onDataNetworkHandoverRetryStopped(Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monDataNetworkHandoverSucceeded(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onDataNetworkHandoverSucceeded(Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monDataNetworkSetupFailed(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/data/DataNetworkController;->onDataNetworkSetupFailed(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monDataNetworkSetupRetry(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onDataNetworkSetupRetry(Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monDataNetworkSuspendedStateChanged(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->onDataNetworkSuspendedStateChanged(Lcom/android/internal/telephony/data/DataNetwork;Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monDataNetworkValidationStatusChanged(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;ILandroid/net/Uri;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/DataNetworkController;->onDataNetworkValidationStatusChanged(Lcom/android/internal/telephony/data/DataNetwork;ILandroid/net/Uri;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monDataStallReestablishInternet(Lcom/android/internal/telephony/data/DataNetworkController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->onDataStallReestablishInternet()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monDeviceConfigUpdated(Lcom/android/internal/telephony/data/DataNetworkController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->onDeviceConfigUpdated()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monEvaluatePreferredTransport(Lcom/android/internal/telephony/data/DataNetworkController;IZ)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->onEvaluatePreferredTransport(IZ)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monLinkStatusChanged(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->onLinkStatusChanged(Lcom/android/internal/telephony/data/DataNetwork;I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monNetworkCapabilitiesChanged(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onNetworkCapabilitiesChanged(Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monPcoDataChanged(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onPcoDataChanged(Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monRetryUnsatisfiedNetworkRequest(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onRetryUnsatisfiedNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monTrackNetworkUnwanted(Lcom/android/internal/telephony/data/DataNetworkController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->onTrackNetworkUnwanted()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mregisterImsFeatureRegistrationState(Lcom/android/internal/telephony/data/DataNetworkController;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->registerImsFeatureRegistrationState(II)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$munregisterImsFeatureRegistrationState(Lcom/android/internal/telephony/data/DataNetworkController;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->unregisterImsFeatureRegistrationState(II)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mupdateDataActivity(Lcom/android/internal/telephony/data/DataNetworkController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->updateDataActivity()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 5

    const/4 v0, 0x1

    .line 228
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/data/DataNetworkController;->SUPPORTED_IMS_FEATURES:Ljava/util/Collection;

    .line 237
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x3

    .line 238
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v1

    sput-wide v1, Lcom/android/internal/telephony/data/DataNetworkController;->REEVALUATE_PREFERRED_TRANSPORT_DELAY_MILLIS:J

    .line 241
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x1f4

    .line 242
    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    sput-wide v2, Lcom/android/internal/telephony/data/DataNetworkController;->REEVALUATE_UNSATISFIED_NETWORK_REQUESTS_AFTER_CALL_END_DELAY_MILLIS:J

    const-wide/16 v2, 0x64

    .line 246
    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v1

    sput-wide v1, Lcom/android/internal/telephony/data/DataNetworkController;->REEVALUATE_UNSATISFIED_NETWORK_REQUESTS_TAC_CHANGED_DELAY_MILLIS:J

    const-wide/16 v1, 0x1

    .line 253
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v3

    sput-wide v3, Lcom/android/internal/telephony/data/DataNetworkController;->REEVALUATE_UNSATISFIED_NETWORK_REQUESTS_AFTER_DETACHED_DELAY_MILLIS:J

    .line 259
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/internal/telephony/data/DataNetworkController;->GUARD_TIMER_INTERVAL_TO_QUERY_DATA_USAGE_API_STATS_MILLIS:J

    const/4 v0, 0x0

    .line 454
    sput-object v0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRejectDialog:Landroid/app/AlertDialog;

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 13
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 903
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-wide/16 v1, 0x0

    .line 264
    iput-wide v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mBootStrapSimTotalDataUsageBytes:J

    .line 269
    iput-wide v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mBootstrapSimLastDataUsageQueryTime:J

    .line 274
    new-instance v1, Lcom/android/internal/telephony/LocalLog;

    const/16 v2, 0x80

    invoke-direct {v1, v2}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    .line 294
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataServiceManagers:Landroid/util/SparseArray;

    const/4 v1, -0x1

    .line 298
    iput v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubId:I

    .line 307
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubscriptionPlans:Ljava/util/List;

    .line 314
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mUnmeteredOverrideNetworkTypes:Ljava/util/Set;

    .line 322
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mCongestedOverrideNetworkTypes:Ljava/util/Set;

    .line 329
    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    .line 336
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    .line 345
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPreviousConnectedDataNetworkList:Ljava/util/List;

    const/4 v2, 0x0

    .line 352
    iput v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mInternetDataNetworkState:I

    .line 356
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mConnectedInternetNetworks:Ljava/util/Set;

    .line 362
    iput v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsDataNetworkState:I

    .line 366
    iput v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mInternetLinkStatus:I

    .line 370
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    .line 375
    iput-boolean v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPsRestricted:Z

    .line 378
    iput-boolean v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mNrAdvancedCapableByPco:Z

    .line 381
    iput-boolean v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mIsSrvccHandoverInProcess:Z

    .line 387
    new-instance v1, Landroid/util/SparseBooleanArray;

    invoke-direct {v1}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataServiceBound:Landroid/util/SparseBooleanArray;

    .line 391
    iput v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSimState:I

    .line 395
    iput v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataActivity:I

    .line 401
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsStateCallbacks:Landroid/util/SparseArray;

    .line 405
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mRegisteredImsFeatures:Ljava/util/Set;

    .line 409
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsFeaturePackageName:Landroid/util/SparseArray;

    .line 416
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPendingImsDeregDataNetworks:Ljava/util/Map;

    .line 424
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsFeatureRegistrationCallbacks:Landroid/util/SparseArray;

    .line 457
    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$1;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$1;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 904
    iput-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 905
    iput-object p3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 906
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DNC-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mLogTag:Ljava/lang/String;

    .line 907
    const-string v3, "DataNetworkController created."

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 909
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getAccessNetworksManager()Lcom/android/internal/telephony/data/AccessNetworksManager;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    .line 910
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getAvailableTransports()[I

    move-result-object v1

    array-length v3, v1

    :goto_c1
    if-ge v2, v3, :cond_d4

    aget v4, v1, v2

    .line 911
    iget-object v5, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataServiceManagers:Landroid/util/SparseArray;

    new-instance v6, Lcom/android/internal/telephony/data/DataServiceManager;

    iget-object v7, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {v6, v7, p2, v4}, Lcom/android/internal/telephony/data/DataServiceManager;-><init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;I)V

    invoke-virtual {v5, v4, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_c1

    .line 915
    :cond_d4
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v1

    const-class v2, Lcom/android/internal/telephony/TelephonyComponentFactory;

    .line 916
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    .line 915
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/TelephonyComponentFactory;->inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v1

    .line 917
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1, v2, p2, p3}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeDataConfigManager(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/DataConfigManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 921
    new-instance v1, Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 922
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalyImsReleaseRequestThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v2

    iget-wide v2, v2, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->timeWindow:J

    .line 923
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalyImsReleaseRequestThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v4

    iget v4, v4, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->eventNumOccurrence:I

    invoke-direct {v1, v2, v3, v4}, Lcom/android/internal/telephony/SlidingWindowEventCounter;-><init>(JI)V

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsThrottleCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 924
    new-instance v1, Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 925
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalyNetworkUnwantedThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v2

    iget-wide v2, v2, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->timeWindow:J

    .line 926
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalyNetworkUnwantedThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v4

    iget v4, v4, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->eventNumOccurrence:I

    invoke-direct {v1, v2, v3, v4}, Lcom/android/internal/telephony/SlidingWindowEventCounter;-><init>(JI)V

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mNetworkUnwantedCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 927
    new-instance v1, Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 928
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalySetupDataCallThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v2

    iget-wide v2, v2, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->timeWindow:J

    .line 929
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalySetupDataCallThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v4

    iget v4, v4, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->eventNumOccurrence:I

    invoke-direct {v1, v2, v3, v4}, Lcom/android/internal/telephony/SlidingWindowEventCounter;-><init>(JI)V

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSetupDataCallWlanFailureCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 930
    new-instance v1, Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 931
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalySetupDataCallThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v2

    iget-wide v2, v2, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->timeWindow:J

    .line 932
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalySetupDataCallThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v0

    iget v0, v0, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->eventNumOccurrence:I

    invoke-direct {v1, v2, v3, v0}, Lcom/android/internal/telephony/SlidingWindowEventCounter;-><init>(JI)V

    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSetupDataCallWwanFailureCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 935
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v0

    const-class v1, Lcom/android/internal/telephony/data/DataSettingsManager;

    .line 936
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 935
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/TelephonyComponentFactory;->inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    new-instance v5, Lcom/android/internal/telephony/data/DataNetworkController$2;

    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-direct {v5, p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController$2;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Ljava/util/concurrent/Executor;)V

    move-object v2, p0

    move-object v4, p2

    .line 937
    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeDataSettingsManager(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/flags/FeatureFlags;Landroid/os/Looper;Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)Lcom/android/internal/telephony/data/DataSettingsManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataSettingsManager:Lcom/android/internal/telephony/data/DataSettingsManager;

    .line 980
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v0

    const-class v1, Lcom/android/internal/telephony/data/DataProfileManager;

    .line 981
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 980
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/TelephonyComponentFactory;->inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataServiceManagers:Landroid/util/SparseArray;

    const/4 v7, 0x1

    .line 983
    invoke-virtual {v2, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/android/internal/telephony/data/DataServiceManager;

    iget-object v5, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    new-instance v6, Lcom/android/internal/telephony/data/DataNetworkController$3;

    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-direct {v6, p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController$3;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Ljava/util/concurrent/Executor;)V

    move-object v2, p0

    .line 982
    invoke-virtual/range {v0 .. v6}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeDataProfileManager(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataServiceManager;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)Lcom/android/internal/telephony/data/DataProfileManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;

    .line 996
    new-instance v8, Lcom/android/internal/telephony/data/DataStallRecoveryManager;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataServiceManagers:Landroid/util/SparseArray;

    .line 997
    invoke-virtual {v0, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/android/internal/telephony/data/DataServiceManager;

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    new-instance v6, Lcom/android/internal/telephony/data/DataNetworkController$4;

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-direct {v6, p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController$4;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Ljava/util/concurrent/Executor;)V

    move-object v0, v8

    move-object v5, p2

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataServiceManager;Lcom/android/internal/telephony/flags/FeatureFlags;Landroid/os/Looper;Lcom/android/internal/telephony/data/DataStallRecoveryManager$DataStallRecoveryManagerCallback;)V

    iput-object v8, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataStallRecoveryManager:Lcom/android/internal/telephony/data/DataStallRecoveryManager;

    .line 1004
    new-instance v7, Lcom/android/internal/telephony/data/DataRetryManager;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataServiceManagers:Landroid/util/SparseArray;

    iget-object v5, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    new-instance v6, Lcom/android/internal/telephony/data/DataNetworkController$5;

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-direct {v6, p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController$5;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Ljava/util/concurrent/Executor;)V

    move-object v0, v7

    move-object v4, p2

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/telephony/data/DataRetryManager;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Landroid/util/SparseArray;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V

    iput-object v7, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;

    .line 1027
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/telephony/ims/ImsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/ims/ImsManager;

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsManager:Landroid/telephony/ims/ImsManager;

    .line 1028
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/net/NetworkPolicyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkPolicyManager;

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mNetworkPolicyManager:Landroid/net/NetworkPolicyManager;

    .line 1029
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/telecom/TelecomManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mTelecomManager:Landroid/telecom/TelecomManager;

    .line 1033
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/ServiceStateTracker;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    const/16 v0, 0x13

    .line 1037
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method private blacklist canConnectivityTransportSatisfyNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;I)Z
    .registers 8
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-ne p2, v0, :cond_5

    return v1

    .line 2185
    :cond_5
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {p2}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_2a

    const/16 p2, 0xd

    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result p2

    if-eqz p2, :cond_2a

    .line 2187
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {p2}, Lcom/android/internal/telephony/data/DataConfigManager;->getSatelliteDataSupportMode()I

    move-result p2

    if-eqz p2, :cond_29

    if-eq p2, v1, :cond_21

    goto :goto_2a

    :cond_21
    const/16 p2, 0x25

    .line 2193
    :try_start_23
    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result p2
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_27} :catch_2a

    if-eqz p2, :cond_2a

    :cond_29
    return v0

    .line 2205
    :catch_2a
    :cond_2a
    :goto_2a
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasTransport(I)Z

    move-result p2

    const/16 v2, 0xa

    if-nez p2, :cond_39

    .line 2206
    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasTransport(I)Z

    move-result p2

    if-nez p2, :cond_39

    return v1

    .line 2212
    :cond_39
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasTransport(I)Z

    move-result p2

    if-eqz p2, :cond_5c

    .line 2213
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object p2

    .line 2212
    invoke-static {p2}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p2

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 2214
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataConfigManager;->getForcedCellularTransportCapabilities()Ljava/util/Set;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda50;

    invoke-direct {v4, v3}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda50;-><init>(Ljava/util/Set;)V

    invoke-interface {p2, v4}, Ljava/util/stream/IntStream;->anyMatch(Ljava/util/function/IntPredicate;)Z

    move-result p2

    if-eqz p2, :cond_5c

    return v1

    .line 2221
    :cond_5c
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {p2}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result p2

    if-eqz p2, :cond_6a

    .line 2222
    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasTransport(I)Z

    move-result p2

    if-nez p2, :cond_7a

    :cond_6a
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    .line 2223
    invoke-virtual {p0}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result p0

    if-nez p0, :cond_79

    .line 2224
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasTransport(I)Z

    move-result p0

    if-eqz p0, :cond_79

    goto :goto_7a

    :cond_79
    move v1, v0

    :cond_7a
    :goto_7a
    return v1
.end method

.method private blacklist displayPopup(I)V
    .registers 4

    .line 3053
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "displayPopup : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    const/16 v0, 0x1d

    if-ne p1, v0, :cond_2a

    .line 3056
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x1040296

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_55

    :cond_2a
    const/16 v0, 0x21

    if-ne p1, v0, :cond_40

    .line 3059
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x1040295

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_55

    :cond_40
    const/16 v0, 0x37

    if-ne p1, v0, :cond_93

    .line 3062
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x1040294

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 3069
    :goto_55
    sget-object v0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRejectDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_5f

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_77

    .line 3070
    :cond_5f
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 3071
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p0, 0x104000a

    const/4 v1, 0x0

    .line 3072
    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3073
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    sput-object p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRejectDialog:Landroid/app/AlertDialog;

    .line 3075
    :cond_77
    sget-object p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRejectDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 3076
    sget-object p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRejectDialog:Landroid/app/AlertDialog;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 3077
    sget-object p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRejectDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 p1, 0x7d3

    invoke-virtual {p0, p1}, Landroid/view/Window;->setType(I)V

    .line 3079
    sget-object p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRejectDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void

    .line 3065
    :cond_93
    const-string p1, "other reject casue no need to popup!!"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist evaluateDataNetworkHandover(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/DataEvaluation;
    .registers 11
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2289
    new-instance v0, Lcom/android/internal/telephony/data/DataEvaluation;

    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->DATA_HANDOVER:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/data/DataEvaluation;-><init>(Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)V

    .line 2290
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->isConnecting()Z

    move-result v1

    if-nez v1, :cond_19

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->isConnected()Z

    move-result v1

    if-nez v1, :cond_19

    .line 2291
    sget-object p0, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->ILLEGAL_STATE:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    return-object v0

    .line 2296
    :cond_19
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataConfigManager;->isEnhancedIwlanHandoverCheckEnabled()Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_a5

    .line 2297
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/telephony/data/DataUtils;->getTargetTransport(I)I

    move-result v1

    .line 2298
    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {v3, v2, v1}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v1

    if-eqz v1, :cond_a5

    .line 2302
    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->isInService()Z

    move-result v3

    if-nez v3, :cond_3d

    .line 2303
    sget-object v3, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->NOT_IN_SERVICE:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v3}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 2307
    :cond_3d
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->isMtkImsDataSupport()Z

    move-result v3

    if-eqz v3, :cond_64

    .line 2308
    sget-object v3, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->NOT_IN_SERVICE:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v3}, Lcom/android/internal/telephony/data/DataEvaluation;->contains(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result v4

    if-eqz v4, :cond_64

    .line 2309
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v4

    const/4 v5, 0x4

    invoke-virtual {v4, v5}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v4

    if-nez v4, :cond_61

    .line 2311
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v4

    if-eqz v4, :cond_64

    .line 2313
    :cond_61
    invoke-virtual {v0, v3}, Lcom/android/internal/telephony/data/DataEvaluation;->removeDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 2323
    :cond_64
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getAttachedNetworkRequestList()Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object v3

    .line 2324
    invoke-virtual {v3}, Ljava/util/LinkedList;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda55;

    invoke-direct {v4}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda55;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v3

    if-eqz v3, :cond_9e

    .line 2326
    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->getDataSpecificInfo()Landroid/telephony/DataSpecificRegistrationInfo;

    move-result-object v3

    if-eqz v3, :cond_9e

    .line 2328
    invoke-virtual {v3}, Landroid/telephony/DataSpecificRegistrationInfo;->getVopsSupportInfo()Landroid/telephony/VopsSupportInfo;

    move-result-object v4

    if-eqz v4, :cond_9e

    .line 2329
    invoke-virtual {v3}, Landroid/telephony/DataSpecificRegistrationInfo;->getVopsSupportInfo()Landroid/telephony/VopsSupportInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/VopsSupportInfo;->isVopsSupported()Z

    move-result v3

    if-nez v3, :cond_9e

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 2331
    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->getNetworkRegistrationState()I

    move-result v1

    .line 2330
    invoke-virtual {v3, v1}, Lcom/android/internal/telephony/data/DataConfigManager;->shouldKeepNetworkUpInNonVops(I)Z

    move-result v1

    if-nez v1, :cond_9e

    .line 2332
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->VOPS_NOT_SUPPORTED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 2337
    :cond_9e
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataEvaluation;->containsDisallowedReasons()Z

    move-result v1

    if-eqz v1, :cond_a5

    return-object v0

    .line 2343
    :cond_a5
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataConfigManager;->isIwlanHandoverPolicyEnabled()Z

    move-result v1

    if-eqz v1, :cond_1ba

    .line 2344
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataConfigManager;->getHandoverRules()Ljava/util/List;

    move-result-object v1

    .line 2346
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataNetworkType(I)I

    move-result v3

    if-nez v3, :cond_c1

    .line 2353
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getLastKnownDataNetworkType()I

    move-result v3

    .line 2355
    :cond_c1
    invoke-static {v3}, Lcom/android/internal/telephony/data/DataUtils;->networkTypeToAccessNetworkType(I)I

    move-result v3

    .line 2357
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    const/4 v5, 0x1

    invoke-virtual {v4, v2, v5}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v4

    if-eqz v4, :cond_db

    .line 2359
    invoke-virtual {v4}, Landroid/telephony/NetworkRegistrationInfo;->isInService()Z

    move-result v4

    if-eqz v4, :cond_db

    .line 2363
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {v4}, Landroid/telephony/ServiceState;->getDataRoamingFromRegistration()Z

    move-result v4

    goto :goto_df

    .line 2364
    :cond_db
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getLastKnownRoamingState()Z

    move-result v4

    .line 2366
    :goto_df
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v5

    invoke-static {v5}, Lcom/android/internal/telephony/data/DataUtils;->getTargetTransport(I)I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataNetworkType(I)I

    move-result v5

    .line 2365
    invoke-static {v5}, Lcom/android/internal/telephony/data/DataUtils;->networkTypeToAccessNetworkType(I)I

    move-result v5

    .line 2367
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p1

    .line 2368
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "evaluateDataNetworkHandover: source="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2369
    invoke-static {v3}, Landroid/telephony/AccessNetworkConstants$AccessNetworkType;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", target="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2370
    invoke-static {v5}, Landroid/telephony/AccessNetworkConstants$AccessNetworkType;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", roaming="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, ", ServiceState="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", capabilities="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 2368
    invoke-direct {p0, v6}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 2376
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_135
    :goto_135
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1b4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/internal/telephony/data/DataNetworkController$HandoverRule;

    .line 2378
    iget-boolean v7, v6, Lcom/android/internal/telephony/data/DataNetworkController$HandoverRule;->isOnlyForRoaming:Z

    if-eqz v7, :cond_148

    if-nez v4, :cond_148

    goto :goto_135

    .line 2384
    :cond_148
    iget-object v7, v6, Lcom/android/internal/telephony/data/DataNetworkController$HandoverRule;->sourceAccessNetworks:Ljava/util/Set;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_135

    iget-object v7, v6, Lcom/android/internal/telephony/data/DataNetworkController$HandoverRule;->targetAccessNetworks:Ljava/util/Set;

    .line 2385
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_135

    .line 2389
    iget-object v7, v6, Lcom/android/internal/telephony/data/DataNetworkController$HandoverRule;->networkCapabilities:Ljava/util/Set;

    invoke-interface {v7}, Ljava/util/Set;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_17c

    iget-object v7, v6, Lcom/android/internal/telephony/data/DataNetworkController$HandoverRule;->networkCapabilities:Ljava/util/Set;

    .line 2390
    invoke-interface {v7}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v7

    .line 2391
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda56;

    invoke-direct {v8, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda56;-><init>(Landroid/net/NetworkCapabilities;)V

    invoke-interface {v7, v8}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v7

    if-eqz v7, :cond_135

    .line 2392
    :cond_17c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "evaluateDataNetworkHandover: Matched "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 2393
    iget p1, v6, Lcom/android/internal/telephony/data/DataNetworkController$HandoverRule;->type:I

    if-ne p1, v2, :cond_19a

    .line 2394
    sget-object p1, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->NOT_ALLOWED_BY_POLICY:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    goto :goto_19f

    .line 2397
    :cond_19a
    sget-object p1, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->NORMAL:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    .line 2399
    :goto_19f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "evaluateDataNetworkHandover: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-object v0

    .line 2404
    :cond_1b4
    const-string p1, "evaluateDataNetworkHandover: Did not find matching rule."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    goto :goto_1bf

    .line 2406
    :cond_1ba
    const-string p1, "evaluateDataNetworkHandover: IWLAN handover policy not enabled."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 2410
    :goto_1bf
    sget-object p0, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->NORMAL:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    return-object v0
.end method

.method private blacklist evaluatePendingImsDeregDataNetworks()V
    .registers 5

    .line 4219
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPendingImsDeregDataNetworks:Ljava/util/Map;

    .line 4220
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 4221
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6a

    .line 4222
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 4223
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/DataNetwork;

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->isSafeToTearDown(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result v2

    if-eqz v2, :cond_4c

    .line 4225
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "evaluatePendingImsDeregDataNetworks: Safe to tear down data network "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4226
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " now."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4225
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 4227
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 4228
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_a

    .line 4230
    :cond_4c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Still not safe to tear down "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    goto :goto_a

    :cond_6a
    return-void
.end method

.method private blacklist findCompatibleDataNetworkAndAttach(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Z
    .registers 7
    .param p1    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1409
    invoke-virtual {p1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 1411
    :cond_8
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_56

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/DataNetwork;

    .line 1412
    invoke-virtual {p1}, Ljava/util/LinkedList;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda12;

    invoke-direct {v4, v2}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda12;-><init>(Lcom/android/internal/telephony/data/DataNetwork;)V

    .line 1413
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 1415
    invoke-interface {v3}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v3

    const/4 v4, 0x0

    .line 1416
    invoke-virtual {v3, v4}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    if-eqz v3, :cond_35

    goto :goto_e

    .line 1425
    :cond_35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Found a compatible data network "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ". Attaching "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->logv(Ljava/lang/String;)V

    .line 1427
    invoke-virtual {v2, p1}, Lcom/android/internal/telephony/data/DataNetwork;->attachNetworkRequests(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Z

    move-result p0

    return p0

    :cond_56
    return v1
.end method

.method private blacklist findCompatibleDataNetworkAndAttach(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 3
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1389
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-direct {v0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;-><init>(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->findCompatibleDataNetworkAndAttach(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Z

    move-result p0

    return p0
.end method

.method private blacklist findSatisfiableNetworkRequests(Landroid/telephony/data/DataProfile;)Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
    .registers 4
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2840
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda29;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda29;-><init>()V

    .line 2841
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda30;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda30;-><init>(Landroid/telephony/data/DataProfile;)V

    .line 2843
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 2844
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method private blacklist getDataUsage()J
    .registers 8

    .line 1861
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1862
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/app/usage/NetworkStatsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/app/usage/NetworkStatsManager;

    if-eqz v1, :cond_45

    .line 1865
    new-instance v0, Landroid/net/NetworkTemplate$Builder;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Landroid/net/NetworkTemplate$Builder;-><init>(I)V

    .line 1867
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {p0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getSubscriberId()Ljava/lang/String;

    move-result-object p0

    .line 1869
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_45

    .line 1870
    invoke-static {p0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/NetworkTemplate$Builder;->setSubscriberIds(Ljava/util/Set;)Landroid/net/NetworkTemplate$Builder;

    .line 1872
    invoke-virtual {v0, v2}, Landroid/net/NetworkTemplate$Builder;->setMeteredness(I)Landroid/net/NetworkTemplate$Builder;

    .line 1873
    invoke-virtual {v0}, Landroid/net/NetworkTemplate$Builder;->build()Landroid/net/NetworkTemplate;

    move-result-object v2

    const-wide/16 v3, 0x0

    .line 1875
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual/range {v1 .. v6}, Landroid/app/usage/NetworkStatsManager;->querySummaryForDevice(Landroid/net/NetworkTemplate;JJ)Landroid/app/usage/NetworkStats$Bucket;

    move-result-object p0

    .line 1876
    invoke-virtual {p0}, Landroid/app/usage/NetworkStats$Bucket;->getRxBytes()J

    move-result-wide v0

    invoke-virtual {p0}, Landroid/app/usage/NetworkStats$Bucket;->getTxBytes()J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0

    :cond_45
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private blacklist getGroupedUnsatisfiedNetworkRequests()Ljava/util/List;
    .registers 5
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;",
            ">;"
        }
    .end annotation

    .line 1888
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;-><init>()V

    .line 1889
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 1890
    invoke-virtual {v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getState()I

    move-result v3

    if-nez v3, :cond_b

    .line 1891
    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->add(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    goto :goto_b

    .line 1894
    :cond_21
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-static {v0, p0}, Lcom/android/internal/telephony/data/DataUtils;->getGroupedNetworkRequestList(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;Lcom/android/internal/telephony/flags/FeatureFlags;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static blacklist getTearDownReason(Lcom/android/internal/telephony/data/DataEvaluation;)I
    .registers 3
    .param p0    # Lcom/android/internal/telephony/data/DataEvaluation;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2423
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataEvaluation;->containsDisallowedReasons()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_66

    .line 2424
    sget-object v0, Lcom/android/internal/telephony/data/DataNetworkController$14;->$SwitchMap$com$android$internal$telephony$data$DataEvaluation$DataDisallowedReason:[I

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataEvaluation;->getDataDisallowedReasons()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_68

    goto :goto_66

    :pswitch_1d
    const/16 p0, 0x20

    return p0

    :pswitch_20
    const/16 p0, 0x1f

    return p0

    :pswitch_23
    const/16 p0, 0xd

    return p0

    :pswitch_26
    const/16 p0, 0x1d

    return p0

    :pswitch_29
    const/16 p0, 0x10

    return p0

    :pswitch_2c
    const/16 p0, 0x1c

    return p0

    :pswitch_2f
    const/16 p0, 0x1b

    return p0

    :pswitch_32
    const/16 p0, 0x1a

    return p0

    :pswitch_35
    const/16 p0, 0x19

    return p0

    :pswitch_38
    const/16 p0, 0x18

    return p0

    :pswitch_3b
    const/16 p0, 0x17

    return p0

    :pswitch_3e
    const/16 p0, 0x16

    return p0

    :pswitch_41
    const/4 p0, 0x6

    return p0

    :pswitch_43
    const/16 p0, 0x15

    return p0

    :pswitch_46
    const/16 p0, 0xa

    return p0

    :pswitch_49
    const/16 p0, 0xb

    return p0

    :pswitch_4c
    const/16 p0, 0x14

    return p0

    :pswitch_4f
    const/4 p0, 0x3

    return p0

    :pswitch_51
    const/16 p0, 0x9

    return p0

    :pswitch_54
    const/16 p0, 0x8

    return p0

    :pswitch_57
    const/4 p0, 0x2

    return p0

    :pswitch_59
    const/16 p0, 0x13

    return p0

    :pswitch_5c
    const/16 p0, 0x12

    return p0

    :pswitch_5f
    const/16 p0, 0x11

    return p0

    :pswitch_62
    const/4 p0, 0x7

    return p0

    :pswitch_64
    const/4 p0, 0x4

    return p0

    :cond_66
    :goto_66
    return v1

    nop

    :pswitch_data_68
    .packed-switch 0x1
        :pswitch_64
        :pswitch_62
        :pswitch_5f
        :pswitch_5c
        :pswitch_59
        :pswitch_57
        :pswitch_54
        :pswitch_51
        :pswitch_4f
        :pswitch_4c
        :pswitch_49
        :pswitch_46
        :pswitch_43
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
    .end packed-switch
.end method

.method private blacklist hasCalling()Z
    .registers 2

    .line 475
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-static {v0}, Lcom/android/internal/telephony/TelephonyCapabilities;->minimalTelephonyCdmCheck(Lcom/android/internal/telephony/flags/FeatureFlags;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x1

    return p0

    .line 476
    :cond_a
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.telephony.calling"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private blacklist hasCapabilityExemptsFromSinglePdnRule([I)Z
    .registers 3

    .line 1482
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 1483
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->getCapabilitiesExemptFromSingleDataNetwork()Ljava/util/Set;

    move-result-object p0

    .line 1484
    invoke-static {p1}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p1

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda50;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda50;-><init>(Ljava/util/Set;)V

    invoke-interface {p1, v0}, Ljava/util/stream/IntStream;->anyMatch(Ljava/util/function/IntPredicate;)Z

    move-result p0

    return p0
.end method

.method private blacklist isDataDormant()Z
    .registers 3

    .line 2502
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda34;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda34;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    .line 2505
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda35;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda35;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->noneMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    if-eqz p0, :cond_24

    const/4 p0, 0x1

    goto :goto_25

    :cond_24
    const/4 p0, 0x0

    :goto_25
    return p0
.end method

.method private blacklist isEsimBootStrapMaxDataLimitReached()Z
    .registers 9

    .line 1836
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 1837
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getEsimBootStrapMaxDataLimitBytes()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    const/4 v5, 0x0

    if-gez v4, :cond_e

    return v5

    .line 1843
    :cond_e
    iget-wide v6, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mBootStrapSimTotalDataUsageBytes:J

    cmp-long v4, v6, v0

    if-gez v4, :cond_49

    iget-wide v6, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mBootstrapSimLastDataUsageQueryTime:J

    cmp-long v2, v6, v2

    if-eqz v2, :cond_27

    .line 1845
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v6, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mBootstrapSimLastDataUsageQueryTime:J

    sub-long/2addr v2, v6

    sget-wide v6, Lcom/android/internal/telephony/data/DataNetworkController;->GUARD_TIMER_INTERVAL_TO_QUERY_DATA_USAGE_API_STATS_MILLIS:J

    cmp-long v2, v2, v6

    if-lez v2, :cond_49

    .line 1847
    :cond_27
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataUsage()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mBootStrapSimTotalDataUsageBytes:J

    .line 1848
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "current bootstrap sim data usage: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mBootStrapSimTotalDataUsageBytes:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 1849
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mBootstrapSimLastDataUsageQueryTime:J

    .line 1851
    :cond_49
    iget-wide v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mBootStrapSimTotalDataUsageBytes:J

    cmp-long p0, v2, v0

    if-ltz p0, :cond_50

    const/4 v5, 0x1

    :cond_50
    return v5
.end method

.method private blacklist isImsGracefulTearDownSupported()Z
    .registers 5

    .line 4269
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->getImsDeregistrationDelay()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private blacklist isLegacyCs(I)Z
    .registers 3

    .line 1460
    invoke-static {p1}, Lcom/android/internal/telephony/data/DataUtils;->networkTypeToAccessNetworkType(I)I

    move-result p0

    const/4 p1, 0x1

    if-eq p0, p1, :cond_f

    const/4 v0, 0x2

    if-eq p0, v0, :cond_f

    const/4 v0, 0x4

    if-ne p0, v0, :cond_e

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :cond_f
    :goto_f
    return p1
.end method

.method private blacklist isMtkImsDataSupport()Z
    .registers 2

    .line 4577
    const-string p0, "ro.vendor.mtk_telephony_add_on_policy"

    const-string v0, "0"

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1f

    const-string p0, "ro.mtk.ims.data.feature_support"

    .line 4578
    invoke-static {p0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    :goto_20
    return p0
.end method

.method private blacklist isOnlySingleDataNetworkAllowed(I)Z
    .registers 3

    const/4 v0, 0x2

    if-ne p1, v0, :cond_5

    const/4 p0, 0x0

    return p0

    .line 1472
    :cond_5
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getNetworkTypesOnlySupportSingleDataNetwork()Ljava/util/List;

    move-result-object v0

    .line 1473
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataNetworkType(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private blacklist isSafeToTearDown(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 7
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/16 v0, 0xa

    .line 4244
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataNetwork;->hasNetworkCapabilityInNetworkRequests(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    .line 4249
    :cond_a
    sget-object v0, Lcom/android/internal/telephony/data/DataNetworkController;->SUPPORTED_IMS_FEATURES:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 4250
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsFeaturePackageName:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_10

    .line 4252
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getAttachedNetworkRequestList()Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object v4

    .line 4253
    invoke-virtual {v4, v3}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->hasNetworkRequestsFromPackage(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 4254
    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mRegisteredImsFeatures:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    const/4 p0, 0x0

    return p0

    :cond_3e
    return v1
.end method

.method private blacklist isValidRestrictedRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 7
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2237
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->satelliteInternet()Z

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x1d

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-nez v0, :cond_1c

    .line 2238
    invoke-virtual {p1, v3}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result p0

    if-nez p0, :cond_1a

    .line 2239
    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result p0

    if-nez p0, :cond_1a

    goto :goto_1b

    :cond_1a
    move v1, v4

    :goto_1b
    return v1

    .line 2243
    :cond_1c
    invoke-virtual {p1, v3}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v0

    if-nez v0, :cond_42

    .line 2244
    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v0

    if-nez v0, :cond_42

    .line 2245
    invoke-virtual {p1, v4}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_2f

    goto :goto_42

    .line 2250
    :cond_2f
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {p0}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result p0

    if-eqz p0, :cond_41

    const/16 p0, 0xc

    .line 2251
    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result p0

    if-nez p0, :cond_40

    goto :goto_41

    :cond_40
    move v1, v4

    :cond_41
    :goto_41
    return v1

    :cond_42
    :goto_42
    return v4
.end method

.method private synthetic blacklist lambda$evaluateDataNetwork$10(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 2006
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->hasCapabilityExemptsFromSinglePdnRule([I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static synthetic blacklist lambda$evaluateDataNetwork$11(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 2007
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getPriority()I

    move-result p1

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->getPriority()I

    move-result p0

    if-le p1, p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private synthetic blacklist lambda$evaluateDataNetwork$9(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 3

    .line 2002
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result p1

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    .line 2004
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getApnTypeNetworkCapability()I

    move-result p2

    .line 2003
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getPreferredTransportByNetworkCapability(I)I

    move-result p0

    if-ne p1, p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private static synthetic blacklist lambda$evaluateDataNetworkHandover$12(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    const/16 v0, 0x21

    .line 2325
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result p0

    return p0
.end method

.method private synthetic blacklist lambda$evaluateNetworkRequest$8(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 1719
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/NetworkCapabilities;->getCapabilities()[I

    move-result-object p1

    .line 1718
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->hasCapabilityExemptsFromSinglePdnRule([I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static synthetic blacklist lambda$findCompatibleDataNetworkAndAttach$4(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 1414
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p0

    .line 1413
    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->canBeSatisfiedBy(Landroid/net/NetworkCapabilities;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static synthetic blacklist lambda$findSatisfiableNetworkRequests$19(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 1

    .line 2841
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getState()I

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method private static synthetic blacklist lambda$findSatisfiableNetworkRequests$20(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 2843
    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->canBeSatisfiedBy(Landroid/telephony/data/DataProfile;)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$getDataNetworkByInterface$16(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 2587
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isDisconnecting()Z

    move-result v0

    if-nez v0, :cond_e

    .line 2588
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isDisconnected()Z

    move-result p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private static synthetic blacklist lambda$getDataNetworkByInterface$17(Ljava/lang/String;Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 2590
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getLinkProperties()Landroid/net/LinkProperties;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    .line 2589
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$getInternetEvaluation$5(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 1521
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p1

    .line 1520
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->canBeSatisfiedBy(Landroid/net/NetworkCapabilities;)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$handleMessage$0(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    const/4 v0, 0x0

    .line 1224
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;->onAnyDataNetworkExistingChanged(Z)V

    return-void
.end method

.method private static synthetic blacklist lambda$handleMessage$1(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 1254
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda26;-><init>(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    .line 1253
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$handleMessage$2(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 1274
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda26;-><init>(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    .line 1273
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$handleMessage$3(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 1288
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda26;-><init>(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    .line 1287
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$isDataDormant$13(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 2503
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->getLinkStatus()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_8

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private static synthetic blacklist lambda$isDataDormant$14(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 2506
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->getLinkStatus()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    return p0
.end method

.method private static synthetic blacklist lambda$isInternetUnmetered$6(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 1548
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isConnecting()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isDisconnected()Z

    move-result p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private static synthetic blacklist lambda$isInternetUnmetered$7(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 3

    .line 1550
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/16 v1, 0xb

    .line 1551
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 1552
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p0

    const/16 v0, 0x19

    .line 1553
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    :goto_1c
    return p0
.end method

.method private static synthetic blacklist lambda$onDataNetworkConnected$26(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 3

    .line 3145
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v0

    .line 3146
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object p1

    .line 3145
    invoke-virtual {p0, v0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;->onDataNetworkConnected(ILandroid/telephony/data/DataProfile;)V

    return-void
.end method

.method private static synthetic blacklist lambda$onDataNetworkConnected$27(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 3

    .line 3144
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda71;

    invoke-direct {v0, p1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda71;-><init>(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;Lcom/android/internal/telephony/data/DataNetwork;)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic blacklist lambda$onDataNetworkDisconnected$33(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 3420
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAnyDataNetworkExisting:Z

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;->onAnyDataNetworkExistingChanged(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$onDataNetworkDisconnected$34(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 3

    .line 3419
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda61;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda61;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$onDataNetworkDisconnected$35(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 3

    .line 3425
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/4 v1, 0x4

    .line 3426
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isConnected()Z

    move-result p0

    if-eqz p0, :cond_13

    const/4 p0, 0x1

    goto :goto_14

    :cond_13
    const/4 p0, 0x0

    :goto_14
    return p0
.end method

.method private static synthetic blacklist lambda$onDataNetworkDisconnected$36(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    const/4 v0, 0x0

    .line 3434
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;->onAnyDataNetworkExistingChanged(Z)V

    return-void
.end method

.method private static synthetic blacklist lambda$onDataNetworkDisconnected$37(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 3433
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda69;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda69;-><init>(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic blacklist lambda$onDataNetworkSetupFailed$23(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 3028
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAnyDataNetworkExisting:Z

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;->onAnyDataNetworkExistingChanged(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$onDataNetworkSetupFailed$24(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 3

    .line 3027
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda62;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda62;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic blacklist lambda$onDataNetworkSetupFailed$25(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 3031
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private synthetic blacklist lambda$onDataNetworkSetupRetry$28(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 3181
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static synthetic blacklist lambda$onDataNetworkSetupRetry$29(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Z
    .registers 4

    .line 3190
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->get([I)Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 3193
    :cond_c
    invoke-virtual {p1}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 3195
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getTransportTypes()[I

    move-result-object v0

    array-length v0, v0

    if-eqz v0, :cond_33

    .line 3196
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getTransportTypes()[I

    move-result-object v0

    array-length v0, v0

    if-eqz v0, :cond_33

    .line 3197
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getTransportTypes()[I

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p0

    .line 3198
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda72;

    invoke-direct {v0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda72;-><init>(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    invoke-interface {p0, v0}, Ljava/util/stream/IntStream;->allMatch(Ljava/util/function/IntPredicate;)Z

    move-result p0

    if-eqz p0, :cond_34

    :cond_33
    const/4 v1, 0x1

    :cond_34
    return v1
.end method

.method private static synthetic blacklist lambda$onDataNetworkSetupRetry$30(Ljava/util/List;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 3

    .line 3187
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda63;

    invoke-direct {v0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda63;-><init>(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    .line 3188
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$onDataNetworkValidationStatusChanged$31(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;I)V
    .registers 2

    .line 3356
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;->onInternetDataNetworkValidationStatusChanged(I)V

    return-void
.end method

.method private static synthetic blacklist lambda$onDataNetworkValidationStatusChanged$32(ILcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 3

    .line 3355
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda60;

    invoke-direct {v0, p1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda60;-><init>(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;I)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$onDataServiceBindingChanged$39(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;I)V
    .registers 2

    .line 3603
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;->onDataServiceBound(I)V

    return-void
.end method

.method private static synthetic blacklist lambda$onDataServiceBindingChanged$40(ILcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 3

    .line 3602
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda66;

    invoke-direct {v0, p1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda66;-><init>(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;I)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$onDataStallReestablishInternet$38(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2

    const/16 v0, 0xc

    .line 3568
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetwork;->tearDown(I)V

    return-void
.end method

.method private static synthetic blacklist lambda$onLinkStatusChanged$43(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 3768
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isInternetSupported()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isConnected()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private static synthetic blacklist lambda$onLinkStatusChanged$44(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 3771
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isInternetSupported()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 3772
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->getLinkStatus()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_15

    const/4 p0, 0x1

    goto :goto_16

    :cond_15
    const/4 p0, 0x0

    :goto_16
    return p0
.end method

.method private synthetic blacklist lambda$onLinkStatusChanged$45(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 3782
    iget p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mInternetLinkStatus:I

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;->onPhysicalLinkStatusChanged(I)V

    return-void
.end method

.method private synthetic blacklist lambda$onLinkStatusChanged$46(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 3

    .line 3781
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda70;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda70;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic blacklist lambda$onPcoDataChanged$47(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 3811
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mNrAdvancedCapableByPco:Z

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;->onNrAdvancedCapableByPcoChanged(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$onPcoDataChanged$48(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 3

    .line 3810
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda68;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda68;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$onRemoveNetworkRequest$15(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    .line 2546
    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private synthetic blacklist lambda$onSimStateChanged$41(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 3633
    iget p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSimState:I

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;->onSimStateChanged(I)V

    return-void
.end method

.method private synthetic blacklist lambda$onSimStateChanged$42(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 3

    .line 3632
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda67;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda67;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$onTearDownAllDataNetworks$53(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    const/4 v0, 0x0

    .line 4205
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;->onAnyDataNetworkExistingChanged(Z)V

    return-void
.end method

.method private static synthetic blacklist lambda$onTearDownAllDataNetworks$54(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 4204
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda65;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda65;-><init>(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic blacklist lambda$registerImsStateCallback$18(ILjava/lang/Integer;)Landroid/telephony/ims/ImsStateCallback;
    .registers 4

    .line 2694
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$12;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController$12;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;ILjava/lang/Integer;)V

    return-object v0
.end method

.method private static synthetic blacklist lambda$requestNetworkValidation$55(ILcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 4349
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$requestNetworkValidation$56(Ljava/util/function/Consumer;Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2

    .line 4354
    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/DataNetwork;->requestNetworkValidation(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private synthetic blacklist lambda$setupDataNetwork$21(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 2

    .line 3006
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAnyDataNetworkExisting:Z

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;->onAnyDataNetworkExistingChanged(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$setupDataNetwork$22(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 3

    .line 3005
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda33;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda33;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$updateOverallInternetDataState$49(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 4018
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isInternetSupported()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 4019
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isConnected()Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isHandoverInProgress()Z

    move-result p0

    if-eqz p0, :cond_14

    :cond_12
    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private static synthetic blacklist lambda$updateOverallInternetDataState$50(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 4023
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isConnected()Z

    move-result v0

    if-nez v0, :cond_f

    .line 4024
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetwork;->isHandoverInProgress()Z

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
    return p0
.end method

.method private static synthetic blacklist lambda$updateOverallInternetDataState$51(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;Ljava/util/Set;)V
    .registers 2

    .line 4048
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;->onConnectedInternetDataNetworksChanged(Ljava/util/Set;)V

    return-void
.end method

.method private static synthetic blacklist lambda$updateOverallInternetDataState$52(Ljava/util/Set;Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 3

    .line 4047
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda64;

    invoke-direct {v0, p1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda64;-><init>(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;Ljava/util/Set;)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4368
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mLogTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4376
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mLogTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist logv(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 0
    return-void
.end method

.method private blacklist onAddNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1316
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mLastImsOperationIsRelease:Z

    if-eqz v0, :cond_42

    const/4 v0, 0x0

    .line 1317
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mLastImsOperationIsRelease:Z

    .line 1318
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mLastReleasedImsRequestCapabilities:[I

    .line 1319
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object v1

    .line 1318
    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v0

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsThrottleCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 1320
    invoke-virtual {v0}, Lcom/android/internal/telephony/SlidingWindowEventCounter;->addOccurrence()Z

    move-result v0

    if-eqz v0, :cond_42

    .line 1321
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getNativeNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " requested with same capabilities "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsThrottleCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 1323
    invoke-virtual {v1}, Lcom/android/internal/telephony/SlidingWindowEventCounter;->getFrequencyString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ead6f8db-d2f2-4ed3-8da5-1d8560fe7daf"

    .line 1321
    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->reportAnomaly(Ljava/lang/String;Ljava/lang/String;)V

    .line 1327
    :cond_42
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->add(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result v0

    if-nez v0, :cond_5f

    .line 1328
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAddNetworkRequest: Duplicate network request. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->loge(Ljava/lang/String;)V

    return-void

    .line 1331
    :cond_5f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAddNetworkRequest: added "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 1332
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onSatisfyNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    return-void
.end method

.method private blacklist onAttachNetworkRequestsFailed(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)V
    .registers 5
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3540
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to attach "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " to "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist onCarrierConfigUpdated()V
    .registers 3

    .line 2774
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCarrierConfigUpdated: config is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2775
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataConfigManager;->isConfigCarrierSpecific()Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v1, ""

    goto :goto_17

    :cond_15
    const-string v1, "not "

    :goto_17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "carrier specific. mSimState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSimState:I

    .line 2777
    invoke-static {v1}, Landroid/telephony/TelephonyManager;->simStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2774
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 2778
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->updateNetworkRequestsPriority()V

    .line 2779
    sget-object v0, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->DATA_CONFIG_CHANGED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->onReevaluateUnsatisfiedNetworkRequests(Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)V

    return-void
.end method

.method private blacklist onDataNetworkConnected(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3142
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDataNetworkConnected: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    .line 3144
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda59;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda59;-><init>(Lcom/android/internal/telephony/data/DataNetwork;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 3148
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPreviousConnectedDataNetworkList:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 3150
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPreviousConnectedDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa

    if-le v0, v1, :cond_33

    .line 3151
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPreviousConnectedDataNetworkList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 3154
    :cond_33
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->isInternetSupported()Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->updateOverallInternetDataState()V

    .line 3156
    :cond_3c
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p1

    if-eqz p1, :cond_69

    .line 3158
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "IMS data state changed from "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsDataNetworkState:I

    .line 3159
    invoke-static {v0}, Lcom/android/internal/telephony/util/TelephonyUtils;->dataStateToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " to CONNECTED."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3158
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    const/4 p1, 0x2

    .line 3160
    iput p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsDataNetworkState:I

    .line 3163
    :cond_69
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->isEsimBootStrapProvisioningActivated()Z

    move-result p1

    if-eqz p1, :cond_80

    const/16 p1, 0x10

    .line 3164
    sget-object v0, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->CHECK_DATA_USAGE:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 3166
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getReevaluateBootstrapSimDataUsageMillis()J

    move-result-wide v0

    .line 3164
    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_80
    return-void
.end method

.method private blacklist onDataNetworkDisconnected(Lcom/android/internal/telephony/data/DataNetwork;II)V
    .registers 7
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3389
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDataNetworkDisconnected: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", cause="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3390
    invoke-static {p2}, Landroid/telephony/DataFailCause;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "), tearDownReason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3391
    invoke-static {p3}, Lcom/android/internal/telephony/data/DataNetwork;->tearDownReasonToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3389
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    .line 3394
    invoke-static {}, Lcom/ape/smartlab/tracker/SmartLabEvent;->isSupport()Z

    move-result v0

    if-eqz v0, :cond_75

    .line 3395
    new-instance v0, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v1, 0x2fec1104

    invoke-direct {v0, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 3396
    const-string v1, "data"

    const-string v2, "onDataNetworkDisconnected"

    invoke-virtual {v0, v1, v2}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3397
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/data/DataProfile;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dataProfile"

    invoke-virtual {v0, v2, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3398
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/data/ApnSetting;->getApnName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "APN"

    invoke-virtual {v0, v2, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3399
    const-string v1, "cause"

    invoke-virtual {v0, v1, p2}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3400
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 3404
    :cond_75
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 3405
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPendingImsDeregDataNetworks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3406
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->cancelPendingHandoverRetry(Lcom/android/internal/telephony/data/DataNetwork;)V

    .line 3407
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->isInternetSupported()Z

    move-result v0

    if-eqz v0, :cond_8d

    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->updateOverallInternetDataState()V

    .line 3409
    :cond_8d
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_ba

    .line 3411
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "IMS data state changed from "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsDataNetworkState:I

    .line 3412
    invoke-static {v2}, Lcom/android/internal/telephony/util/TelephonyUtils;->dataStateToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " to DISCONNECTED."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3411
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    .line 3413
    iput v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsDataNetworkState:I

    .line 3416
    :cond_ba
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAnyDataNetworkExisting:Z

    if-eqz v0, :cond_d7

    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d7

    .line 3417
    const-string v0, "All data networks disconnected now."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3418
    iput-boolean v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAnyDataNetworkExisting:Z

    .line 3419
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda36;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 3423
    :cond_d7
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->isMtkImsDataSupport()Z

    move-result v0

    if-eqz v0, :cond_13a

    .line 3424
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda37;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda37;-><init>()V

    .line 3425
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    .line 3427
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_120

    .line 3428
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "data network exist "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAnyDataNetworkExisting:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " has ims "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mDataNetworkList.size "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    .line 3429
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3428
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    :cond_120
    if-eqz v0, :cond_13a

    .line 3431
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_13a

    .line 3432
    const-string v0, "all data disconnect except ims, power off radio immediately"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3433
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda38;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda38;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    :cond_13a
    const/16 v0, 0xe

    if-ne p3, v0, :cond_141

    const-wide/16 p1, 0x0

    goto :goto_145

    .line 3441
    :cond_141
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->getRetrySetupAfterDisconnect(Lcom/android/internal/telephony/data/DataNetwork;I)J

    move-result-wide p1

    :goto_145
    const/4 p3, 0x5

    .line 3445
    sget-object v0, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->RETRY_AFTER_DISCONNECTED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, p3, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p3

    invoke-virtual {p0, p3, p1, p2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method private blacklist onDataNetworkHandoverFailed(Lcom/android/internal/telephony/data/DataNetwork;IJI)V
    .registers 13
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3484
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Handover failed. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", cause="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Landroid/telephony/DataFailCause;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", retryDelayMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "ms, handoverFailureMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3486
    invoke-static {p5}, Landroid/telephony/data/DataCallResponse;->failureModeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3484
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    const/16 v0, 0x10

    .line 3489
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->DATA_HANDOVER:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 3492
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getAttachedNetworkRequestList()Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_63

    .line 3493
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "onDataNetworkHandoverFailed: No network requests attached to "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ". No need to retry since the network will be torn down soon."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void

    :cond_63
    const/4 v0, 0x1

    if-eq p5, v0, :cond_c4

    if-nez p5, :cond_6d

    const/16 v0, 0x8cb

    if-ne p2, v0, :cond_6d

    goto :goto_c4

    :cond_6d
    const/4 v0, 0x3

    if-eq p5, v0, :cond_79

    if-nez p5, :cond_73

    goto :goto_79

    .line 3528
    :cond_73
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/data/DataRetryManager;->evaluateDataHandoverRetry(Lcom/android/internal/telephony/data/DataNetwork;IJ)V

    goto :goto_d4

    .line 3511
    :cond_79
    :goto_79
    iget-object p5, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    .line 3513
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getApnTypeNetworkCapability()I

    move-result v0

    .line 3512
    invoke-virtual {p5, v0}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getPreferredTransportByNetworkCapability(I)I

    move-result p5

    .line 3514
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v0

    if-ne v0, p5, :cond_a7

    .line 3515
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "onDataNetworkHandoverFailed: Already on preferred transport "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3516
    invoke-static {p5}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ". No further actions needed."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3515
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void

    .line 3521
    :cond_a7
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result p5

    invoke-static {p5}, Lcom/android/internal/telephony/data/DataUtils;->getTargetTransport(I)I

    move-result v2

    .line 3522
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v1

    .line 3523
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getAttachedNetworkRequestList()Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object v3

    move v4, p2

    move-wide v5, p3

    .line 3522
    invoke-virtual/range {v0 .. v6}, Lcom/android/internal/telephony/data/DataRetryManager;->evaluateDataSetupRetry(Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V

    const/16 p2, 0xd

    .line 3526
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->tearDownGracefully(Lcom/android/internal/telephony/data/DataNetwork;I)V

    goto :goto_d4

    .line 3506
    :cond_c4
    :goto_c4
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getApnTypeNetworkCapability()I

    move-result p1

    const/4 p2, 0x0

    const/16 p3, 0x15

    .line 3505
    invoke-virtual {p0, p3, p1, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    sget-wide p2, Lcom/android/internal/telephony/data/DataNetworkController;->REEVALUATE_PREFERRED_TRANSPORT_DELAY_MILLIS:J

    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :goto_d4
    return-void
.end method

.method private blacklist onDataNetworkHandoverRetry(Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)V
    .registers 7
    .param p1    # Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3254
    iget-object v0, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;->dataNetwork:Lcom/android/internal/telephony/data/DataNetwork;

    .line 3255
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x4

    const-string v3, "onDataNetworkHandoverRetry: "

    if-nez v1, :cond_28

    .line 3256
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " no longer exists."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3257
    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    return-void

    .line 3261
    :cond_28
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetwork;->isConnected()Z

    move-result v1

    if-nez v1, :cond_49

    .line 3262
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " is not in the right state."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3263
    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    return-void

    .line 3267
    :cond_49
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    .line 3268
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetwork;->getApnTypeNetworkCapability()I

    move-result v4

    .line 3267
    invoke-virtual {v1, v4}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getPreferredTransportByNetworkCapability(I)I

    move-result v1

    .line 3269
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v4

    if-ne v4, v1, :cond_80

    .line 3270
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " is already on the preferred transport "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3271
    invoke-static {v1}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3270
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3273
    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    return-void

    .line 3277
    :cond_80
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onDataNetworkHandoverRetry: Start handover "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3278
    invoke-static {v1}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3277
    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    .line 3280
    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->tryHandoverDataNetwork(Lcom/android/internal/telephony/data/DataNetwork;ILcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)V

    return-void
.end method

.method private blacklist onDataNetworkHandoverRetryStopped(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 5
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3289
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    .line 3291
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getApnTypeNetworkCapability()I

    move-result v1

    .line 3290
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getPreferredTransportByNetworkCapability(I)I

    move-result v0

    .line 3292
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v1

    if-ne v1, v0, :cond_31

    .line 3293
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDataNetworkHandoverRetryStopped: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is already on the preferred transport "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3295
    invoke-static {v0}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3293
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void

    .line 3299
    :cond_31
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->shouldDelayImsTearDownDueToInCall()Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 3300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDataNetworkHandoverRetryStopped: Delay IMS tear down until call ends. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void

    :cond_4c
    const/16 v0, 0xd

    .line 3305
    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->tearDownGracefully(Lcom/android/internal/telephony/data/DataNetwork;I)V

    return-void
.end method

.method private blacklist onDataNetworkHandoverSucceeded(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3455
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Handover successfully. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3456
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v1

    invoke-static {v1}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3455
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    .line 3461
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getApnTypeNetworkCapability()I

    move-result p1

    const/4 v0, 0x0

    const/16 v1, 0x15

    .line 3460
    invoke-virtual {p0, v1, p1, v0}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    const/16 p1, 0x10

    .line 3465
    sget-object v0, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->DATA_HANDOVER:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private blacklist onDataNetworkSetupFailed(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V
    .registers 13
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3021
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDataNetworkSetupDataFailed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", cause="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3022
    invoke-static {p3}, Landroid/telephony/DataFailCause;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", retryDelayMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "ms."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3021
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    .line 3023
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 3024
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v0

    invoke-direct {p0, v0, p3}, Lcom/android/internal/telephony/data/DataNetworkController;->trackSetupDataCallFailure(II)V

    .line 3025
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAnyDataNetworkExisting:Z

    if-eqz v0, :cond_52

    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_52

    const/4 v0, 0x0

    .line 3026
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAnyDataNetworkExisting:Z

    .line 3027
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda51;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda51;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 3031
    :cond_52
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda52;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda52;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-virtual {p2, v0}, Ljava/util/LinkedList;->removeIf(Ljava/util/function/Predicate;)Z

    .line 3032
    invoke-virtual {p2}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_66

    .line 3033
    const-string p1, "onDataNetworkSetupFailed: All requests have been released. Will not evaluate retry."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void

    .line 3039
    :cond_66
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v1

    .line 3040
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v2

    move-object v3, p2

    move v4, p3

    move-wide v5, p4

    .line 3039
    invoke-virtual/range {v0 .. v6}, Lcom/android/internal/telephony/data/DataRetryManager;->evaluateDataSetupRetry(Landroid/telephony/data/DataProfile;ILcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V

    .line 3043
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataConfigManager;->isTelcelCCSupport()Z

    move-result p1

    if-eqz p1, :cond_81

    .line 3044
    invoke-direct {p0, p3}, Lcom/android/internal/telephony/data/DataNetworkController;->displayPopup(I)V

    :cond_81
    return-void
.end method

.method private blacklist onDataNetworkSetupRetry(Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;)V
    .registers 7
    .param p1    # Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3179
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    iget-object v1, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->networkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;-><init>(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)V

    .line 3181
    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda43;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda43;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->removeIf(Ljava/util/function/Predicate;)Z

    .line 3184
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_30

    .line 3185
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->getGroupedUnsatisfiedNetworkRequests()Ljava/util/List;

    move-result-object v1

    .line 3186
    iget-object v2, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->networkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda44;

    invoke-direct {v3, v1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda44;-><init>(Ljava/util/List;)V

    .line 3187
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 3200
    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda45;

    invoke-direct {v2, v0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda45;-><init>(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 3202
    :cond_30
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x4

    if-eqz v1, :cond_40

    .line 3203
    const-string v0, "onDataNetworkSetupRetry: Request list is empty. Abort retry."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->loge(Ljava/lang/String;)V

    .line 3204
    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    return-void

    .line 3207
    :cond_40
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onDataNetworkSetupRetry: Request list:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 3208
    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 3210
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getApnTypeNetworkCapability()I

    move-result v1

    .line 3211
    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    invoke-virtual {v3, v1}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getPreferredTransportByNetworkCapability(I)I

    move-result v1

    .line 3213
    iget v3, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->transport:I

    if-eq v1, v3, :cond_ad

    .line 3214
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot re-satisfy "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " on "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->transport:I

    .line 3215
    invoke-static {v0}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". The preferred transport has switched to "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3217
    invoke-static {v1}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3214
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3222
    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    const/4 p1, 0x5

    .line 3223
    sget-object v0, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->PREFERRED_TRANSPORT_CHANGED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    .line 3228
    :cond_ad
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->DATA_RETRY:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->evaluateNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)Lcom/android/internal/telephony/data/DataEvaluation;

    move-result-object v0

    .line 3230
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataEvaluation;->containsDisallowedReasons()Z

    move-result v1

    const/4 v2, 0x2

    if-nez v1, :cond_d5

    .line 3231
    iget-object v1, p1, Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;->dataProfile:Landroid/telephony/data/DataProfile;

    if-nez v1, :cond_c2

    .line 3233
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataEvaluation;->getCandidateDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v1

    :cond_c2
    if-eqz v1, :cond_cc

    .line 3237
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataEvaluation;->getDataAllowedReason()Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    move-result-object v0

    .line 3236
    invoke-direct {p0, v1, p1, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->setupDataNetwork(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    goto :goto_d8

    .line 3239
    :cond_cc
    const-string v0, "onDataNetworkSetupRetry: Not able to find a suitable data profile to retry."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->loge(Ljava/lang/String;)V

    .line 3240
    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    goto :goto_d8

    .line 3243
    :cond_d5
    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    :goto_d8
    return-void
.end method

.method private blacklist onDataNetworkSuspendedStateChanged(Lcom/android/internal/telephony/data/DataNetwork;Z)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3368
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->isInternetSupported()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->updateOverallInternetDataState()V

    .line 3370
    :cond_9
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p1

    if-eqz p1, :cond_44

    .line 3372
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "IMS data state changed from "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsDataNetworkState:I

    .line 3373
    invoke-static {v0}, Lcom/android/internal/telephony/util/TelephonyUtils;->dataStateToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " to "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_31

    .line 3374
    const-string v0, "SUSPENDED"

    goto :goto_33

    :cond_31
    const-string v0, "CONNECTED"

    :goto_33
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3372
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    if-eqz p2, :cond_41

    const/4 p1, 0x3

    goto :goto_42

    :cond_41
    const/4 p1, 0x2

    .line 3376
    :goto_42
    iput p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsDataNetworkState:I

    :cond_44
    return-void
.end method

.method private blacklist onDataNetworkValidationStatusChanged(Lcom/android/internal/telephony/data/DataNetwork;ILandroid/net/Uri;)V
    .registers 7
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/net/Uri;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 3321
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDataNetworkValidationStatusChanged: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", validation status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3322
    invoke-static {p2}, Lcom/android/internal/telephony/data/DataUtils;->validationStatusToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_2d

    .line 3323
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2f

    :cond_2d
    const-string v1, ""

    :goto_2f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3321
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3324
    invoke-virtual {p3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6c

    .line 3325
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.telephony.action.CARRIER_SIGNAL_REDIRECTED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3326
    const-string v1, "android.telephony.extra.REDIRECTION_URL"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 3327
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getCarrierSignalAgent()Lcom/android/internal/telephony/CarrierSignalAgent;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/CarrierSignalAgent;->notifyCarrierSignalReceivers(Landroid/content/Intent;)V

    .line 3328
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Notify carrier signal receivers with redirectUri: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    :cond_6c
    const/4 p3, 0x1

    const/4 v0, 0x2

    if-eq p2, p3, :cond_8c

    if-eq p2, v0, :cond_8c

    .line 3333
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid validation status "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " received."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->loge(Ljava/lang/String;)V

    return-void

    .line 3337
    :cond_8c
    iget-object p3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataSettingsManager:Lcom/android/internal/telephony/data/DataSettingsManager;

    invoke-virtual {p3}, Lcom/android/internal/telephony/data/DataSettingsManager;->isRecoveryOnBadNetworkEnabled()Z

    move-result p3

    if-nez p3, :cond_9a

    .line 3338
    const-string p1, "Ignore data network validation status changed because data stall recovery is disabled."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void

    .line 3345
    :cond_9a
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p3

    const/16 v1, 0xc

    .line 3346
    invoke-virtual {p3, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    if-eqz v1, :cond_dc

    const/16 v1, 0xd

    .line 3347
    invoke-virtual {p3, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    if-eqz v1, :cond_dc

    const/16 v1, 0xe

    .line 3348
    invoke-virtual {p3, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    if-eqz v1, :cond_dc

    const/16 v1, 0xf

    .line 3349
    invoke-virtual {p3, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p3

    if-eqz p3, :cond_dc

    if-ne p2, v0, :cond_d2

    .line 3351
    invoke-virtual {p1}, Lcom/android/internal/telephony/StateMachine;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object p3

    if-eqz p3, :cond_cc

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->isDisconnected()Z

    move-result p1

    if-eqz p1, :cond_d2

    .line 3352
    :cond_cc
    const-string p1, "Ignoring invalid validation status for disconnected DataNetwork"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void

    .line 3355
    :cond_d2
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance p1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda32;

    invoke-direct {p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda32;-><init>(I)V

    invoke-interface {p0, p1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    :cond_dc
    return-void
.end method

.method private blacklist onDataServiceBindingChanged(IZ)V
    .registers 5

    .line 3598
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDataServiceBindingChanged: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3599
    invoke-static {p1}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " data service is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_1b

    .line 3600
    const-string v1, "bound."

    goto :goto_1d

    :cond_1b
    const-string v1, "unbound."

    :goto_1d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3598
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    if-eqz p2, :cond_33

    .line 3602
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda42;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda42;-><init>(I)V

    invoke-interface {v0, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 3605
    :cond_33
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataServiceBound:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0, p1, p2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    return-void
.end method

.method private blacklist onDataStallReestablishInternet()V
    .registers 2

    .line 3562
    const-string v0, "onDataStallReestablishInternet: Tear down data networks that support internet."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3566
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda24;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda24;-><init>()V

    .line 3567
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda31;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda31;-><init>()V

    .line 3568
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private blacklist onDeviceConfigUpdated()V
    .registers 2

    .line 2786
    const-string v0, "onDeviceConfigUpdated: DeviceConfig updated."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 2787
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->updateAnomalySlidingWindowCounters()V

    return-void
.end method

.method private blacklist onEvaluatePreferredTransport(IZ)V
    .registers 9

    .line 3647
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    .line 3648
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getPreferredTransportByNetworkCapability(I)I

    move-result v0

    .line 3649
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onEvaluatePreferredTransport: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/android/internal/telephony/data/DataUtils;->networkCapabilityToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " preferred on "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3651
    invoke-static {v0}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3649
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3652
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_30
    :goto_30
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_af

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/data/DataNetwork;

    .line 3653
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataNetwork;->getApnTypeNetworkCapability()I

    move-result v4

    if-ne v4, p1, :cond_30

    .line 3655
    invoke-virtual {p0, v3}, Lcom/android/internal/telephony/data/DataNetworkController;->shouldIgnoreHandover(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result v4

    if-eqz v4, :cond_5d

    .line 3656
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ignore handover for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    goto :goto_30

    .line 3662
    :cond_5d
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v4

    if-ne v4, v0, :cond_84

    .line 3663
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onEvaluatePreferredTransport:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " already on "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3664
    invoke-static {v0}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 3663
    invoke-direct {p0, v3}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    goto :goto_30

    .line 3671
    :cond_84
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataNetwork;->isHandoverInProgress()Z

    move-result v4

    if-eqz v4, :cond_a2

    .line 3672
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " handover in progress."

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    goto :goto_30

    :cond_a2
    if-eqz p2, :cond_aa

    const/16 v4, 0xe

    .line 3677
    invoke-direct {p0, v3, v4}, Lcom/android/internal/telephony/data/DataNetworkController;->tearDownGracefully(Lcom/android/internal/telephony/data/DataNetwork;I)V

    goto :goto_30

    :cond_aa
    const/4 v4, 0x0

    .line 3680
    invoke-direct {p0, v3, v0, v4}, Lcom/android/internal/telephony/data/DataNetworkController;->tryHandoverDataNetwork(Lcom/android/internal/telephony/data/DataNetwork;ILcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)V

    goto :goto_30

    :cond_af
    return-void
.end method

.method private blacklist onLinkStatusChanged(Lcom/android/internal/telephony/data/DataNetwork;I)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3767
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda39;

    invoke-direct {p2}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda39;-><init>()V

    .line 3768
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_26

    .line 3771
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    .line 3770
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda40;

    invoke-direct {p2}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda40;-><init>()V

    .line 3771
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_24

    const/4 p1, 0x2

    goto :goto_27

    :cond_24
    const/4 p1, 0x1

    goto :goto_27

    :cond_26
    const/4 p1, 0x0

    .line 3778
    :goto_27
    iget p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mInternetLinkStatus:I

    if-eq p2, p1, :cond_4f

    .line 3779
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Internet link status changed to "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/android/internal/telephony/data/DataUtils;->linkStatusToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3780
    iput p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mInternetLinkStatus:I

    .line 3781
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance p2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda41;

    invoke-direct {p2, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda41;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-interface {p1, p2}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 3785
    :cond_4f
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->updateDataActivity()V

    return-void
.end method

.method private blacklist onNetworkCapabilitiesChanged(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 6
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3824
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;-><init>()V

    .line 3825
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 3826
    invoke-virtual {v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getState()I

    move-result v3

    if-nez v3, :cond_b

    .line 3827
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->canBeSatisfiedBy(Landroid/net/NetworkCapabilities;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 3828
    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->add(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    goto :goto_b

    .line 3833
    :cond_2b
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_48

    .line 3834
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Found more network requests that can be satisfied. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3835
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataNetwork;->attachNetworkRequests(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Z

    .line 3838
    :cond_48
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->isInternetSupported()Z

    move-result p1

    if-eqz p1, :cond_51

    .line 3840
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->updateOverallInternetDataState()V

    :cond_51
    return-void
.end method

.method private blacklist onPcoDataChanged(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 6
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3795
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataConfigManager;->getNrAdvancedCapablePcoId()I

    move-result p1

    if-eqz p1, :cond_5c

    .line 3798
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/DataNetwork;

    .line 3799
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataNetwork;->getPcoData()Ljava/util/Map;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/PcoData;

    if-eqz v1, :cond_e

    .line 3800
    iget-object v1, v1, Landroid/telephony/PcoData;->contents:[B

    array-length v2, v1

    if-lez v2, :cond_e

    array-length v2, v1

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    aget-byte v1, v1, v2

    if-ne v1, v3, :cond_e

    goto :goto_38

    :cond_37
    const/4 v3, 0x0

    .line 3807
    :goto_38
    iget-boolean p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mNrAdvancedCapableByPco:Z

    if-eq v3, p1, :cond_5c

    .line 3808
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onPcoDataChanged: mNrAdvancedCapableByPco = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3809
    iput-boolean v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mNrAdvancedCapableByPco:Z

    .line 3810
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda57;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda57;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-interface {p1, v0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    :cond_5c
    return-void
.end method

.method private blacklist onReevaluateExistingDataNetworks(Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)V
    .registers 6
    .param p1    # Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2262
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 2263
    const-string p1, "onReevaluateExistingDataNetworks: No existing data networks to re-evaluate."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void

    .line 2266
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Re-evaluating "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " existing data networks due to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 2268
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_36
    :goto_36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_60

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/DataNetwork;

    .line 2269
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataNetwork;->isConnecting()Z

    move-result v2

    if-nez v2, :cond_4e

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataNetwork;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_36

    .line 2270
    :cond_4e
    invoke-virtual {p0, v1, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->evaluateDataNetwork(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)Lcom/android/internal/telephony/data/DataEvaluation;

    move-result-object v2

    .line 2271
    invoke-virtual {v2}, Lcom/android/internal/telephony/data/DataEvaluation;->containsDisallowedReasons()Z

    move-result v3

    if-eqz v3, :cond_36

    .line 2272
    invoke-static {v2}, Lcom/android/internal/telephony/data/DataNetworkController;->getTearDownReason(Lcom/android/internal/telephony/data/DataEvaluation;)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->tearDownGracefully(Lcom/android/internal/telephony/data/DataNetwork;I)V

    goto :goto_36

    :cond_60
    return-void
.end method

.method private blacklist onReevaluateUnsatisfiedNetworkRequests(Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)V
    .registers 6
    .param p1    # Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1904
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->getGroupedUnsatisfiedNetworkRequests()Ljava/util/List;

    move-result-object v0

    .line 1905
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Re-evaluating "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda27;

    invoke-direct {v3}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda27;-><init>()V

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/stream/IntStream;->sum()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " unsatisfied network requests in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1906
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " groups, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1907
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda28;

    invoke-direct {v3}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda28;-><init>()V

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    const-string v3, ", "

    .line 1909
    invoke-static {v3}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " due to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1905
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 1912
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_62
    :goto_62
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_95

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    .line 1913
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->findCompatibleDataNetworkAndAttach(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Z

    move-result v2

    if-eqz v2, :cond_75

    goto :goto_62

    :cond_75
    const/4 v2, 0x0

    .line 1920
    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    invoke-virtual {p0, v1, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->evaluateNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)Lcom/android/internal/telephony/data/DataEvaluation;

    move-result-object v1

    .line 1921
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataEvaluation;->containsDisallowedReasons()Z

    move-result v2

    if-nez v2, :cond_62

    .line 1922
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataEvaluation;->getCandidateDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v2

    if-eqz v2, :cond_62

    const/4 v3, 0x0

    .line 1925
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataEvaluation;->getDataAllowedReason()Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    move-result-object v1

    .line 1924
    invoke-direct {p0, v2, v3, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->setupDataNetwork(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    goto :goto_62

    :cond_95
    return-void
.end method

.method private blacklist onRetryUnsatisfiedNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3550
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    return-void

    :cond_9
    const/4 p1, 0x5

    .line 3552
    sget-object v0, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->UNSATISFIED_REQUEST_DETACHED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    sget-wide v0, Lcom/android/internal/telephony/data/DataNetworkController;->REEVALUATE_UNSATISFIED_NETWORK_REQUESTS_AFTER_DETACHED_DELAY_MILLIS:J

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method private blacklist onServiceStateChanged()V
    .registers 15

    .line 3956
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/ServiceStateTracker;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    .line 3957
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onServiceStateChanged: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3960
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {v2, v0}, Landroid/telephony/ServiceState;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_102

    .line 3961
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onServiceStateChanged: changed to "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3962
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    invoke-virtual {v2}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getAvailableTransports()[I

    move-result-object v2

    array-length v4, v2

    move v5, v3

    move v6, v5

    :goto_37
    if-ge v3, v4, :cond_fe

    aget v7, v2, v3

    .line 3963
    iget-object v8, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    const/4 v9, 0x2

    invoke-virtual {v8, v9, v7}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v8

    .line 3965
    invoke-virtual {v0, v9, v7}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v9

    .line 3967
    const-string v10, "["

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3968
    invoke-static {v7}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object v10

    .line 3967
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ": "

    .line 3968
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v10, 0x0

    if-eqz v8, :cond_63

    .line 3970
    invoke-virtual {v8}, Landroid/telephony/NetworkRegistrationInfo;->getAccessNetworkTechnology()I

    move-result v11

    .line 3969
    invoke-static {v11}, Landroid/telephony/TelephonyManager;->getNetworkTypeName(I)Ljava/lang/String;

    move-result-object v11

    goto :goto_64

    :cond_63
    move-object v11, v10

    :goto_64
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3971
    const-string v11, "->"

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v9, :cond_77

    .line 3973
    invoke-virtual {v9}, Landroid/telephony/NetworkRegistrationInfo;->getAccessNetworkTechnology()I

    move-result v12

    .line 3972
    invoke-static {v12}, Landroid/telephony/TelephonyManager;->getNetworkTypeName(I)Ljava/lang/String;

    move-result-object v12

    goto :goto_78

    :cond_77
    move-object v12, v10

    .line 3971
    :goto_78
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3973
    const-string v12, ", "

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v8, :cond_8b

    .line 3976
    invoke-virtual {v8}, Landroid/telephony/NetworkRegistrationInfo;->getRegistrationState()I

    move-result v13

    .line 3975
    invoke-static {v13}, Landroid/telephony/NetworkRegistrationInfo;->registrationStateToString(I)Ljava/lang/String;

    move-result-object v13

    goto :goto_8c

    :cond_8b
    move-object v13, v10

    .line 3974
    :goto_8c
    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3977
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v9, :cond_9d

    .line 3979
    invoke-virtual {v9}, Landroid/telephony/NetworkRegistrationInfo;->getRegistrationState()I

    move-result v13

    .line 3978
    invoke-static {v13}, Landroid/telephony/NetworkRegistrationInfo;->registrationStateToString(I)Ljava/lang/String;

    move-result-object v13

    goto :goto_9e

    :cond_9d
    move-object v13, v10

    .line 3977
    :goto_9e
    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3979
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v8, :cond_af

    .line 3981
    invoke-virtual {v8}, Landroid/telephony/NetworkRegistrationInfo;->isNonTerrestrialNetwork()Z

    move-result v12

    invoke-static {v12}, Landroid/telephony/NetworkRegistrationInfo;->isNonTerrestrialNetworkToString(Z)Ljava/lang/String;

    move-result-object v12

    goto :goto_b0

    :cond_af
    move-object v12, v10

    .line 3980
    :goto_b0
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3982
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v9, :cond_c0

    .line 3983
    invoke-virtual {v9}, Landroid/telephony/NetworkRegistrationInfo;->isNonTerrestrialNetwork()Z

    move-result v10

    invoke-static {v10}, Landroid/telephony/NetworkRegistrationInfo;->isNonTerrestrialNetworkToString(Z)Ljava/lang/String;

    move-result-object v10

    .line 3982
    :cond_c0
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "] "

    .line 3984
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3985
    invoke-direct {p0, v8, v9}, Lcom/android/internal/telephony/data/DataNetworkController;->shouldReevaluateDataNetworks(Landroid/telephony/NetworkRegistrationInfo;Landroid/telephony/NetworkRegistrationInfo;)Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_e1

    const/16 v8, 0x10

    .line 3986
    invoke-virtual {p0, v8}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v10

    if-nez v10, :cond_e1

    .line 3987
    sget-object v6, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->DATA_SERVICE_STATE_CHANGED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v8, v6}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    invoke-virtual {p0, v6}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    move v6, v9

    .line 3992
    :cond_e1
    iget-object v8, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-direct {p0, v8, v0, v7}, Lcom/android/internal/telephony/data/DataNetworkController;->shouldReevaluateNetworkRequests(Landroid/telephony/ServiceState;Landroid/telephony/ServiceState;I)Z

    move-result v7

    if-eqz v7, :cond_fa

    const/4 v7, 0x5

    .line 3993
    invoke-virtual {p0, v7}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v8

    if-nez v8, :cond_fa

    .line 3994
    sget-object v5, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->DATA_SERVICE_STATE_CHANGED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v7, v5}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    invoke-virtual {p0, v5}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    move v5, v9

    :cond_fa
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_37

    .line 4000
    :cond_fe
    iput-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    move v3, v5

    goto :goto_108

    .line 4002
    :cond_102
    const-string v0, "not changed"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v6, v3

    .line 4004
    :goto_108
    const-string v0, ". Evaluating network requests is "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4005
    const-string v0, "not "

    const-string v2, ""

    if-eqz v3, :cond_115

    move-object v3, v2

    goto :goto_116

    :cond_115
    move-object v3, v0

    .line 4004
    :goto_116
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "needed, evaluating existing data networks is "

    .line 4005
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_121

    move-object v0, v2

    .line 4006
    :cond_121
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "needed."

    .line 4007
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4008
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist onSimStateChanged(I)V
    .registers 4

    .line 3623
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSimStateChanged: state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/telephony/TelephonyManager;->simStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3624
    iget v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSimState:I

    if-eq v0, p1, :cond_3d

    .line 3625
    iput p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSimState:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_25

    .line 3627
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->onSimAbsent()V

    goto :goto_33

    :cond_25
    const/16 v0, 0xa

    if-ne p1, v0, :cond_33

    const/4 p1, 0x5

    .line 3629
    sget-object v0, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->SIM_LOADED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 3632
    :cond_33
    :goto_33
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda58;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda58;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-interface {p1, v0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    :cond_3d
    return-void
.end method

.method private blacklist onSrvccStateChanged([I)V
    .registers 5
    .param p1    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    if-eqz p1, :cond_3a

    .line 3579
    array-length v0, p1

    if-eqz v0, :cond_3a

    .line 3580
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSrvccStateChanged: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    aget v2, p1, v1

    invoke-static {v2}, Landroid/telephony/TelephonyManager;->srvccStateToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3581
    aget p1, p1, v1

    if-nez p1, :cond_25

    const/4 v1, 0x1

    :cond_25
    iput-boolean v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mIsSrvccHandoverInProcess:Z

    if-nez v1, :cond_3a

    const/16 p1, 0x10

    .line 3584
    invoke-virtual {p0, p1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_3a

    .line 3585
    sget-object v0, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->SRVCC_STATE_CHANGED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_3a
    return-void
.end method

.method private blacklist onSubscriptionChanged()V
    .registers 3

    .line 2755
    iget v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubId:I

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    if-eq v0, v1, :cond_5a

    .line 2756
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDataConfigUpdated: mSubId changed from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 2757
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2756
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 2758
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->isImsGracefulTearDownSupported()Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 2759
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 2760
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->registerImsStateCallback(I)V

    goto :goto_4f

    .line 2762
    :cond_4a
    iget v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubId:I

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->unregisterImsStateCallbacks(I)V

    .line 2765
    :cond_4f
    :goto_4f
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubId:I

    .line 2766
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->updateSubscriptionPlans()V

    :cond_5a
    return-void
.end method

.method private blacklist onTearDownAllDataNetworks(I)V
    .registers 6

    .line 4190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onTearDownAllDataNetworks: reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/android/internal/telephony/data/DataNetwork;->tearDownReasonToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 4191
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 4192
    const-string p1, "tearDownAllDataNetworks: No pending networks. All disconnected now."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void

    .line 4196
    :cond_26
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2c
    :goto_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_87

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/DataNetwork;

    .line 4197
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->isMtkImsDataSupport()Z

    move-result v2

    if-eqz v2, :cond_7d

    const/4 v2, 0x3

    if-ne p1, v2, :cond_7d

    .line 4198
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 4200
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onTearDownAllDataNetworks: ignore ims reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4201
    invoke-static {p1}, Lcom/android/internal/telephony/data/DataNetwork;->tearDownReasonToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4200
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 4202
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2c

    .line 4203
    const-string v1, "all data disconnect except ims, power off radio immediately"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 4204
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda54;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda54;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    goto :goto_2c

    .line 4209
    :cond_7d
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataNetwork;->isDisconnecting()Z

    move-result v2

    if-nez v2, :cond_2c

    .line 4210
    invoke-direct {p0, v1, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->tearDownGracefully(Lcom/android/internal/telephony/data/DataNetwork;I)V

    goto :goto_2c

    :cond_87
    return-void
.end method

.method private blacklist onTrackNetworkUnwanted()V
    .registers 3

    .line 2825
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mNetworkUnwantedCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    invoke-virtual {v0}, Lcom/android/internal/telephony/SlidingWindowEventCounter;->addOccurrence()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 2826
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Network Unwanted called "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mNetworkUnwantedCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 2827
    invoke-virtual {v1}, Lcom/android/internal/telephony/SlidingWindowEventCounter;->getFrequencyString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "9f3bc55b-bfa6-4e26-afaa-5031426a66d3"

    .line 2826
    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->reportAnomaly(Ljava/lang/String;Ljava/lang/String;)V

    :cond_24
    return-void
.end method

.method private blacklist registerImsFeatureRegistrationState(II)V
    .registers 6

    .line 2620
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$11;

    invoke-direct {v0, p0, p2}, Lcom/android/internal/telephony/data/DataNetworkController$11;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;I)V

    const/4 v1, 0x1

    if-eq p2, v1, :cond_1d

    const/4 v1, 0x2

    if-eq p2, v1, :cond_c

    goto :goto_2b

    .line 2647
    :cond_c
    :try_start_c
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsManager:Landroid/telephony/ims/ImsManager;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsManager;->getImsRcsManager(I)Landroid/telephony/ims/ImsRcsManager;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-virtual {v1, v2, v0}, Landroid/telephony/ims/ImsRcsManager;->registerImsRegistrationCallback(Ljava/util/concurrent/Executor;Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V

    goto :goto_2b

    :catch_1b
    move-exception v0

    goto :goto_51

    .line 2643
    :cond_1d
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsManager:Landroid/telephony/ims/ImsManager;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsManager;->getImsMmTelManager(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-virtual {v1, v2, v0}, Landroid/telephony/ims/ImsMmTelManager;->registerImsRegistrationCallback(Ljava/util/concurrent/Executor;Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V

    .line 2653
    :goto_2b
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsFeatureRegistrationCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v1, p2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 2654
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Successfully register "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/internal/telephony/data/DataUtils;->imsFeatureToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " registration state. subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V
    :try_end_50
    .catch Landroid/telephony/ims/ImsException; {:try_start_c .. :try_end_50} :catch_1b

    goto :goto_79

    .line 2657
    :goto_51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateImsFeatureRegistrationStateListening: subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", imsFeature="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2658
    invoke-static {p2}, Lcom/android/internal/telephony/data/DataUtils;->imsFeatureToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2657
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->loge(Ljava/lang/String;)V

    :goto_79
    return-void
.end method

.method private blacklist registerImsStateCallback(I)V
    .registers 7

    .line 2693
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda53;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda53;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;I)V

    const/4 v1, 0x1

    .line 2717
    :try_start_6
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/ims/ImsStateCallback;

    .line 2718
    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsManager:Landroid/telephony/ims/ImsManager;

    invoke-virtual {v3, p1}, Landroid/telephony/ims/ImsManager;->getImsMmTelManager(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object v3

    new-instance v4, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-virtual {v3, v4, v2}, Landroid/telephony/ims/ImsMmTelManager;->registerImsStateCallback(Ljava/util/concurrent/Executor;Landroid/telephony/ims/ImsStateCallback;)V

    .line 2720
    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsStateCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v3, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 2721
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Successfully register MMTEL state on sub "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    const/4 v1, 0x2

    .line 2723
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/ims/ImsStateCallback;

    .line 2724
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsManager:Landroid/telephony/ims/ImsManager;

    invoke-virtual {v2, p1}, Landroid/telephony/ims/ImsManager;->getImsRcsManager(I)Landroid/telephony/ims/ImsRcsManager;

    move-result-object v2

    new-instance v3, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-virtual {v2, v3, v0}, Landroid/telephony/ims/ImsRcsManager;->registerImsStateCallback(Ljava/util/concurrent/Executor;Landroid/telephony/ims/ImsStateCallback;)V

    .line 2725
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsStateCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v2, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 2726
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Successfully register RCS state on sub "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V
    :try_end_69
    .catch Landroid/telephony/ims/ImsException; {:try_start_6 .. :try_end_69} :catch_6a

    goto :goto_7f

    :catch_6a
    move-exception p1

    .line 2728
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Exception when registering IMS state callback. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->loge(Ljava/lang/String;)V

    :goto_7f
    return-void
.end method

.method private blacklist reportAnomaly(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3132
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    .line 3133
    invoke-static {p2}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p2

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result p0

    invoke-static {p2, p1, p0}, Landroid/telephony/AnomalyReporter;->reportAnomaly(Ljava/util/UUID;Ljava/lang/String;I)V

    return-void
.end method

.method private blacklist serviceStateAllowsPSAttach(Landroid/telephony/ServiceState;I)Z
    .registers 5
    .param p1    # Landroid/telephony/ServiceState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1444
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataRegistrationState(Landroid/telephony/ServiceState;I)I

    move-result p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_2d

    const/4 v1, 0x5

    if-ne p2, v1, :cond_b

    goto :goto_2d

    .line 1450
    :cond_b
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result p2

    if-nez p2, :cond_2c

    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1451
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p2

    invoke-static {}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getInstance()Lcom/android/internal/telephony/data/PhoneSwitcher;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getPreferredDataPhoneId()I

    move-result v1

    if-eq p2, v1, :cond_2c

    .line 1452
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getVoiceNetworkType()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->isLegacyCs(I)Z

    move-result p0

    if-eqz p0, :cond_2c

    goto :goto_2d

    :cond_2c
    const/4 v0, 0x0

    :cond_2d
    :goto_2d
    return v0
.end method

.method private blacklist setupDataNetwork(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V
    .registers 18
    .param p1    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    move-object v0, p0

    move-object v6, p1

    move-object/from16 v1, p2

    .line 2858
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onSetupDataNetwork: dataProfile="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", retryEntry="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", allowed reason="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v9, p3

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", service state="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 2861
    iget-object v2, v0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x4

    if-eqz v3, :cond_78

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/data/DataNetwork;

    .line 2862
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataNetwork;->getDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v5

    .line 2863
    invoke-virtual {p1, v5}, Landroid/telephony/data/DataProfile;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_59

    iget-object v7, v0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;

    .line 2864
    invoke-virtual {v7, p1, v5}, Lcom/android/internal/telephony/data/DataProfileManager;->areDataProfilesSharingApn(Landroid/telephony/data/DataProfile;Landroid/telephony/data/DataProfile;)Z

    move-result v5

    if-eqz v5, :cond_3a

    .line 2866
    :cond_59
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onSetupDataNetwork: Found existing data network "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " using the same or a similar data profile."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    if-eqz v1, :cond_77

    .line 2869
    invoke-virtual {v1, v4}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    :cond_77
    return-void

    .line 2875
    :cond_78
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->findSatisfiableNetworkRequests(Landroid/telephony/data/DataProfile;)Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object v7

    .line 2877
    invoke-virtual {v7}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8d

    .line 2878
    const-string v2, "Can\'t find any unsatisfied network requests that can be satisfied by this data profile."

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    if-eqz v1, :cond_8c

    .line 2881
    invoke-virtual {v1, v4}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    :cond_8c
    return-void

    .line 2887
    :cond_8d
    iget-object v2, v0, Lcom/android/internal/telephony/data/DataNetworkController;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    const/4 v3, 0x0

    .line 2888
    invoke-virtual {v7, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    invoke-virtual {v3}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getApnTypeNetworkCapability()I

    move-result v3

    .line 2887
    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getPreferredTransportByNetworkCapability(I)I

    move-result v8

    .line 2889
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Creating data network on "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2890
    invoke-static {v8}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", and attaching "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2891
    invoke-virtual {v7}, Ljava/util/LinkedList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " network requests to it."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2889
    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    .line 2893
    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v2

    if-eqz v2, :cond_da

    if-nez v1, :cond_da

    .line 2895
    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->resetMdDataRetryCount(Landroid/telephony/data/ApnSetting;)V

    .line 2900
    :cond_da
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v2

    const-class v3, Lcom/android/internal/telephony/TelephonyComponentFactory;

    .line 2901
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    .line 2900
    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/TelephonyComponentFactory;->inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v2

    .line 2902
    iget-object v11, v0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    iget-object v3, v0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v4, v0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v5

    iget-object v10, v0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataServiceManagers:Landroid/util/SparseArray;

    new-instance v12, Lcom/android/internal/telephony/data/DataNetworkController$13;

    new-instance v13, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;

    invoke-direct {v13, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-direct {v12, p0, v13, v1}, Lcom/android/internal/telephony/data/DataNetworkController$13;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Ljava/util/concurrent/Executor;Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;)V

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v10

    move-object v6, p1

    move-object/from16 v9, p3

    move-object v10, v12

    invoke-virtual/range {v1 .. v10}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeDataNetwork(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;Landroid/os/Looper;Landroid/util/SparseArray;Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;ILcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;)Lcom/android/internal/telephony/data/DataNetwork;

    move-result-object v1

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3003
    iget-boolean v1, v0, Lcom/android/internal/telephony/data/DataNetworkController;->mAnyDataNetworkExisting:Z

    if-nez v1, :cond_11f

    const/4 v1, 0x1

    .line 3004
    iput-boolean v1, v0, Lcom/android/internal/telephony/data/DataNetworkController;->mAnyDataNetworkExisting:Z

    .line 3005
    iget-object v1, v0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda11;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-interface {v1, v2}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    :cond_11f
    return-void
.end method

.method private blacklist shouldReevaluateDataNetworks(Landroid/telephony/NetworkRegistrationInfo;Landroid/telephony/NetworkRegistrationInfo;)Z
    .registers 7
    .param p1    # Landroid/telephony/NetworkRegistrationInfo;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Landroid/telephony/NetworkRegistrationInfo;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    if-eqz p1, :cond_6d

    if-nez p2, :cond_6

    goto :goto_6d

    .line 3854
    :cond_6
    invoke-virtual {p2}, Landroid/telephony/NetworkRegistrationInfo;->getAccessNetworkTechnology()I

    move-result v1

    if-nez v1, :cond_d

    return v0

    .line 3860
    :cond_d
    invoke-virtual {p1}, Landroid/telephony/NetworkRegistrationInfo;->getAccessNetworkTechnology()I

    move-result v1

    invoke-virtual {p2}, Landroid/telephony/NetworkRegistrationInfo;->getAccessNetworkTechnology()I

    move-result v2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_6c

    .line 3862
    invoke-virtual {p1}, Landroid/telephony/NetworkRegistrationInfo;->isRoaming()Z

    move-result v1

    invoke-virtual {p2}, Landroid/telephony/NetworkRegistrationInfo;->isRoaming()Z

    move-result v2

    if-eq v1, v2, :cond_23

    goto :goto_6c

    .line 3866
    :cond_23
    invoke-virtual {p1}, Landroid/telephony/NetworkRegistrationInfo;->isNonTerrestrialNetwork()Z

    move-result v1

    invoke-virtual {p2}, Landroid/telephony/NetworkRegistrationInfo;->isNonTerrestrialNetwork()Z

    move-result v2

    if-eq v1, v2, :cond_2e

    return v3

    .line 3871
    :cond_2e
    invoke-virtual {p1}, Landroid/telephony/NetworkRegistrationInfo;->getRoamingType()I

    move-result v1

    invoke-virtual {p2}, Landroid/telephony/NetworkRegistrationInfo;->getRoamingType()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->shouldHandRoamingTypeChanged(II)Z

    move-result p0

    if-eqz p0, :cond_3d

    return v3

    .line 3876
    :cond_3d
    invoke-virtual {p1}, Landroid/telephony/NetworkRegistrationInfo;->getDataSpecificInfo()Landroid/telephony/DataSpecificRegistrationInfo;

    move-result-object p0

    .line 3877
    invoke-virtual {p2}, Landroid/telephony/NetworkRegistrationInfo;->getDataSpecificInfo()Landroid/telephony/DataSpecificRegistrationInfo;

    move-result-object p1

    if-nez p1, :cond_48

    return v0

    :cond_48
    if-eqz p0, :cond_5a

    .line 3883
    invoke-virtual {p0}, Landroid/telephony/DataSpecificRegistrationInfo;->getVopsSupportInfo()Landroid/telephony/VopsSupportInfo;

    move-result-object p2

    if-eqz p2, :cond_5a

    .line 3884
    invoke-virtual {p0}, Landroid/telephony/DataSpecificRegistrationInfo;->getVopsSupportInfo()Landroid/telephony/VopsSupportInfo;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/VopsSupportInfo;->isVopsSupported()Z

    move-result p0

    if-eqz p0, :cond_6b

    .line 3885
    :cond_5a
    invoke-virtual {p1}, Landroid/telephony/DataSpecificRegistrationInfo;->getVopsSupportInfo()Landroid/telephony/VopsSupportInfo;

    move-result-object p0

    if-eqz p0, :cond_6b

    invoke-virtual {p1}, Landroid/telephony/DataSpecificRegistrationInfo;->getVopsSupportInfo()Landroid/telephony/VopsSupportInfo;

    move-result-object p0

    .line 3886
    invoke-virtual {p0}, Landroid/telephony/VopsSupportInfo;->isVopsSupported()Z

    move-result p0

    if-nez p0, :cond_6b

    move v0, v3

    :cond_6b
    return v0

    :cond_6c
    :goto_6c
    return v3

    :cond_6d
    :goto_6d
    return v0
.end method

.method private blacklist shouldReevaluateNetworkRequests(Landroid/telephony/ServiceState;Landroid/telephony/ServiceState;I)Z
    .registers 10
    .param p1    # Landroid/telephony/ServiceState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/telephony/ServiceState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x2

    .line 3899
    invoke-virtual {p1, v0, p3}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v1

    .line 3901
    invoke-virtual {p2, v0, p3}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_d

    return v2

    .line 3905
    :cond_d
    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getAccessNetworkTechnology()I

    move-result v3

    if-nez v3, :cond_14

    return v2

    :cond_14
    const/4 v3, 0x1

    if-eqz v1, :cond_8e

    .line 3912
    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->getAccessNetworkTechnology()I

    move-result v4

    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getAccessNetworkTechnology()I

    move-result v5

    if-ne v4, v5, :cond_8e

    .line 3913
    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->isInService()Z

    move-result v4

    if-nez v4, :cond_2d

    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->isInService()Z

    move-result v4

    if-nez v4, :cond_8e

    .line 3915
    :cond_2d
    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->isRoaming()Z

    move-result v4

    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->isRoaming()Z

    move-result v5

    if-eq v4, v5, :cond_38

    goto :goto_8e

    .line 3920
    :cond_38
    invoke-direct {p0, p1, p3}, Lcom/android/internal/telephony/data/DataNetworkController;->serviceStateAllowsPSAttach(Landroid/telephony/ServiceState;I)Z

    move-result v4

    if-nez v4, :cond_45

    .line 3921
    invoke-direct {p0, p2, p3}, Lcom/android/internal/telephony/data/DataNetworkController;->serviceStateAllowsPSAttach(Landroid/telephony/ServiceState;I)Z

    move-result p3

    if-eqz p3, :cond_45

    return v3

    .line 3925
    :cond_45
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result p1

    invoke-virtual {p2}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result p2

    if-eq p1, p2, :cond_50

    return v3

    .line 3930
    :cond_50
    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->getRoamingType()I

    move-result p1

    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getRoamingType()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->shouldHandRoamingTypeChanged(II)Z

    move-result p0

    if-eqz p0, :cond_5f

    return v3

    .line 3935
    :cond_5f
    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->getDataSpecificInfo()Landroid/telephony/DataSpecificRegistrationInfo;

    move-result-object p0

    .line 3936
    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getDataSpecificInfo()Landroid/telephony/DataSpecificRegistrationInfo;

    move-result-object p1

    if-nez p0, :cond_6a

    return v2

    :cond_6a
    if-eqz p1, :cond_7c

    .line 3942
    invoke-virtual {p1}, Landroid/telephony/DataSpecificRegistrationInfo;->getVopsSupportInfo()Landroid/telephony/VopsSupportInfo;

    move-result-object p2

    if-eqz p2, :cond_7c

    .line 3943
    invoke-virtual {p1}, Landroid/telephony/DataSpecificRegistrationInfo;->getVopsSupportInfo()Landroid/telephony/VopsSupportInfo;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/VopsSupportInfo;->isVopsSupported()Z

    move-result p1

    if-eqz p1, :cond_8d

    .line 3944
    :cond_7c
    invoke-virtual {p0}, Landroid/telephony/DataSpecificRegistrationInfo;->getVopsSupportInfo()Landroid/telephony/VopsSupportInfo;

    move-result-object p1

    if-eqz p1, :cond_8d

    invoke-virtual {p0}, Landroid/telephony/DataSpecificRegistrationInfo;->getVopsSupportInfo()Landroid/telephony/VopsSupportInfo;

    move-result-object p0

    .line 3945
    invoke-virtual {p0}, Landroid/telephony/VopsSupportInfo;->isVopsSupported()Z

    move-result p0

    if-nez p0, :cond_8d

    move v2, v3

    :cond_8d
    return v2

    :cond_8e
    :goto_8e
    return v3
.end method

.method private blacklist tearDownGracefully(Lcom/android/internal/telephony/data/DataNetwork;I)V
    .registers 10
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4278
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataConfigManager;->getImsDeregistrationDelay()J

    move-result-wide v0

    .line 4279
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->isImsGracefulTearDownSupported()Z

    move-result v2

    if-eqz v2, :cond_79

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->isSafeToTearDown(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result v2

    if-nez v2, :cond_79

    .line 4280
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tearDownGracefully: Not safe to tear down "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " at this point. Wait for IMS de-registration or timeout. MMTEL="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4282
    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mRegisteredImsFeatures:Ljava/util/Set;

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "not registered"

    const-string v5, "registered"

    if-eqz v3, :cond_37

    move-object v3, v5

    goto :goto_38

    :cond_37
    move-object v3, v4

    .line 4283
    :goto_38
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", RCS="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4285
    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mRegisteredImsFeatures:Ljava/util/Set;

    const/4 v6, 0x2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4e

    move-object v4, v5

    .line 4286
    :cond_4e
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4280
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 4288
    invoke-virtual {p1, p2, v0, v1}, Lcom/android/internal/telephony/data/DataNetwork;->tearDownWhenConditionMet(IJ)Ljava/lang/Runnable;

    move-result-object p2

    if-eqz p2, :cond_64

    .line 4290
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPendingImsDeregDataNetworks:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_90

    .line 4292
    :cond_64
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is being torn down already."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    goto :goto_90

    .line 4296
    :cond_79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tearDownGracefully: Safe to tear down "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 4297
    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/data/DataNetwork;->tearDown(I)V

    :goto_90
    return-void
.end method

.method private blacklist trackSetupDataCallFailure(II)V
    .registers 6

    const/high16 v0, 0x10000

    const v1, 0xffff

    const/4 v2, 0x1

    if-eq p1, v2, :cond_41

    const/4 v2, 0x2

    if-eq p1, v2, :cond_11

    .line 3121
    const-string p1, "trackSetupDataCallFailure: INVALID transport."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->loge(Ljava/lang/String;)V

    goto :goto_7d

    :cond_11
    if-eq p2, v1, :cond_15

    if-ne p2, v0, :cond_1c

    .line 3111
    :cond_15
    const-string p1, "IWLAN set up data call fails: unknown/unspecified error"

    const-string p2, "a16fc15c-815b-4908-b8e6-5f3bc7cbc20b"

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->reportAnomaly(Ljava/lang/String;Ljava/lang/String;)V

    .line 3114
    :cond_1c
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSetupDataCallWlanFailureCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    invoke-virtual {p1}, Lcom/android/internal/telephony/SlidingWindowEventCounter;->addOccurrence()Z

    move-result p1

    if-eqz p1, :cond_7d

    .line 3115
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "IWLAN data service fails setup data call request "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSetupDataCallWlanFailureCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 3116
    invoke-virtual {p2}, Lcom/android/internal/telephony/SlidingWindowEventCounter;->getFrequencyString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "e2248d8b-d55f-42bd-871c-0cfd80c3ddd1"

    .line 3115
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->reportAnomaly(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7d

    .line 3095
    :cond_41
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result p1

    if-gt p1, v2, :cond_4e

    return-void

    :cond_4e
    if-eq p2, v1, :cond_52

    if-ne p2, v0, :cond_59

    .line 3100
    :cond_52
    const-string p1, "RIL set up data call fails: unknown/unspecified error"

    const-string p2, "ce7d1465-d8e4-404a-b76f-de2c60bee843"

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->reportAnomaly(Ljava/lang/String;Ljava/lang/String;)V

    .line 3103
    :cond_59
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSetupDataCallWwanFailureCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    invoke-virtual {p1}, Lcom/android/internal/telephony/SlidingWindowEventCounter;->addOccurrence()Z

    move-result p1

    if-eqz p1, :cond_7d

    .line 3104
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "RIL fails setup data call request "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSetupDataCallWwanFailureCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 3105
    invoke-virtual {p2}, Lcom/android/internal/telephony/SlidingWindowEventCounter;->getFrequencyString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "e6a98b97-9e34-4977-9a92-01d52a6691f6"

    .line 3104
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->reportAnomaly(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7d
    :goto_7d
    return-void
.end method

.method private blacklist tryHandoverDataNetwork(Lcom/android/internal/telephony/data/DataNetwork;ILcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)V
    .registers 7
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    if-nez p3, :cond_24

    .line 3699
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;

    .line 3700
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->isAnyHandoverRetryScheduled(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 3701
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "tryHandoverDataNetwork: retry scheduled for"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", ignore this attempt"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void

    .line 3705
    :cond_24
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->evaluateDataNetworkHandover(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/DataEvaluation;

    move-result-object v0

    .line 3706
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tryHandoverDataNetwork: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 3707
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataEvaluation;->containsDisallowedReasons()Z

    move-result v1

    if-nez v1, :cond_6f

    .line 3708
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Start handover "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3709
    invoke-static {p2}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3708
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    .line 3710
    invoke-virtual {p1, p2, p3}, Lcom/android/internal/telephony/data/DataNetwork;->startHandover(ILcom/android/internal/telephony/data/DataRetryManager$DataHandoverRetryEntry;)Z

    goto/16 :goto_115

    .line 3711
    :cond_6f
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->shouldDelayImsTearDownDueToInCall()Z

    move-result v1

    if-eqz v1, :cond_a7

    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->NOT_IN_SERVICE:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    .line 3712
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataEvaluation;->containsOnly(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result v2

    if-nez v2, :cond_91

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 3713
    invoke-interface {v2}, Lcom/android/internal/telephony/flags/FeatureFlags;->relaxHoTeardown()Z

    move-result v2

    if-eqz v2, :cond_a7

    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->NOT_ALLOWED_BY_POLICY:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    filled-new-array {v1, v2}, [Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataEvaluation;->isSubsetOf([Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result v1

    if-eqz v1, :cond_a7

    :cond_91
    if-eqz p3, :cond_97

    const/4 p2, 0x2

    .line 3718
    invoke-virtual {p3, p2}, Lcom/android/internal/telephony/data/DataRetryManager$DataRetryEntry;->setState(I)V

    .line 3720
    :cond_97
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;

    const p3, 0x10006

    const-wide/16 v0, -0x1

    invoke-virtual {p2, p1, p3, v0, v1}, Lcom/android/internal/telephony/data/DataRetryManager;->evaluateDataHandoverRetry(Lcom/android/internal/telephony/data/DataNetwork;IJ)V

    .line 3723
    const-string p1, "tryHandoverDataNetwork: Scheduled retry due to in voice call and target OOS"

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    goto :goto_115

    .line 3724
    :cond_a7
    sget-object p3, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->NOT_ALLOWED_BY_POLICY:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->NOT_IN_SERVICE:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->VOPS_NOT_SUPPORTED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    filled-new-array {p3, v1, v2}, [Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    move-result-object p3

    invoke-virtual {v0, p3}, Lcom/android/internal/telephony/data/DataEvaluation;->containsAny([Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result p3

    if-eqz p3, :cond_dd

    .line 3727
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "tryHandoverDataNetwork: Handover not allowed. Tear down"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " so a new network can be setup on "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3729
    invoke-static {p2}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 3727
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    const/16 p2, 0xe

    .line 3730
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetworkController;->tearDownGracefully(Lcom/android/internal/telephony/data/DataNetwork;I)V

    goto :goto_115

    .line 3732
    :cond_dd
    sget-object p2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->ILLEGAL_STATE:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    sget-object p3, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->RETRY_SCHEDULED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    filled-new-array {p2, p3}, [Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/data/DataEvaluation;->containsAny([Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result p2

    if-eqz p2, :cond_110

    .line 3734
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "tryHandoverDataNetwork: Handover not allowed. "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " will remain on "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3736
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result p1

    .line 3735
    invoke-static {p1}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3734
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    goto :goto_115

    .line 3738
    :cond_110
    const-string p1, "tryHandoverDataNetwork: Unexpected handover evaluation result."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->loge(Ljava/lang/String;)V

    :goto_115
    return-void
.end method

.method private blacklist unregisterImsFeatureRegistrationState(II)V
    .registers 5

    .line 2671
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsFeatureRegistrationCallbacks:Landroid/util/SparseArray;

    .line 2672
    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    if-eqz v0, :cond_48

    const/4 v1, 0x1

    if-ne p2, v1, :cond_17

    .line 2675
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsManager:Landroid/telephony/ims/ImsManager;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsManager;->getImsMmTelManager(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object v1

    .line 2676
    invoke-virtual {v1, v0}, Landroid/telephony/ims/ImsMmTelManager;->unregisterImsRegistrationCallback(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V

    goto :goto_23

    :cond_17
    const/4 v1, 0x2

    if-ne p2, v1, :cond_23

    .line 2678
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsManager:Landroid/telephony/ims/ImsManager;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsManager;->getImsRcsManager(I)Landroid/telephony/ims/ImsRcsManager;

    move-result-object v1

    .line 2679
    invoke-virtual {v1, v0}, Landroid/telephony/ims/ImsRcsManager;->unregisterImsRegistrationCallback(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V

    .line 2681
    :cond_23
    :goto_23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Successfully unregistered "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/internal/telephony/data/DataUtils;->imsFeatureToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " registration state. sudId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 2683
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsFeatureRegistrationCallbacks:Landroid/util/SparseArray;

    invoke-virtual {p0, p2}, Landroid/util/SparseArray;->remove(I)V

    :cond_48
    return-void
.end method

.method private blacklist unregisterImsStateCallbacks(I)V
    .registers 5

    .line 2738
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsStateCallbacks:Landroid/util/SparseArray;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/ims/ImsStateCallback;

    if-eqz v0, :cond_2d

    .line 2740
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsManager:Landroid/telephony/ims/ImsManager;

    invoke-virtual {v2, p1}, Landroid/telephony/ims/ImsManager;->getImsMmTelManager(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/telephony/ims/ImsMmTelManager;->unregisterImsStateCallback(Landroid/telephony/ims/ImsStateCallback;)V

    .line 2741
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsStateCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 2742
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unregister MMTEL state on sub "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 2745
    :cond_2d
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsStateCallbacks:Landroid/util/SparseArray;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/ims/ImsStateCallback;

    if-eqz v0, :cond_5a

    .line 2747
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsManager:Landroid/telephony/ims/ImsManager;

    invoke-virtual {v2, p1}, Landroid/telephony/ims/ImsManager;->getImsRcsManager(I)Landroid/telephony/ims/ImsRcsManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/telephony/ims/ImsRcsManager;->unregisterImsStateCallback(Landroid/telephony/ims/ImsStateCallback;)V

    .line 2748
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsStateCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 2749
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unregister RCS state on sub "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    :cond_5a
    return-void
.end method

.method private blacklist updateAnomalySlidingWindowCounters()V
    .registers 5

    .line 2803
    new-instance v0, Lcom/android/internal/telephony/SlidingWindowEventCounter;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 2804
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalyImsReleaseRequestThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v1

    iget-wide v1, v1, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->timeWindow:J

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 2805
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalyImsReleaseRequestThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v3

    iget v3, v3, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->eventNumOccurrence:I

    invoke-direct {v0, v1, v2, v3}, Lcom/android/internal/telephony/SlidingWindowEventCounter;-><init>(JI)V

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsThrottleCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 2806
    new-instance v0, Lcom/android/internal/telephony/SlidingWindowEventCounter;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 2807
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalyNetworkUnwantedThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v1

    iget-wide v1, v1, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->timeWindow:J

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 2808
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalyNetworkUnwantedThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v3

    iget v3, v3, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->eventNumOccurrence:I

    invoke-direct {v0, v1, v2, v3}, Lcom/android/internal/telephony/SlidingWindowEventCounter;-><init>(JI)V

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mNetworkUnwantedCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 2809
    new-instance v0, Lcom/android/internal/telephony/SlidingWindowEventCounter;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 2810
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalySetupDataCallThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v1

    iget-wide v1, v1, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->timeWindow:J

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 2811
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalySetupDataCallThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v3

    iget v3, v3, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->eventNumOccurrence:I

    invoke-direct {v0, v1, v2, v3}, Lcom/android/internal/telephony/SlidingWindowEventCounter;-><init>(JI)V

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSetupDataCallWwanFailureCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    .line 2812
    new-instance v0, Lcom/android/internal/telephony/SlidingWindowEventCounter;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 2813
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalySetupDataCallThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v1

    iget-wide v1, v1, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->timeWindow:J

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 2814
    invoke-virtual {v3}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalySetupDataCallThreshold()Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;

    move-result-object v3

    iget v3, v3, Lcom/android/internal/telephony/data/DataConfigManager$EventFrequency;->eventNumOccurrence:I

    invoke-direct {v0, v1, v2, v3}, Lcom/android/internal/telephony/SlidingWindowEventCounter;-><init>(JI)V

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSetupDataCallWlanFailureCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    return-void
.end method

.method private blacklist updateDataActivity()V
    .registers 4

    .line 2515
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->isDataDormant()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x4

    goto :goto_1c

    .line 2517
    :cond_8
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getLinkBandwidthEstimator()Lcom/android/internal/telephony/data/LinkBandwidthEstimator;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 2518
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getLinkBandwidthEstimator()Lcom/android/internal/telephony/data/LinkBandwidthEstimator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/LinkBandwidthEstimator;->getDataActivity()I

    move-result v0

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    .line 2521
    :goto_1c
    iget v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataActivity:I

    if-eq v1, v0, :cond_3f

    .line 2522
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateDataActivity: dataActivity="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2523
    invoke-static {v0}, Lcom/android/internal/telephony/data/DataUtils;->dataActivityToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2522
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->logv(Ljava/lang/String;)V

    .line 2524
    iput v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataActivity:I

    .line 2525
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->notifyDataActivity()V

    :cond_3f
    return-void
.end method

.method private blacklist updateNetworkRequestsPriority()V
    .registers 2

    .line 2794
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 2795
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->updatePriority()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private blacklist updateOverallInternetDataState()V
    .registers 7

    .line 4017
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda46;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda46;-><init>()V

    .line 4018
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    .line 4021
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda24;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda24;-><init>()V

    .line 4022
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda47;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda47;-><init>()V

    .line 4023
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 4025
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    .line 4026
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_49

    .line 4027
    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v4, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda48;

    invoke-direct {v4}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda48;-><init>()V

    invoke-interface {v2, v4}, Ljava/util/stream/Stream;->allMatch(Ljava/util/function/Predicate;)Z

    move-result v2

    if-eqz v2, :cond_49

    const/4 v2, 0x1

    goto :goto_4a

    :cond_49
    move v2, v3

    .line 4028
    :goto_4a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isSuspended="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", anyInternetConnected="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", mDataNetworkList="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/data/DataNetworkController;->logv(Ljava/lang/String;)V

    if-eqz v2, :cond_74

    const/4 v3, 0x3

    goto :goto_77

    :cond_74
    if-eqz v0, :cond_77

    const/4 v3, 0x2

    .line 4038
    :cond_77
    :goto_77
    iget v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mInternetDataNetworkState:I

    if-eq v0, v3, :cond_a8

    .line 4039
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Internet data state changed from "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mInternetDataNetworkState:I

    .line 4040
    invoke-static {v2}, Lcom/android/internal/telephony/util/TelephonyUtils;->dataStateToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " to "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4041
    invoke-static {v3}, Lcom/android/internal/telephony/util/TelephonyUtils;->dataStateToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4039
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->logl(Ljava/lang/String;)V

    .line 4042
    iput v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mInternetDataNetworkState:I

    .line 4045
    :cond_a8
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mConnectedInternetNetworks:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bc

    .line 4046
    iput-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mConnectedInternetNetworks:Ljava/util/Set;

    .line 4047
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda49;

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda49;-><init>(Ljava/util/Set;)V

    invoke-interface {p0, v0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    :cond_bc
    return-void
.end method

.method private blacklist updateSubscriptionPlans()V
    .registers 4

    .line 3746
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mNetworkPolicyManager:Landroid/net/NetworkPolicyManager;

    iget v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubId:I

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 3747
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    .line 3746
    invoke-virtual {v0, v1, v2}, Landroid/net/NetworkPolicyManager;->getSubscriptionPlans(ILjava/lang/String;)[Landroid/telephony/SubscriptionPlan;

    move-result-object v0

    .line 3748
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubscriptionPlans:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 3749
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubscriptionPlans:Ljava/util/List;

    if-eqz v0, :cond_20

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_24

    :cond_20
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_24
    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 3750
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mCongestedOverrideNetworkTypes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 3751
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mUnmeteredOverrideNetworkTypes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 3752
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Subscription plans initialized: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubscriptionPlans:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public blacklist addNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V
    .registers 3
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x2

    .line 1306
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public blacklist areAllDataDisconnected()Z
    .registers 4

    .line 1560
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_37

    .line 1561
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "areAllDataDisconnected false due to: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda5;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda5;-><init>()V

    .line 1562
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    const-string v2, ", "

    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1561
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 1564
    :cond_37
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 9

    .line 4404
    new-instance v0, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 4405
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4406
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4407
    const-string p2, "Current data networks:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4408
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4409
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_40
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/DataNetwork;

    .line 4410
    invoke-virtual {v1, p1, v0, p3}, Lcom/android/internal/telephony/data/DataNetwork;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_40

    .line 4412
    :cond_50
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4414
    const-string p2, "Pending tear down data networks:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4415
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4416
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPendingImsDeregDataNetworks:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_65
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_75

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/DataNetwork;

    .line 4417
    invoke-virtual {v1, p1, v0, p3}, Lcom/android/internal/telephony/data/DataNetwork;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_65

    .line 4419
    :cond_75
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4421
    const-string p2, "Previously connected data networks: (up to 10)"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4423
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4424
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPreviousConnectedDataNetworkList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_86
    :goto_86
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9e

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/DataNetwork;

    .line 4426
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_86

    .line 4427
    invoke-virtual {v1, p1, v0, p3}, Lcom/android/internal/telephony/data/DataNetwork;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_86

    .line 4430
    :cond_9e
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4432
    const-string p2, "All telephony network requests:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4433
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4434
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {p2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_af
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_bf

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 4435
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_af

    .line 4437
    :cond_bf
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4439
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IMS features registration state: MMTEL="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4440
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mRegisteredImsFeatures:Ljava/util/Set;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "not registered"

    const-string v3, "registered"

    if-eqz v1, :cond_df

    move-object v1, v3

    goto :goto_e0

    :cond_df
    move-object v1, v2

    .line 4441
    :goto_e0
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", RCS="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4443
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mRegisteredImsFeatures:Ljava/util/Set;

    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f6

    move-object v2, v3

    .line 4444
    :cond_f6
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 4439
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4445
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mServiceState="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4446
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mPsRestricted="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPsRestricted:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4447
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mAnyDataNetworkExisting="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAnyDataNetworkExisting:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4448
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mInternetDataNetworkState="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mInternetDataNetworkState:I

    .line 4449
    invoke-static {v1}, Lcom/android/internal/telephony/util/TelephonyUtils;->dataStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 4448
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4450
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mImsDataNetworkState="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsDataNetworkState:I

    .line 4451
    invoke-static {v1}, Lcom/android/internal/telephony/util/TelephonyUtils;->dataStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 4450
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4452
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mDataServiceBound="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataServiceBound:Landroid/util/SparseBooleanArray;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4453
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mIsSrvccHandoverInProcess="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mIsSrvccHandoverInProcess:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4454
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mSimState="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSimState:I

    invoke-static {v1}, Landroid/telephony/TelephonyManager;->simStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4455
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mDataNetworkControllerCallbacks="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4456
    const-string p2, "Subscription plans:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4457
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4458
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubscriptionPlans:Ljava/util/List;

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda3;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-interface {p2, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 4459
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4460
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unmetered override network types="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mUnmeteredOverrideNetworkTypes:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda8;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda8;-><init>()V

    .line 4461
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    const-string v2, ","

    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 4460
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4462
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Congested override network types="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mCongestedOverrideNetworkTypes:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v3, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda8;

    invoke-direct {v3}, Lcom/android/internal/telephony/data/DataConfigManager$$ExternalSyntheticLambda8;-><init>()V

    .line 4463
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 4462
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4464
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mImsThrottleCounter="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsThrottleCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4465
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mNetworkUnwantedCounter="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mNetworkUnwantedCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4466
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mBootStrapSimTotalDataUsageBytes="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mBootStrapSimTotalDataUsageBytes:J

    invoke-virtual {p2, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4467
    const-string p2, "Local logs:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4468
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4469
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p2, p1, v0, p3}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 4470
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4472
    const-string p2, "-------------------------------------"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4473
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;

    invoke-virtual {v1, p1, v0, p3}, Lcom/android/internal/telephony/data/DataProfileManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 4474
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4475
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;

    invoke-virtual {v1, p1, v0, p3}, Lcom/android/internal/telephony/data/DataRetryManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 4476
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4477
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataSettingsManager:Lcom/android/internal/telephony/data/DataSettingsManager;

    invoke-virtual {v1, p1, v0, p3}, Lcom/android/internal/telephony/data/DataSettingsManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 4478
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4479
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataStallRecoveryManager:Lcom/android/internal/telephony/data/DataStallRecoveryManager;

    invoke-virtual {v1, p1, v0, p3}, Lcom/android/internal/telephony/data/DataStallRecoveryManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 4480
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4481
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {p0, p1, v0, p3}, Lcom/android/internal/telephony/data/DataConfigManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 4483
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    return-void
.end method

.method protected blacklist evaluateDataNetwork(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)Lcom/android/internal/telephony/data/DataEvaluation;
    .registers 13
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1944
    new-instance v0, Lcom/android/internal/telephony/data/DataEvaluation;

    invoke-direct {v0, p2}, Lcom/android/internal/telephony/data/DataEvaluation;-><init>(Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)V

    .line 1946
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 1948
    sget-object p1, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->EMERGENCY_REQUEST:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    .line 1949
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataEvaluation;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-object v0

    .line 1954
    :cond_1e
    iget v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSimState:I

    if-eq v1, v2, :cond_27

    .line 1955
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->SIM_NOT_READY:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1959
    :cond_27
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->isInCdmaEcm()Z

    move-result v1

    if-eqz v1, :cond_34

    .line 1960
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->CDMA_EMERGENCY_CALLBACK_MODE:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1964
    :cond_34
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v1}, Lcom/android/internal/telephony/flags/FeatureFlags;->satelliteInternet()Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_54

    .line 1966
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v1

    if-eq v1, v2, :cond_54

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    .line 1967
    invoke-virtual {v1}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result v1

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->isSatellite()Z

    move-result v3

    if-eq v1, v3, :cond_54

    .line 1970
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_NETWORK_TRANSPORT_NOT_ALLOWED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1977
    :cond_54
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->isEsimBootStrapProvisioningActivated()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_8f

    .line 1978
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v1

    if-ne v1, v3, :cond_8f

    .line 1979
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->isEsimBootStrapMaxDataLimitReached()Z

    move-result v1

    if-eqz v1, :cond_72

    .line 1980
    const-string v1, "BootStrap Sim Data Usage limit reached"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 1981
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_LIMIT_REACHED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    goto :goto_8f

    :cond_72
    const/16 v1, 0x10

    .line 1983
    invoke-virtual {p0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v4

    if-nez v4, :cond_8a

    .line 1984
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->CHECK_DATA_USAGE:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v1, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 1986
    invoke-virtual {v4}, Lcom/android/internal/telephony/data/DataConfigManager;->getReevaluateBootstrapSimDataUsageMillis()J

    move-result-wide v4

    .line 1984
    invoke-virtual {p0, v1, v4, v5}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_8f

    .line 1988
    :cond_8a
    const-string v1, "skip scheduling evaluating existing data networks since alreadyscheduled"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 1996
    :cond_8f
    :goto_8f
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->isOnlySingleDataNetworkAllowed(I)Z

    move-result v1

    if-eqz v1, :cond_e9

    .line 1998
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/NetworkCapabilities;->getCapabilities()[I

    move-result-object v1

    .line 1997
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->hasCapabilityExemptsFromSinglePdnRule([I)Z

    move-result v1

    if-nez v1, :cond_e9

    .line 2001
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v4, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda13;

    invoke-direct {v4, p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda13;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataNetwork;)V

    .line 2002
    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v4, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda14;

    invoke-direct {v4, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda14;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    .line 2005
    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v4, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda15;

    invoke-direct {v4, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda15;-><init>(Lcom/android/internal/telephony/data/DataNetwork;)V

    .line 2007
    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v1

    if-eqz v1, :cond_d0

    .line 2008
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->ONLY_ALLOWED_SINGLE_NETWORK:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    goto :goto_e9

    .line 2011
    :cond_d0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "evaluateDataNetwork: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " has the highest priority. No need to tear down"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    :cond_e9
    :goto_e9
    const/16 v1, 0x21

    .line 2018
    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/data/DataNetwork;->hasNetworkCapabilityInNetworkRequests(I)Z

    move-result v1

    .line 2023
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->shouldDelayImsTearDownDueToInCall()Z

    move-result v4

    if-eqz v4, :cond_fd

    if-eqz v1, :cond_151

    .line 2025
    const-string v4, "Ignored VoPS check due to delay IMS tear down until call ends."

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    goto :goto_151

    :cond_fd
    if-eqz v1, :cond_134

    .line 2032
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v4

    if-ne v4, v3, :cond_134

    .line 2033
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {v4, v2, v3}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v4

    if-eqz v4, :cond_134

    .line 2037
    invoke-virtual {v4}, Landroid/telephony/NetworkRegistrationInfo;->getDataSpecificInfo()Landroid/telephony/DataSpecificRegistrationInfo;

    move-result-object v5

    if-eqz v5, :cond_134

    .line 2038
    invoke-virtual {v5}, Landroid/telephony/DataSpecificRegistrationInfo;->getVopsSupportInfo()Landroid/telephony/VopsSupportInfo;

    move-result-object v6

    if-eqz v6, :cond_134

    .line 2039
    invoke-virtual {v5}, Landroid/telephony/DataSpecificRegistrationInfo;->getVopsSupportInfo()Landroid/telephony/VopsSupportInfo;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/VopsSupportInfo;->isVopsSupported()Z

    move-result v5

    if-nez v5, :cond_134

    iget-object v5, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 2041
    invoke-virtual {v4}, Landroid/telephony/NetworkRegistrationInfo;->getNetworkRegistrationState()I

    move-result v4

    .line 2040
    invoke-virtual {v5, v4}, Lcom/android/internal/telephony/data/DataConfigManager;->shouldKeepNetworkUpInNonVops(I)Z

    move-result v4

    if-nez v4, :cond_134

    .line 2042
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->VOPS_NOT_SUPPORTED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 2050
    :cond_134
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    .line 2052
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getApnTypeNetworkCapability()I

    move-result v5

    .line 2051
    invoke-virtual {v4, v5}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getPreferredTransportByNetworkCapability(I)I

    move-result v4

    .line 2053
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v5

    if-eq v4, v5, :cond_151

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;

    .line 2054
    invoke-virtual {v4, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->isDataNetworkHandoverRetryStopped(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result v4

    if-eqz v4, :cond_151

    .line 2055
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->HANDOVER_RETRY_STOPPED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 2060
    :cond_151
    :goto_151
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataSettingsManager:Lcom/android/internal/telephony/data/DataSettingsManager;

    invoke-virtual {v4}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataEnabled()Z

    move-result v4

    xor-int/2addr v4, v3

    .line 2063
    iget-object v5, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {v5}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v5

    if-eqz v5, :cond_16d

    iget-object v5, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataSettingsManager:Lcom/android/internal/telephony/data/DataSettingsManager;

    invoke-virtual {v5}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataRoamingEnabled()Z

    move-result v5

    if-nez v5, :cond_16d

    .line 2064
    sget-object v5, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->ROAMING_DISABLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v5}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 2071
    :cond_16d
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataNetworkType(I)I

    move-result v5

    .line 2072
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v6

    .line 2073
    invoke-virtual {v6}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v7

    if-eqz v7, :cond_1e0

    .line 2075
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataSettingsManager:Lcom/android/internal/telephony/data/DataSettingsManager;

    .line 2077
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getApnTypeNetworkCapability()I

    move-result v7

    .line 2076
    invoke-static {v7}, Lcom/android/internal/telephony/data/DataUtils;->networkCapabilityToApnType(I)I

    move-result v7

    .line 2075
    invoke-virtual {v4, v7}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataEnabled(I)Z

    move-result v4

    xor-int/2addr v4, v3

    if-eqz v5, :cond_1e0

    .line 2082
    invoke-virtual {v6}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/telephony/data/ApnSetting;->canSupportLingeringNetworkType(I)Z

    move-result v7

    if-nez v7, :cond_1e0

    .line 2083
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "networkType="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Landroid/telephony/TelephonyManager;->getNetworkTypeName(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", networkTypeBitmask="

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2086
    invoke-virtual {v6}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/data/ApnSetting;->getNetworkTypeBitmask()I

    move-result v5

    int-to-long v8, v5

    .line 2085
    invoke-static {v8, v9}, Landroid/telephony/TelephonyManager;->convertNetworkTypeBitmaskToString(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", lingeringNetworkTypeBitmask="

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2089
    invoke-virtual {v6}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/data/ApnSetting;->getLingeringNetworkTypeBitmask()J

    move-result-wide v8

    .line 2088
    invoke-static {v8, v9}, Landroid/telephony/TelephonyManager;->convertNetworkTypeBitmaskToString(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2083
    invoke-direct {p0, v5}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 2090
    sget-object v5, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_NETWORK_TYPE_NOT_ALLOWED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v5}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    :cond_1e0
    if-eqz v4, :cond_1e7

    .line 2096
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_DISABLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 2102
    :cond_1e7
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;

    invoke-virtual {v4, v6}, Lcom/android/internal/telephony/data/DataProfileManager;->isDataProfileCompatible(Landroid/telephony/data/DataProfile;)Z

    move-result v4

    if-nez v4, :cond_1f4

    .line 2103
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_PROFILE_INVALID:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 2107
    :cond_1f4
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->isInternetSupported()Z

    move-result v4

    if-eqz v4, :cond_213

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;

    .line 2108
    invoke-virtual {v4, v6}, Lcom/android/internal/telephony/data/DataProfileManager;->isDataProfilePreferred(Landroid/telephony/data/DataProfile;)Z

    move-result v4

    if-nez v4, :cond_213

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;

    .line 2110
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getAttachedNetworkRequestList()Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object v5

    .line 2109
    invoke-virtual {v4, v5}, Lcom/android/internal/telephony/data/DataProfileManager;->canPreferredDataProfileSatisfy(Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)Z

    move-result v4

    if-eqz v4, :cond_213

    .line 2111
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_PROFILE_NOT_PREFERRED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 2115
    :cond_213
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result v4

    invoke-virtual {p0, v0, p1, p2, v4}, Lcom/android/internal/telephony/data/DataNetworkController;->mtkEvaluateDataNetwork(Lcom/android/internal/telephony/data/DataEvaluation;Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;I)V

    .line 2118
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataEvaluation;->containsDisallowedReasons()Z

    move-result p2

    if-nez p2, :cond_227

    .line 2120
    sget-object p2, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->NORMAL:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    goto/16 :goto_296

    .line 2121
    :cond_227
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataEvaluation;->containsHardDisallowedReasons()Z

    move-result p2

    if-nez p2, :cond_296

    .line 2125
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mTelecomManager:Landroid/telecom/TelecomManager;

    invoke-virtual {p2}, Landroid/telecom/TelecomManager;->isInEmergencyCall()Z

    move-result p2

    if-nez p2, :cond_23d

    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->isInEcm()Z

    move-result p2

    if-eqz p2, :cond_249

    .line 2126
    :cond_23d
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->isEmergencySupl()Z

    move-result p2

    if-eqz p2, :cond_249

    .line 2128
    sget-object p2, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->EMERGENCY_SUPL:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    goto :goto_296

    .line 2129
    :cond_249
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p2

    const/16 v4, 0xd

    invoke-virtual {p2, v4}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p2

    if-nez p2, :cond_26e

    .line 2131
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getAttachedNetworkRequestList()Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/LinkedList;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v4, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda16;

    invoke-direct {v4, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda16;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    .line 2132
    invoke-interface {p2, v4}, Ljava/util/stream/Stream;->allMatch(Ljava/util/function/Predicate;)Z

    move-result p2

    if-eqz p2, :cond_26e

    .line 2135
    sget-object p2, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->RESTRICTED_REQUEST:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    goto :goto_296

    .line 2136
    :cond_26e
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getTransport()I

    move-result p2

    if-ne p2, v2, :cond_27a

    .line 2138
    sget-object p2, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->UNMETERED_USAGE:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    goto :goto_296

    .line 2140
    :cond_27a
    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 2141
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v2

    .line 2142
    invoke-virtual {v2}, Landroid/net/NetworkCapabilities;->getCapabilities()[I

    move-result-object v2

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {v4}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v4

    .line 2140
    invoke-virtual {p2, v2, v4}, Lcom/android/internal/telephony/data/DataConfigManager;->isAnyMeteredCapability([IZ)Z

    move-result p2

    xor-int/2addr p2, v3

    if-eqz p2, :cond_296

    .line 2144
    sget-object p2, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->UNMETERED_USAGE:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    :cond_296
    :goto_296
    if-eqz v1, :cond_29d

    .line 2152
    iget-boolean p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mIsSrvccHandoverInProcess:Z

    if-eqz p2, :cond_29d

    goto :goto_29e

    :cond_29d
    const/4 v3, 0x0

    .line 2153
    :goto_29e
    sget-object p2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_NETWORK_TYPE_NOT_ALLOWED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/data/DataEvaluation;->containsOnly(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result p2

    if-eqz p2, :cond_2b3

    .line 2154
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->shouldDelayImsTearDownDueToInCall()Z

    move-result p2

    if-nez p2, :cond_2ae

    if-eqz v3, :cond_2b3

    .line 2155
    :cond_2ae
    sget-object p2, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->IN_VOICE_CALL:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    .line 2158
    :cond_2b3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Evaluated "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-object v0
.end method

.method protected blacklist evaluateNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)Lcom/android/internal/telephony/data/DataEvaluation;
    .registers 13
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1593
    new-instance v0, Lcom/android/internal/telephony/data/DataEvaluation;

    invoke-direct {v0, p2}, Lcom/android/internal/telephony/data/DataEvaluation;-><init>(Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)V

    .line 1594
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    .line 1595
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getApnTypeNetworkCapability()I

    move-result v2

    .line 1594
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getPreferredTransportByNetworkCapability(I)I

    move-result v1

    .line 1598
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v2}, Lcom/android/internal/telephony/flags/FeatureFlags;->satelliteInternet()Z

    move-result v2

    if-eqz v2, :cond_22

    .line 1599
    invoke-direct {p0, p1, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->canConnectivityTransportSatisfyNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;I)Z

    move-result v2

    if-nez v2, :cond_22

    .line 1600
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_NETWORK_TRANSPORT_NOT_ALLOWED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    :cond_22
    const/16 v2, 0xa

    .line 1605
    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v3

    if-eqz v3, :cond_74

    .line 1606
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;

    .line 1607
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataNetworkType(I)I

    move-result v6

    iget-object p2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    .line 1608
    invoke-virtual {p2}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v5, p1

    .line 1606
    invoke-virtual/range {v4 .. v9}, Lcom/android/internal/telephony/data/DataProfileManager;->getDataProfileForNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;IZZZ)Landroid/telephony/data/DataProfile;

    move-result-object p2

    .line 1612
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v2}, Lcom/android/internal/telephony/data/DataConfigManager;->shouldHonorRetryTimerForEmergencyNetworkRequest()Z

    move-result v2

    if-eqz v2, :cond_59

    if-eqz p2, :cond_59

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;

    .line 1614
    invoke-virtual {v2, p2, v1}, Lcom/android/internal/telephony/data/DataRetryManager;->isDataProfileThrottled(Landroid/telephony/data/DataProfile;I)Z

    move-result v1

    if-eqz v1, :cond_59

    .line 1615
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_THROTTLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1616
    const-string v1, "Emergency network request is throttled by the previous setup data call response."

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 1620
    :cond_59
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataEvaluation;->containsDisallowedReasons()Z

    move-result v1

    if-nez v1, :cond_69

    .line 1621
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->EMERGENCY_REQUEST:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    if-eqz p2, :cond_69

    .line 1623
    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/data/DataEvaluation;->setCandidateDataProfile(Landroid/telephony/data/DataProfile;)V

    .line 1626
    :cond_69
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->setEvaluation(Lcom/android/internal/telephony/data/DataEvaluation;)V

    .line 1627
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataEvaluation;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-object v0

    .line 1631
    :cond_74
    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-direct {p0, v3, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->serviceStateAllowsPSAttach(Landroid/telephony/ServiceState;I)Z

    move-result v3

    if-nez v3, :cond_81

    .line 1632
    sget-object v3, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->NOT_IN_SERVICE:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v3}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1636
    :cond_81
    iget v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSimState:I

    if-eq v3, v2, :cond_8a

    .line 1637
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->SIM_NOT_READY:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1641
    :cond_8a
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v2}, Lcom/android/internal/telephony/data/DataConfigManager;->isConfigCarrierSpecific()Z

    move-result v2

    if-nez v2, :cond_97

    .line 1642
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_CONFIG_NOT_READY:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1646
    :cond_97
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->hasCalling()Z

    move-result v2

    if-eqz v2, :cond_bc

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/CallTracker;->getState()Lcom/android/internal/telephony/PhoneConstants$State;

    move-result-object v2

    sget-object v3, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    if-eq v2, v3, :cond_bc

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1647
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/ServiceStateTracker;->isConcurrentVoiceAndDataAllowed()Z

    move-result v2

    if-nez v2, :cond_bc

    .line 1648
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->CONCURRENT_VOICE_DATA_NOT_ALLOWED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    :cond_bc
    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, v3, :cond_f7

    const/16 v4, 0x21

    .line 1654
    invoke-virtual {p1, v4}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v4

    if-eqz v4, :cond_f7

    .line 1655
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {v4, v2, v3}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v4

    if-eqz v4, :cond_f7

    .line 1658
    invoke-virtual {v4}, Landroid/telephony/NetworkRegistrationInfo;->getDataSpecificInfo()Landroid/telephony/DataSpecificRegistrationInfo;

    move-result-object v5

    if-eqz v5, :cond_f7

    .line 1659
    invoke-virtual {v5}, Landroid/telephony/DataSpecificRegistrationInfo;->getVopsSupportInfo()Landroid/telephony/VopsSupportInfo;

    move-result-object v6

    if-eqz v6, :cond_f7

    .line 1660
    invoke-virtual {v5}, Landroid/telephony/DataSpecificRegistrationInfo;->getVopsSupportInfo()Landroid/telephony/VopsSupportInfo;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/VopsSupportInfo;->isVopsSupported()Z

    move-result v5

    if-nez v5, :cond_f7

    iget-object v5, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 1662
    invoke-virtual {v4}, Landroid/telephony/NetworkRegistrationInfo;->getNetworkRegistrationState()I

    move-result v4

    .line 1661
    invoke-virtual {v5, v4}, Lcom/android/internal/telephony/data/DataConfigManager;->allowBringUpNetworkInNonVops(I)Z

    move-result v4

    if-nez v4, :cond_f7

    .line 1663
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->VOPS_NOT_SUPPORTED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1670
    :cond_f7
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v4

    .line 1669
    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v4

    if-nez v4, :cond_106

    .line 1671
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DEFAULT_DATA_UNSELECTED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1675
    :cond_106
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {v4}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v4

    if-eqz v4, :cond_11b

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataSettingsManager:Lcom/android/internal/telephony/data/DataSettingsManager;

    invoke-virtual {v4}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataRoamingEnabled()Z

    move-result v4

    if-nez v4, :cond_11b

    .line 1676
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->ROAMING_DISABLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1680
    :cond_11b
    iget-boolean v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPsRestricted:Z

    if-eqz v4, :cond_126

    if-ne v1, v3, :cond_126

    .line 1681
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_RESTRICTED_BY_NETWORK:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1685
    :cond_126
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/internal/telephony/ServiceStateTracker;->isPendingRadioPowerOffAfterDataOff()Z

    move-result v4

    if-eqz v4, :cond_137

    .line 1686
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->PENDING_TEAR_DOWN_ALL:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    :cond_137
    if-ne v1, v3, :cond_154

    .line 1692
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1693
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/internal/telephony/ServiceStateTracker;->getDesiredPowerState()Z

    move-result v4

    if-eqz v4, :cond_14f

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v4, v4, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 1694
    invoke-interface {v4}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v4

    if-eq v4, v3, :cond_154

    .line 1695
    :cond_14f
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->RADIO_POWER_OFF:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1699
    :cond_154
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/internal/telephony/ServiceStateTracker;->getPowerStateFromCarrier()Z

    move-result v4

    if-nez v4, :cond_165

    .line 1700
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->RADIO_DISABLED_BY_CARRIER:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1704
    :cond_165
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataServiceBound:Landroid/util/SparseBooleanArray;

    invoke-virtual {v4, v1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v4

    if-nez v4, :cond_172

    .line 1705
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_SERVICE_NOT_READY:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1709
    :cond_172
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->isInCdmaEcm()Z

    move-result v4

    if-eqz v4, :cond_17f

    .line 1710
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->CDMA_EMERGENCY_CALLBACK_MODE:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1714
    :cond_17f
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->isOnlySingleDataNetworkAllowed(I)Z

    move-result v4

    if-eqz v4, :cond_1a5

    .line 1715
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/data/DataNetworkController;->hasCapabilityExemptsFromSinglePdnRule([I)Z

    move-result v4

    if-nez v4, :cond_1a5

    .line 1717
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda22;

    invoke-direct {v5, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda22;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    .line 1718
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v4

    if-eqz v4, :cond_1a5

    .line 1720
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->ONLY_ALLOWED_SINGLE_NETWORK:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1725
    :cond_1a5
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataSettingsManager:Lcom/android/internal/telephony/data/DataSettingsManager;

    invoke-virtual {v4}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataInitialized()Z

    move-result v4

    if-eqz v4, :cond_1c3

    .line 1726
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataSettingsManager:Lcom/android/internal/telephony/data/DataSettingsManager;

    .line 1727
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getApnTypeNetworkCapability()I

    move-result v5

    .line 1726
    invoke-static {v5}, Lcom/android/internal/telephony/data/DataUtils;->networkCapabilityToApnType(I)I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataEnabled(I)Z

    move-result v4

    if-nez v4, :cond_1c8

    .line 1728
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_DISABLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    goto :goto_1c8

    .line 1731
    :cond_1c3
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_SETTINGS_NOT_READY:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1735
    :cond_1c8
    :goto_1c8
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataEvaluation;->containsDisallowedReasons()Z

    move-result v4

    if-nez v4, :cond_1f0

    .line 1736
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->NORMAL:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    .line 1738
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataSettingsManager:Lcom/android/internal/telephony/data/DataSettingsManager;

    invoke-virtual {v4}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataEnabled()Z

    move-result v4

    if-nez v4, :cond_23b

    const/4 v4, 0x0

    .line 1739
    invoke-virtual {p1, v4}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v4

    if-eqz v4, :cond_23b

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataSettingsManager:Lcom/android/internal/telephony/data/DataSettingsManager;

    .line 1740
    invoke-virtual {v4, v2}, Lcom/android/internal/telephony/data/DataSettingsManager;->isMobileDataPolicyEnabled(I)Z

    move-result v2

    if-eqz v2, :cond_23b

    .line 1745
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->MMS_REQUEST:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    goto :goto_23b

    .line 1747
    :cond_1f0
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataEvaluation;->containsHardDisallowedReasons()Z

    move-result v4

    if-nez v4, :cond_23b

    .line 1748
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mTelecomManager:Landroid/telecom/TelecomManager;

    invoke-virtual {v4}, Landroid/telecom/TelecomManager;->isInEmergencyCall()Z

    move-result v4

    if-nez v4, :cond_206

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->isInEcm()Z

    move-result v4

    if-eqz v4, :cond_212

    .line 1749
    :cond_206
    invoke-virtual {p1, v3}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v4

    if-eqz v4, :cond_212

    .line 1751
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->EMERGENCY_SUPL:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    goto :goto_23b

    :cond_212
    const/16 v4, 0xd

    .line 1752
    invoke-virtual {p1, v4}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v4

    if-nez v4, :cond_226

    .line 1754
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->isValidRestrictedRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result v4

    if-eqz v4, :cond_226

    .line 1757
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->RESTRICTED_REQUEST:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    goto :goto_23b

    :cond_226
    if-ne v1, v2, :cond_22e

    .line 1760
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->UNMETERED_USAGE:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    goto :goto_23b

    :cond_22e
    if-ne v1, v3, :cond_23b

    .line 1762
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->isMeteredRequest()Z

    move-result v2

    if-nez v2, :cond_23b

    .line 1763
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->UNMETERED_USAGE:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    .line 1769
    :cond_23b
    :goto_23b
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataNetworkType(I)I

    move-result v2

    if-nez v2, :cond_249

    if-ne v1, v3, :cond_249

    .line 1774
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getVoiceNetworkType()I

    move-result v2

    :cond_249
    move v6, v2

    .line 1776
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    .line 1778
    invoke-virtual {v2}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result v7

    .line 1779
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->isEsimBootStrapProvisioningActivated()Z

    move-result v8

    .line 1782
    invoke-virtual {p2}, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->isConditionBased()Z

    move-result v9

    move-object v5, p1

    .line 1777
    invoke-virtual/range {v4 .. v9}, Lcom/android/internal/telephony/data/DataProfileManager;->getDataProfileForNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;IZZZ)Landroid/telephony/data/DataProfile;

    move-result-object v2

    if-nez v2, :cond_267

    .line 1784
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->NO_SUITABLE_DATA_PROFILE:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    goto :goto_286

    .line 1785
    :cond_267
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->NEW_REQUEST:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    if-ne p2, v4, :cond_279

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;

    .line 1788
    invoke-virtual {v4, p1, v1}, Lcom/android/internal/telephony/data/DataRetryManager;->isSimilarNetworkRequestRetryScheduled(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;I)Z

    move-result v4

    if-eqz v4, :cond_279

    .line 1790
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->RETRY_SCHEDULED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    goto :goto_286

    .line 1791
    :cond_279
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;

    invoke-virtual {v4, v2, v1}, Lcom/android/internal/telephony/data/DataRetryManager;->isDataProfileThrottled(Landroid/telephony/data/DataProfile;I)Z

    move-result v4

    if-eqz v4, :cond_286

    .line 1792
    sget-object v4, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_THROTTLED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v4}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    .line 1796
    :cond_286
    :goto_286
    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->mtkEvaluateNetworkRequest(Lcom/android/internal/telephony/data/DataEvaluation;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;I)V

    .line 1798
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataEvaluation;->containsDisallowedReasons()Z

    move-result v4

    if-nez v4, :cond_2ab

    if-ne v1, v3, :cond_2a8

    .line 1800
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->isEsimBootStrapProvisioningActivated()Z

    move-result v3

    if-eqz v3, :cond_2a8

    .line 1801
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->isEsimBootStrapMaxDataLimitReached()Z

    move-result v3

    if-eqz v3, :cond_2a8

    .line 1802
    const-string v2, "BootStrap Sim Data Usage limit reached"

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 1803
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->DATA_LIMIT_REACHED:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataDisallowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)V

    goto :goto_2ab

    .line 1805
    :cond_2a8
    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataEvaluation;->setCandidateDataProfile(Landroid/telephony/data/DataProfile;)V

    .line 1809
    :cond_2ab
    :goto_2ab
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->setEvaluation(Lcom/android/internal/telephony/data/DataEvaluation;)V

    .line 1811
    sget-object v2, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->EXTERNAL_QUERY:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    if-eq p2, v2, :cond_2eb

    .line 1812
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", network type="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1813
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataNetworkType(I)I

    move-result v2

    invoke-static {v2}, Landroid/telephony/TelephonyManager;->getNetworkTypeName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", reg state="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    .line 1816
    invoke-virtual {p0, v2, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataRegistrationState(Landroid/telephony/ServiceState;I)I

    move-result v1

    .line 1815
    invoke-static {v1}, Landroid/telephony/NetworkRegistrationInfo;->registrationStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1812
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    :cond_2eb
    return-object v0
.end method

.method public blacklist getCongestedOverrideNetworkTypes()Ljava/util/Set;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 4111
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mCongestedOverrideNetworkTypes:Ljava/util/Set;

    return-object p0
.end method

.method public blacklist getDataActivity()I
    .registers 1

    .line 4152
    iget p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataActivity:I

    return p0
.end method

.method public blacklist getDataConfigManager()Lcom/android/internal/telephony/data/DataConfigManager;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 4058
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    return-object p0
.end method

.method public blacklist getDataNetworkByInterface(Ljava/lang/String;)Lcom/android/internal/telephony/data/DataNetwork;
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2586
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda1;-><init>()V

    .line 2587
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    .line 2589
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 2591
    invoke-interface {p0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p0

    const/4 p1, 0x0

    .line 2592
    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/internal/telephony/data/DataNetwork;

    return-object p0
.end method

.method protected blacklist getDataNetworkType(I)I
    .registers 3

    .line 4122
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mServiceState:Landroid/telephony/ServiceState;

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object p0

    if-eqz p0, :cond_e

    .line 4125
    invoke-virtual {p0}, Landroid/telephony/NetworkRegistrationInfo;->getAccessNetworkTechnology()I

    move-result p0

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public blacklist getDataProfileManager()Lcom/android/internal/telephony/data/DataProfileManager;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 4066
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataProfileManager:Lcom/android/internal/telephony/data/DataProfileManager;

    return-object p0
.end method

.method protected blacklist getDataRegistrationState(Landroid/telephony/ServiceState;I)I
    .registers 3
    .param p1    # Landroid/telephony/ServiceState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 p0, 0x2

    .line 4139
    invoke-virtual {p1, p0, p2}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object p0

    if-eqz p0, :cond_c

    .line 4142
    invoke-virtual {p0}, Landroid/telephony/NetworkRegistrationInfo;->getRegistrationState()I

    move-result p0

    return p0

    :cond_c
    const/4 p0, 0x4

    return p0
.end method

.method public blacklist getDataRetryManager()Lcom/android/internal/telephony/data/DataRetryManager;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 4082
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataRetryManager:Lcom/android/internal/telephony/data/DataRetryManager;

    return-object p0
.end method

.method public blacklist getDataServicePackages()Ljava/util/List;
    .registers 4
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 4319
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 4320
    :goto_6
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataServiceManagers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_20

    .line 4321
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataServiceManagers:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/DataServiceManager;

    invoke-virtual {v2}, Lcom/android/internal/telephony/data/DataServiceManager;->getDataServicePackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_20
    return-object v0
.end method

.method public blacklist getDataSettingsManager()Lcom/android/internal/telephony/data/DataSettingsManager;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 4074
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataSettingsManager:Lcom/android/internal/telephony/data/DataSettingsManager;

    return-object p0
.end method

.method public blacklist getInternetDataDisallowedReasons()Ljava/util/List;
    .registers 5
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;",
            ">;"
        }
    .end annotation

    .line 1573
    new-instance v0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    new-instance v1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/16 v2, 0xc

    .line 1575
    invoke-virtual {v1, v2}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    .line 1576
    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-direct {v0, v1, v2, v3}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;-><init>(Landroid/net/NetworkRequest;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 1577
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->EXTERNAL_QUERY:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->evaluateNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)Lcom/android/internal/telephony/data/DataEvaluation;

    move-result-object p0

    .line 1579
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataEvaluation;->getDataDisallowedReasons()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getInternetDataNetworkState()I
    .registers 1

    .line 4311
    iget p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mInternetDataNetworkState:I

    return p0
.end method

.method public blacklist getInternetEvaluation(Z)Lcom/android/internal/telephony/data/DataEvaluation;
    .registers 6
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1511
    new-instance v0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    new-instance v1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/16 v2, 0xc

    .line 1513
    invoke-virtual {v1, v2}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    .line 1514
    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-direct {v0, v1, v2, v3}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;-><init>(Landroid/net/NetworkRequest;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 1517
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v1}, Lcom/android/internal/telephony/flags/FeatureFlags;->ignoreExistingNetworksForInternetAllowedChecking()Z

    move-result v1

    if-eqz v1, :cond_22

    if-nez p1, :cond_3b

    :cond_22
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    .line 1519
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda19;

    invoke-direct {v1, v0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda19;-><init>(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_3b

    .line 1522
    new-instance p0, Lcom/android/internal/telephony/data/DataEvaluation;

    sget-object p1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->EXTERNAL_QUERY:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataEvaluation;-><init>(Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)V

    return-object p0

    .line 1528
    :cond_3b
    sget-object p1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->EXTERNAL_QUERY:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->evaluateNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)Lcom/android/internal/telephony/data/DataEvaluation;

    move-result-object p1

    .line 1530
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->ONLY_ALLOWED_SINGLE_NETWORK:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/data/DataEvaluation;->containsOnly(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result v1

    if-eqz v1, :cond_7f

    .line 1531
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getPriority()I

    move-result v0

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda20;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda20;-><init>()V

    .line 1532
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda21;

    invoke-direct {v1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda21;-><init>()V

    .line 1533
    invoke-static {v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->max(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object p0

    const/4 v1, 0x0

    .line 1534
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-le v0, p0, :cond_7f

    .line 1537
    sget-object p0, Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;->NORMAL:Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/DataEvaluation;->addDataAllowedReason(Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    :cond_7f
    return-object p1
.end method

.method protected blacklist getProfileID(I)I
    .registers 3

    .line 0
    if-eqz p1, :cond_3b

    const/4 p0, 0x1

    if-eq p1, p0, :cond_38

    const/4 v0, 0x2

    if-eq p1, v0, :cond_37

    const/4 p0, 0x3

    if-eq p1, p0, :cond_37

    const/4 p0, 0x4

    if-eq p1, p0, :cond_36

    const/4 v0, 0x5

    if-eq p1, v0, :cond_35

    const/16 p0, 0x9

    if-eq p1, p0, :cond_33

    const/16 p0, 0xa

    if-eq p1, p0, :cond_30

    const/16 p0, 0x17

    if-eq p1, p0, :cond_2d

    const/16 p0, 0x1e

    if-eq p1, p0, :cond_2a

    const/16 p0, 0x1f

    if-eq p1, p0, :cond_27

    const/4 p0, 0x0

    return p0

    :cond_27
    const/16 p0, 0x3ef

    return p0

    :cond_2a
    const/16 p0, 0x3f0

    return p0

    :cond_2d
    const/16 p0, 0x3f1

    return p0

    :cond_30
    const/16 p0, 0x3ec

    return p0

    :cond_33
    const/16 p0, 0x3ed

    :cond_35
    return p0

    :cond_36
    return v0

    :cond_37
    return p0

    :cond_38
    const/16 p0, 0x3ea

    return p0

    :cond_3b
    const/16 p0, 0x3e9

    return p0
.end method

.method protected blacklist getRetrySetupAfterDisconnect(Lcom/android/internal/telephony/data/DataNetwork;I)J
    .registers 3
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4563
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->getRetrySetupAfterDisconnectMillis()J

    move-result-wide p0

    return-wide p0
.end method

.method public blacklist getSubscriptionPlans()Ljava/util/List;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionPlan;",
            ">;"
        }
    .end annotation

    .line 4091
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubscriptionPlans:Ljava/util/List;

    return-object p0
.end method

.method public blacklist getUnmeteredOverrideNetworkTypes()Ljava/util/Set;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 4101
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mUnmeteredOverrideNetworkTypes:Ljava/util/Set;

    return-object p0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 8
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1150
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x10

    const/4 v2, 0x0

    const/4 v3, 0x5

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_226

    .line 1294
    :pswitch_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->loge(Ljava/lang/String;)V

    goto/16 :goto_225

    .line 1201
    :pswitch_22
    sget-object p1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->TAC_CHANGED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v3, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    sget-wide v0, Lcom/android/internal/telephony/data/DataNetworkController;->REEVALUATE_UNSATISFIED_NETWORK_REQUESTS_TAC_CHANGED_DELAY_MILLIS:J

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto/16 :goto_225

    .line 1181
    :pswitch_2f
    sget-object p1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->SLICE_CONFIG_CHANGED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v3, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_225

    .line 1257
    :pswitch_3a
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 1258
    iget v1, p1, Landroid/os/Message;->arg2:I

    if-eqz v1, :cond_42

    move v1, v4

    goto :goto_43

    :cond_42
    move v1, v2

    .line 1259
    :goto_43
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [I

    .line 1261
    const-string v3, ","

    const-string v5, ", networkTypes="

    if-ne v0, v4, :cond_a7

    .line 1262
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unmetered subscription override: override="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1263
    invoke-static {p1}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v4

    new-instance v5, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda8;

    invoke-direct {v5}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda8;-><init>()V

    .line 1264
    invoke-interface {v4, v5}, Ljava/util/stream/IntStream;->mapToObj(Ljava/util/function/IntFunction;)Ljava/util/stream/Stream;

    move-result-object v4

    .line 1265
    invoke-static {v3}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1262
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 1266
    array-length v0, p1

    :goto_7f
    if-ge v2, v0, :cond_9b

    aget v3, p1, v2

    if-eqz v1, :cond_8f

    .line 1268
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mUnmeteredOverrideNetworkTypes:Ljava/util/Set;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_98

    .line 1270
    :cond_8f
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mUnmeteredOverrideNetworkTypes:Ljava/util/Set;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :goto_98
    add-int/lit8 v2, v2, 0x1

    goto :goto_7f

    .line 1273
    :cond_9b
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance p1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda9;

    invoke-direct {p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda9;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    goto/16 :goto_225

    :cond_a7
    const/4 v4, 0x2

    if-ne v0, v4, :cond_104

    .line 1276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Congested subscription override: override="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1277
    invoke-static {p1}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v4

    new-instance v5, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda8;

    invoke-direct {v5}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda8;-><init>()V

    .line 1278
    invoke-interface {v4, v5}, Ljava/util/stream/IntStream;->mapToObj(Ljava/util/function/IntFunction;)Ljava/util/stream/Stream;

    move-result-object v4

    .line 1279
    invoke-static {v3}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1276
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 1280
    array-length v0, p1

    :goto_dc
    if-ge v2, v0, :cond_f8

    aget v3, p1, v2

    if-eqz v1, :cond_ec

    .line 1282
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mCongestedOverrideNetworkTypes:Ljava/util/Set;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_f5

    .line 1284
    :cond_ec
    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mCongestedOverrideNetworkTypes:Ljava/util/Set;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :goto_f5
    add-int/lit8 v2, v2, 0x1

    goto :goto_dc

    .line 1287
    :cond_f8
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance p1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda10;

    invoke-direct {p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda10;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    goto/16 :goto_225

    .line 1290
    :cond_104
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown override mask: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->loge(Ljava/lang/String;)V

    goto/16 :goto_225

    .line 1249
    :pswitch_11a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [Landroid/telephony/SubscriptionPlan;

    .line 1250
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Subscription plans changed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 1251
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubscriptionPlans:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1252
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mSubscriptionPlans:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1253
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    new-instance p1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda7;

    invoke-direct {p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda7;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    goto/16 :goto_225

    .line 1246
    :pswitch_150
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    if-eqz p1, :cond_157

    move v2, v4

    :cond_157
    invoke-direct {p0, v0, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->onEvaluatePreferredTransport(IZ)V

    goto/16 :goto_225

    .line 1237
    :pswitch_15c
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->isInEcm()Z

    move-result p1

    if-eqz p1, :cond_16f

    .line 1238
    sget-object p1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->EMERGENCY_CALL_CHANGED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_225

    .line 1241
    :cond_16f
    sget-object p1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->EMERGENCY_CALL_CHANGED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v3, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_225

    .line 1152
    :pswitch_17a
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->onRegisterAllEvents()V

    goto/16 :goto_225

    .line 1171
    :pswitch_17f
    sget-object p1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->VOICE_CALL_ENDED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1176
    invoke-virtual {p0, v3, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    sget-wide v0, Lcom/android/internal/telephony/data/DataNetworkController;->REEVALUATE_UNSATISFIED_NETWORK_REQUESTS_AFTER_CALL_END_DELAY_MILLIS:J

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto/16 :goto_225

    .line 1234
    :pswitch_193
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->onServiceStateChanged()V

    goto/16 :goto_225

    .line 1162
    :pswitch_198
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    .line 1163
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onReevaluateExistingDataNetworks(Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)V

    goto/16 :goto_225

    .line 1231
    :pswitch_1a1
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->onSubscriptionChanged()V

    goto/16 :goto_225

    .line 1228
    :pswitch_1a6
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto/16 :goto_225

    .line 1219
    :pswitch_1b1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;

    .line 1220
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkControllerCallbacks:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1222
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_225

    .line 1223
    new-instance p0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda6;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda6;-><init>(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    goto :goto_225

    .line 1216
    :pswitch_1cb
    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onTearDownAllDataNetworks(I)V

    goto :goto_225

    .line 1212
    :pswitch_1d1
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 1213
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onSimStateChanged(I)V

    goto :goto_225

    .line 1206
    :pswitch_1d7
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1207
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1208
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 1209
    invoke-direct {p0, v0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onDataServiceBindingChanged(IZ)V

    goto :goto_225

    .line 1194
    :pswitch_1ef
    iput-boolean v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPsRestricted:Z

    .line 1195
    sget-object p1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->DATA_RESTRICTED_CHANGED:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v3, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_225

    .line 1191
    :pswitch_1fb
    iput-boolean v4, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPsRestricted:Z

    goto :goto_225

    .line 1158
    :pswitch_1fe
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    .line 1159
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onReevaluateUnsatisfiedNetworkRequests(Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)V

    goto :goto_225

    .line 1185
    :pswitch_206
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1186
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_225

    .line 1187
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, [I

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onSrvccStateChanged([I)V

    goto :goto_225

    .line 1166
    :pswitch_216
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onRemoveNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    goto :goto_225

    .line 1155
    :pswitch_21e
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->onAddNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    :cond_225
    :goto_225
    return-void

    :pswitch_data_226
    .packed-switch 0x2
        :pswitch_21e
        :pswitch_216
        :pswitch_206
        :pswitch_1fe
        :pswitch_1fb
        :pswitch_1ef
        :pswitch_1d7
        :pswitch_1d1
        :pswitch_a
        :pswitch_a
        :pswitch_1cb
        :pswitch_1b1
        :pswitch_1a6
        :pswitch_1a1
        :pswitch_198
        :pswitch_193
        :pswitch_17f
        :pswitch_17a
        :pswitch_15c
        :pswitch_150
        :pswitch_11a
        :pswitch_3a
        :pswitch_2f
        :pswitch_22
    .end packed-switch
.end method

.method public blacklist isEsimBootStrapProvisioningActivated()Z
    .registers 3

    .line 2601
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->esimBootstrapProvisioningFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 2605
    :cond_a
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v0

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 2606
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    if-eqz p0, :cond_22

    .line 2608
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getProfileClass()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_22

    move v1, v0

    :cond_22
    return v1
.end method

.method public blacklist isInternetDataAllowed(Z)Z
    .registers 2

    .line 1498
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->getInternetEvaluation(Z)Lcom/android/internal/telephony/data/DataEvaluation;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataEvaluation;->containsDisallowedReasons()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public blacklist isInternetNetwork(I)Z
    .registers 4

    .line 2488
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/data/DataNetwork;

    .line 2489
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetwork;->getId()I

    move-result v1

    if-ne v1, p1, :cond_6

    .line 2490
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetwork;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 2491
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetwork;->isInternetSupported()Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_26
    const/4 p0, 0x0

    return p0
.end method

.method public blacklist isInternetUnmetered()Z
    .registers 2

    .line 1547
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda23;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda23;-><init>()V

    .line 1548
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda24;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda24;-><init>()V

    .line 1549
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda25;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda25;-><init>()V

    .line 1550
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->allMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public blacklist isNetworkRequestExisting(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2575
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method protected blacklist logl(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4392
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    .line 4393
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method protected blacklist mtkEvaluateDataNetwork(Lcom/android/internal/telephony/data/DataEvaluation;Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;I)V
    .registers 5
    .param p1    # Lcom/android/internal/telephony/data/DataEvaluation;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 0
    return-void
.end method

.method protected blacklist mtkEvaluateNetworkRequest(Lcom/android/internal/telephony/data/DataEvaluation;Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;I)V
    .registers 5
    .param p1    # Lcom/android/internal/telephony/data/DataEvaluation;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 0
    return-void
.end method

.method protected blacklist onRegisterAllEvents()V
    .registers 6

    .line 1044
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1045
    const-string v1, "android.telephony.action.SIM_CARD_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1046
    const-string v1, "android.telephony.action.SIM_APPLICATION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1047
    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 1049
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$6;

    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-direct {v1, p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController$6;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/AccessNetworksManager;->registerCallback(Lcom/android/internal/telephony/data/AccessNetworksManager$AccessNetworksManagerCallback;)V

    .line 1071
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mNetworkPolicyManager:Landroid/net/NetworkPolicyManager;

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$7;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$7;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-virtual {v0, v1}, Landroid/net/NetworkPolicyManager;->registerSubscriptionCallback(Landroid/net/NetworkPolicyManager$SubscriptionCallback;)V

    .line 1087
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, p0, v1, v4}, Lcom/android/internal/telephony/ServiceStateTracker;->registerForServiceStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1089
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$8;

    new-instance v3, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-direct {v2, p0, v3}, Lcom/android/internal/telephony/data/DataNetworkController$8;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataConfigManager;->registerCallback(Lcom/android/internal/telephony/data/DataConfigManager$DataConfigManagerCallback;)V

    .line 1099
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    const/4 v2, 0x6

    invoke-virtual {v0, p0, v2, v4}, Lcom/android/internal/telephony/ServiceStateTracker;->registerForPsRestrictedEnabled(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1101
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    const/4 v2, 0x7

    invoke-virtual {v0, p0, v2, v4}, Lcom/android/internal/telephony/ServiceStateTracker;->registerForPsRestrictedDisabled(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1103
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    const/16 v2, 0x19

    invoke-virtual {v0, p0, v2, v4}, Lcom/android/internal/telephony/ServiceStateTracker;->registerForAreaCodeChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1104
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    const/16 v2, 0x14

    invoke-virtual {v0, p0, v2, v4}, Lcom/android/internal/telephony/Phone;->registerForEmergencyCallToggle(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1105
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataServiceManagers:Landroid/util/SparseArray;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/data/DataServiceManager;

    const/16 v2, 0x8

    .line 1106
    invoke-virtual {v0, p0, v2}, Lcom/android/internal/telephony/data/DataServiceManager;->registerForServiceBindingChanged(Landroid/os/Handler;I)V

    .line 1108
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {v0, p0, v1, v4}, Lcom/android/internal/telephony/ServiceStateTracker;->registerForServiceStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1110
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataServiceManagers:Landroid/util/SparseArray;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/data/DataServiceManager;

    .line 1111
    invoke-virtual {v0, p0, v2}, Lcom/android/internal/telephony/data/DataServiceManager;->registerForServiceBindingChanged(Landroid/os/Handler;I)V

    .line 1113
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/telephony/TelephonyRegistryManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyRegistryManager;

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$9;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/data/DataNetworkController$9;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    .line 1114
    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyRegistryManager;->addOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;Ljava/util/concurrent/Executor;)V

    .line 1121
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetworkController;->hasCalling()Z

    move-result v0

    if-eqz v0, :cond_da

    .line 1127
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v0

    const/16 v1, 0x12

    invoke-virtual {v0, p0, v1, v4}, Lcom/android/internal/telephony/CallTracker;->registerForVoiceCallEnded(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1129
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_da

    .line 1130
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v0

    invoke-virtual {v0, p0, v1, v4}, Lcom/android/internal/telephony/CallTracker;->registerForVoiceCallEnded(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1134
    :cond_da
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/16 v1, 0x18

    invoke-interface {v0, p0, v1, v4}, Lcom/android/internal/telephony/CommandsInterface;->registerForSlicingConfigChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1135
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/4 v1, 0x4

    invoke-interface {v0, p0, v1, v4}, Lcom/android/internal/telephony/CommandsInterface;->registerForSrvccStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1137
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getLinkBandwidthEstimator()Lcom/android/internal/telephony/data/LinkBandwidthEstimator;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$10;

    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;)V

    invoke-direct {v1, p0, v2}, Lcom/android/internal/telephony/data/DataNetworkController$10;-><init>(Lcom/android/internal/telephony/data/DataNetworkController;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/LinkBandwidthEstimator;->registerCallback(Lcom/android/internal/telephony/data/LinkBandwidthEstimator$LinkBandwidthEstimatorCallback;)V

    return-void
.end method

.method protected blacklist onRemoveNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2545
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    .line 2546
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 2547
    invoke-interface {p1}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p1

    const/4 v0, 0x0

    .line 2548
    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    if-eqz p1, :cond_5d

    .line 2549
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mAllNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    goto :goto_5d

    :cond_25
    const/4 v0, 0x4

    .line 2554
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 2555
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mImsThrottleCounter:Lcom/android/internal/telephony/SlidingWindowEventCounter;

    invoke-virtual {v0}, Lcom/android/internal/telephony/SlidingWindowEventCounter;->addOccurrence()Z

    .line 2556
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getCapabilities()[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mLastReleasedImsRequestCapabilities:[I

    const/4 v0, 0x1

    .line 2557
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mLastImsOperationIsRelease:Z

    .line 2560
    :cond_3a
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getAttachedNetwork()Lcom/android/internal/telephony/data/DataNetwork;

    move-result-object v0

    if-eqz v0, :cond_48

    .line 2561
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getAttachedNetwork()Lcom/android/internal/telephony/data/DataNetwork;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/android/internal/telephony/data/DataNetwork;->detachNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Z)V

    .line 2564
    :cond_48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRemoveNetworkRequest: Removed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    return-void

    .line 2550
    :cond_5d
    :goto_5d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRemoveNetworkRequest: Network request does not exist. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->loge(Ljava/lang/String;)V

    return-void
.end method

.method protected blacklist onSatisfyNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1344
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getState()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1c

    .line 1345
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Already satisfied. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->logv(Ljava/lang/String;)V

    return-void

    .line 1351
    :cond_1c
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->findCompatibleDataNetworkAndAttach(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result v0

    if-eqz v0, :cond_23

    return-void

    .line 1358
    :cond_23
    sget-object v0, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->NEW_REQUEST:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->evaluateNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;)Lcom/android/internal/telephony/data/DataEvaluation;

    move-result-object p1

    .line 1360
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataEvaluation;->containsDisallowedReasons()Z

    move-result v0

    if-nez v0, :cond_3e

    .line 1361
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataEvaluation;->getCandidateDataProfile()Landroid/telephony/data/DataProfile;

    move-result-object v0

    if-eqz v0, :cond_51

    const/4 v1, 0x0

    .line 1364
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataEvaluation;->getDataAllowedReason()Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;

    move-result-object p1

    .line 1363
    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->setupDataNetwork(Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataRetryManager$DataSetupRetryEntry;Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;)V

    goto :goto_51

    .line 1366
    :cond_3e
    sget-object v0, Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;->ONLY_ALLOWED_SINGLE_NETWORK:Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataEvaluation;->contains(Lcom/android/internal/telephony/data/DataEvaluation$DataDisallowedReason;)Z

    move-result p1

    if-eqz p1, :cond_51

    const/16 p1, 0x10

    .line 1370
    sget-object v0, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->SINGLE_DATA_NETWORK_ARBITRATION:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_51
    :goto_51
    return-void
.end method

.method protected blacklist onSimAbsent()V
    .registers 3

    .line 3612
    const-string v0, "onSimAbsent"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->log(Ljava/lang/String;)V

    const/16 v0, 0x10

    .line 3613
    sget-object v1, Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;->SIM_REMOVAL:Lcom/android/internal/telephony/data/DataEvaluation$DataEvaluationReason;

    invoke-virtual {p0, v0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public blacklist registerDataNetworkControllerCallback(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 3
    .param p1    # Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/16 v0, 0xd

    .line 4162
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public blacklist removeNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V
    .registers 3
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x3

    .line 2538
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public blacklist requestNetworkValidation(ILjava/util/function/Consumer;)V
    .registers 6
    .param p2    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 4337
    invoke-static {p1}, Lcom/android/internal/telephony/data/DataUtils;->networkCapabilityToApnType(I)I

    move-result v0

    const/4 v1, 0x2

    .line 4342
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-nez v0, :cond_2f

    .line 4339
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestNetworkValidation: the capability is not an apn type based. capability:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->loge(Ljava/lang/String;)V

    .line 4341
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p0, Lcom/android/internal/telephony/data/DataNetwork$$ExternalSyntheticLambda10;

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/data/DataNetwork$$ExternalSyntheticLambda10;-><init>(Ljava/util/function/Consumer;)V

    invoke-static {p0}, Lcom/android/internal/util/FunctionalUtils;->ignoreRemoteException(Lcom/android/internal/util/FunctionalUtils$RemoteExceptionIgnoringConsumer;)Ljava/util/function/Consumer;

    move-result-object p0

    .line 4342
    invoke-interface {p0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 4347
    :cond_2f
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetworkController;->mDataNetworkList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda17;

    invoke-direct {v2, p1}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda17;-><init>(I)V

    .line 4348
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 4350
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p1

    .line 4352
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_51

    .line 4354
    new-instance p0, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda18;

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/data/DataNetworkController$$ExternalSyntheticLambda18;-><init>(Ljava/util/function/Consumer;)V

    invoke-interface {p1, p0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    goto :goto_65

    .line 4357
    :cond_51
    const-string p1, "requestNetworkValidation: No matching DataNetwork was found"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataNetworkController;->loge(Ljava/lang/String;)V

    .line 4358
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p0, Lcom/android/internal/telephony/data/DataNetwork$$ExternalSyntheticLambda10;

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/data/DataNetwork$$ExternalSyntheticLambda10;-><init>(Ljava/util/function/Consumer;)V

    invoke-static {p0}, Lcom/android/internal/util/FunctionalUtils;->ignoreRemoteException(Lcom/android/internal/util/FunctionalUtils$RemoteExceptionIgnoringConsumer;)Ljava/util/function/Consumer;

    move-result-object p0

    .line 4359
    invoke-interface {p0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :goto_65
    return-void
.end method

.method protected blacklist resetMdDataRetryCount(Landroid/telephony/data/ApnSetting;)V
    .registers 2

    .line 0
    return-void
.end method

.method protected blacklist shouldHandRoamingTypeChanged(II)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected blacklist shouldIgnoreHandover(Lcom/android/internal/telephony/data/DataNetwork;)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public blacklist tearDownAllDataNetworks(I)V
    .registers 4

    const/16 v0, 0xc

    const/4 v1, 0x0

    .line 4181
    invoke-virtual {p0, v0, p1, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public blacklist unregisterDataNetworkControllerCallback(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V
    .registers 3
    .param p1    # Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/16 v0, 0xe

    .line 4172
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
