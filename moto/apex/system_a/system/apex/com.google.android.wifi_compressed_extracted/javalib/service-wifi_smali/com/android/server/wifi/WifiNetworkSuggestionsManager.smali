.class public Lcom/android/server/wifi/WifiNetworkSuggestionsManager;
.super Ljava/lang/Object;
.source "WifiNetworkSuggestionsManager.java"


# static fields
.field public static final DEFAULT_LINGER_DELAY_MS:I = 0x7530

.field public static final EXTRA_PACKAGE_NAME:Ljava/lang/String; = "com.android.server.wifi.extra.NetworkSuggestion.PACKAGE_NAME"

.field public static final EXTRA_UID:Ljava/lang/String; = "com.android.server.wifi.extra.NetworkSuggestion.UID"

.field public static final NOTIFICATION_USER_ALLOWED_APP_INTENT_ACTION:Ljava/lang/String; = "com.android.server.wifi.action.NetworkSuggestion.USER_ALLOWED_APP"

.field public static final NOTIFICATION_USER_DISALLOWED_APP_INTENT_ACTION:Ljava/lang/String; = "com.android.server.wifi.action.NetworkSuggestion.USER_DISALLOWED_APP"

.field public static final NOTIFICATION_USER_DISMISSED_INTENT_ACTION:Ljava/lang/String; = "com.android.server.wifi.action.NetworkSuggestion.USER_DISMISSED"


# instance fields
.field private final mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

.field private final mActiveScanResultMatchInfoWithBssid:Ljava/util/Map;

.field private final mActiveScanResultMatchInfoWithNoBssid:Ljava/util/Map;

.field private final mActivityManager:Landroid/app/ActivityManager;

.field private final mAppOps:Landroid/app/AppOpsManager;

.field private final mAppOpsChangedListenerPerApp:Ljava/util/Map;

.field private final mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private final mBuildProperties:Lcom/android/server/wifi/BuildProperties;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mCrossCarrierProvidersSet:Ljava/util/Set;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mHandler:Lcom/android/server/wifi/RunnerHandler;

.field private mHasNewDataToSerialize:Z

.field private final mIntentFilter:Landroid/content/IntentFilter;

.field private mIsDeviceShuttingDown:Z

.field private mIsLastUserApprovalUiDialog:Z

.field private final mListeners:Ljava/util/List;

.field private final mLruConnectionTracker:Lcom/android/server/wifi/util/LruConnectionTracker;

.field private final mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

.field private mNotificationUpdateTime:J

.field private final mPasspointInfo:Ljava/util/Map;

.field private final mResources:Landroid/content/res/Resources;

.field private final mSuggestionStatusListenerPerApp:Ljava/util/HashMap;

.field private final mSuggestionUserApprovalStatusListenerPerApp:Ljava/util/HashMap;

.field private mUserDataLoaded:Z

.field private mVerboseLoggingEnabled:Z

.field private final mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiKeyStore:Lcom/android/server/wifi/WifiKeyStore;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;


# direct methods
.method public static synthetic $r8$lambda$130Xj2gR4a1_zJpc9OLLwUsrZVA(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)I
    .registers 1

    .line 1084
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$3GXutFYYHzjYAz6dIl7TJI1p-M0(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->lambda$getWifiConfigForMatchedNetworkSuggestionsSharedWithUser$10(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$3j2K2DEEqIJLg3yogHT9kuEHaec(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Ljava/lang/String;Ljava/util/Set;ILcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->lambda$onUserConnectChoiceSetForSuggestion$19(Ljava/lang/String;Ljava/util/Set;ILcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9iNqEPmnPIL7nm7Ne4ZflLzreds(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 2

    const/4 v0, 0x0

    .line 2501
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->anonymousIdentity:Ljava/lang/String;

    return-void
.end method

.method public static synthetic $r8$lambda$HRH3z3QCDf2gvLj5k8D-XFDUw6M(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 2

    .line 2039
    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    if-ne p1, p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$MnsmSD66jHKVSGadzEzN9t0GtU0(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->lambda$handleConnectionSuccess$13(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$NrHwjV04x2YnqeVFk-Q6tkdphPE(Ljava/lang/String;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 2

    .line 2802
    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoice:Ljava/lang/String;

    invoke-static {p1, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$NszNINvVWVCQfvftkwoc4KL1xb4(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Ljava/util/stream/Stream;
    .registers 1

    .line 2500
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VppAVT7eWpIPNoo4h-9NE8Fj8L0(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 1

    .line 1946
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->-$$Nest$misApproved(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Wv5dw-UWvHqYrzNTopCdKdHYrbU(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->lambda$shouldBeIgnoredBySecureSuggestionFromSameCarrier$16(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$YqR6RJmi1hDSi_AWb_x4f234NYE(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Ljava/util/stream/Stream;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->lambda$getAllNetworkSuggestions$5(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_5e9sNNNI5CmHNGyEDIJ0Ux0b2I(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Ljava/util/stream/Stream;
    .registers 1

    .line 2783
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$avGAjUbSAqTdhpv3O_dwtmFqmDw(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Ljava/lang/Integer;
    .registers 1

    .line 1669
    iget p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->maxSize:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$cFG0H1Wn2-ZuUi_4oU5frjvEpFA(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->lambda$removeInternal$4(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cQq4ZD3ULXahv1PDb7mDXCmWpz4(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Ljava/util/stream/Stream;
    .registers 1

    .line 2801
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$doRcKRgGzmRcfIbGn07ZISvXc3c(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Ljava/util/stream/Stream;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->lambda$getAllApprovedNetworkSuggestions$7(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$eh8Ni9KVB4nBRncuCRLltHtHTEs(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Z
    .registers 1

    .line 1598
    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->-$$Nest$misApproved(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$esY-h92xW_E3NINFwzpc7ofeuN8(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->lambda$new$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$lyON-GRMjYqPAeBhlpuyie8WhJs(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 2

    const/4 v0, 0x0

    .line 2804
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoice:Ljava/lang/String;

    const/4 v0, 0x0

    .line 2805
    iput v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoiceRssi:I

    return-void
.end method

.method public static synthetic $r8$lambda$tSettd17beKdpNZkZ_4Rc3mGvdg(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->lambda$handleConnectionSuccess$12(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$uVh8TJ7BI_eLxmXf5HpXzWJlbg0(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 1

    .line 2779
    iget-boolean p0, p0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    return p0
.end method

.method public static synthetic $r8$lambda$x28dXKStmg_XhS07RqhqExiTe9E(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;Landroid/net/wifi/WifiNetworkSuggestion;)Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->lambda$convertToExtendedWnsSet$1(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;Landroid/net/wifi/WifiNetworkSuggestion;)Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$z-ywTKMATP9XbRf2zPAN5SjZS6I(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Landroid/net/wifi/WifiNetworkSuggestion;
    .registers 1

    .line 883
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmActiveNetworkSuggestionsPerApp(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmActiveScanResultMatchInfoWithBssid(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithBssid:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmActiveScanResultMatchInfoWithNoBssid(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithNoBssid:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAppOps(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Landroid/app/AppOpsManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mAppOps:Landroid/app/AppOpsManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Lcom/android/server/wifi/RunnerHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mHandler:Lcom/android/server/wifi/RunnerHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHasNewDataToSerialize(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mHasNewDataToSerialize:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLruConnectionTracker(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Lcom/android/server/wifi/util/LruConnectionTracker;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mLruConnectionTracker:Lcom/android/server/wifi/util/LruConnectionTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNotificationManager(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Lcom/android/server/wifi/WifiNotificationManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPasspointInfo(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mPasspointInfo:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Lcom/android/server/wifi/WifiCarrierInfoManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmHasNewDataToSerialize(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mHasNewDataToSerialize:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmUserDataLoaded(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mUserDataLoaded:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$maddToPasspointInfoMap(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->addToPasspointInfoMap(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$maddToScanResultMatchInfoMap(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->addToScanResultMatchInfoMap(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUserAllowAction(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;ILjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->handleUserAllowAction(ILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUserDisallowAction(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;ILjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->handleUserDisallowAction(ILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUserDismissAction(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->handleUserDismissAction()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monSecurityParamsUpdateForSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->onSecurityParamsUpdateForSuggestion(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monUserConnectChoiceRemoveForSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->onUserConnectChoiceRemoveForSuggestion(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monUserConnectChoiceSetForSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Ljava/util/Collection;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->onUserConnectChoiceSetForSuggestion(Ljava/util/Collection;Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrestoreInitialAutojoinForCarrierId(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;IZ)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->restoreInitialAutojoinForCarrierId(IZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartTrackingAppOpsChange(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->startTrackingAppOpsChange(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/RunnerHandler;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/util/LruConnectionTracker;Lcom/android/server/wifi/Clock;)V
    .registers 14

    .line 680
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 418
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    .line 422
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mAppOpsChangedListenerPerApp:Ljava/util/Map;

    .line 432
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithNoBssid:Ljava/util/Map;

    .line 443
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithBssid:Ljava/util/Map;

    .line 446
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mPasspointInfo:Ljava/util/Map;

    .line 449
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionStatusListenerPerApp:Ljava/util/HashMap;

    .line 452
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionUserApprovalStatusListenerPerApp:Ljava/util/HashMap;

    .line 458
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mListeners:Ljava/util/List;

    const/4 v0, 0x0

    .line 468
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    .line 472
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mHasNewDataToSerialize:Z

    .line 479
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mIsLastUserApprovalUiDialog:Z

    .line 481
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mUserDataLoaded:Z

    .line 482
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mIsDeviceShuttingDown:Z

    .line 487
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mCrossCarrierProvidersSet:Ljava/util/Set;

    .line 623
    new-instance v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$1;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 681
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 682
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mResources:Landroid/content/res/Resources;

    .line 683
    iput-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mHandler:Lcom/android/server/wifi/RunnerHandler;

    .line 684
    const-string v1, "appops"

    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AppOpsManager;

    iput-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mAppOps:Landroid/app/AppOpsManager;

    .line 685
    const-class v1, Landroid/app/ActivityManager;

    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    iput-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActivityManager:Landroid/app/ActivityManager;

    .line 686
    iput-object p3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 687
    invoke-virtual {p3}, Lcom/android/server/wifi/WifiInjector;->getFrameworkFacade()Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 688
    iput-object p4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 689
    iput-object p5, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 690
    iput-object p7, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 691
    iput-object p8, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 692
    iput-object p9, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    .line 693
    invoke-virtual {p3}, Lcom/android/server/wifi/WifiInjector;->getWifiNotificationManager()Lcom/android/server/wifi/WifiNotificationManager;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    .line 694
    iput-object p11, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 695
    invoke-virtual {p3}, Lcom/android/server/wifi/WifiInjector;->getBuildProperties()Lcom/android/server/wifi/BuildProperties;

    move-result-object p4

    iput-object p4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    .line 697
    new-instance p4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;

    const/4 p5, 0x0

    invoke-direct {p4, p0, p5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager-IA;)V

    .line 698
    invoke-virtual {p3, p4}, Lcom/android/server/wifi/WifiInjector;->makeNetworkSuggestionStoreData(Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;)Lcom/android/server/wifi/NetworkSuggestionStoreData;

    move-result-object p3

    .line 697
    invoke-virtual {p6, p3}, Lcom/android/server/wifi/WifiConfigStore;->registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z

    .line 700
    new-instance p3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ImsiProtectedOrUserApprovedListener;

    invoke-direct {p3, p0, p5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ImsiProtectedOrUserApprovedListener;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager-IA;)V

    invoke-virtual {p8, p3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->addImsiProtectedOrUserApprovedListener(Lcom/android/server/wifi/WifiCarrierInfoManager$OnImsiProtectedOrUserApprovedListener;)V

    .line 704
    new-instance p3, Landroid/content/IntentFilter;

    invoke-direct {p3}, Landroid/content/IntentFilter;-><init>()V

    iput-object p3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mIntentFilter:Landroid/content/IntentFilter;

    .line 705
    const-string p4, "com.android.server.wifi.action.NetworkSuggestion.USER_ALLOWED_APP"

    invoke-virtual {p3, p4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 706
    const-string p4, "com.android.server.wifi.action.NetworkSuggestion.USER_DISALLOWED_APP"

    invoke-virtual {p3, p4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 707
    const-string p4, "com.android.server.wifi.action.NetworkSuggestion.USER_DISMISSED"

    invoke-virtual {p3, p4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 711
    invoke-virtual {p1, v0, p3, p5, p2}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 713
    iput-object p10, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mLruConnectionTracker:Lcom/android/server/wifi/util/LruConnectionTracker;

    .line 714
    new-instance p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/RunnerHandler;->postToFront(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private addToPasspointInfoMap(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 4

    .line 828
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mPasspointInfo:Ljava/util/Map;

    iget-object v1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v1, v1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    .line 829
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_15

    .line 831
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 833
    :cond_15
    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 834
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 835
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mPasspointInfo:Ljava/util/Map;

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object p1, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private addToScanResultMatchInfoMap(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 4

    .line 735
    iget-object v0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v0, v0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 736
    invoke-static {v0}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v0

    .line 739
    iget-object v1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v1, v1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_37

    .line 740
    iget-object v1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v1, v1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 742
    invoke-static {v1}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v1

    .line 741
    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    .line 744
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithBssid:Ljava/util/Map;

    .line 745
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-nez v1, :cond_4b

    .line 747
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 748
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithBssid:Ljava/util/Map;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4b

    .line 752
    :cond_37
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithNoBssid:Ljava/util/Map;

    .line 753
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-nez v1, :cond_4b

    .line 755
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 756
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithNoBssid:Ljava/util/Map;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 760
    :cond_4b
    :goto_4b
    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 761
    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private areCarrierMergedSuggestionsAllowed(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z
    .registers 4

    .line 2836
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->isAppWorkingAsCrossCarrierProvider(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_8

    const/4 p0, 0x1

    return p0

    .line 2839
    :cond_8
    iget p2, p1, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    .line 2840
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 2841
    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 2842
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object p1

    .line 2841
    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getActiveSubscriptionIdInGroup(Landroid/os/ParcelUuid;)I

    move-result p2

    .line 2845
    :cond_1a
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->areMergedCarrierWifiNetworksAllowed(I)Z

    move-result p0

    return p0
.end method

.method private checkNetworkSuggestionsNoNulls(Ljava/util/List;)Z
    .registers 2

    .line 1119
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_18

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiNetworkSuggestion;

    if-eqz p1, :cond_16

    .line 1120
    iget-object p1, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    if-nez p1, :cond_4

    :cond_16
    const/4 p0, 0x0

    return p0

    :cond_18
    const/4 p0, 0x1

    return p0
.end method

.method private convertToExtendedWnsSet(Ljava/util/Collection;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Ljava/util/Set;
    .registers 3

    .line 868
    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda12;

    invoke-direct {p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)V

    .line 869
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 871
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method private convertToWnsSet(Ljava/util/Collection;)Ljava/util/Set;
    .registers 2

    .line 882
    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda9;

    invoke-direct {p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda9;-><init>()V

    .line 883
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 884
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method private getAllMaxSizes()Ljava/util/List;
    .registers 2

    .line 1667
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    .line 1668
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda11;-><init>()V

    .line 1669
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1670
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private getCarrierIdFromSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)I
    .registers 2

    .line 1102
    iget-object p0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object p0, p0, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 1105
    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    if-nez p0, :cond_d

    .line 1103
    iget-object p0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    return p0

    .line 1105
    :cond_d
    iget-object p0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCarrierId()I

    move-result p0

    return p0
.end method

.method private getLingerDelayMs()I
    .registers 2

    .line 2880
    const-string p0, "persist.netmon.linger"

    const/16 v0, 0x7530

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private getMatchedSuggestionsWithSameProfileKey(Ljava/util/Set;Landroid/net/wifi/WifiConfiguration;)Ljava/util/Set;
    .registers 8

    if-eqz p1, :cond_41

    .line 2232
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_41

    .line 2235
    :cond_9
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 2237
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_12
    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 2238
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 2239
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    .line 2240
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    iget-object v2, v2, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    iget-object v3, p2, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 2241
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 2242
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_40
    return-object v0

    .line 2233
    :cond_41
    :goto_41
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0
.end method

.method private getMatchingScanResults(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)Ljava/util/List;
    .registers 5

    .line 2587
    invoke-static {p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p0

    if-nez p0, :cond_c

    .line 2589
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 2591
    :cond_c
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 2592
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_15
    :goto_15
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/ScanResult;

    .line 2593
    invoke-static {v0}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromScanResult(Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ScanResultMatchInfo;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 2594
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_2f
    return-object p1
.end method

.method private getMatchingScanResultsForSuggestion(Landroid/net/wifi/WifiNetworkSuggestion;Ljava/util/List;)Ljava/util/List;
    .registers 4

    .line 2568
    iget-object v0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-eqz v0, :cond_11

    .line 2569
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getPasspointManager()Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object p0

    iget-object p1, p1, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getMatchingScanResults(Landroid/net/wifi/hotspot2/PasspointConfiguration;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 2572
    :cond_11
    iget-object p1, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getMatchingScanResults(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private getNetworkSuggestionUserApprovalStatus(ILjava/lang/String;)I
    .registers 5

    .line 2651
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mAppOps:Landroid/app/AppOpsManager;

    const-string v1, "android:change_wifi_state"

    invoke-virtual {v0, v1, p1, p2}, Landroid/app/AppOpsManager;->unsafeCheckOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_d

    const/4 p0, 0x3

    return p0

    .line 2655
    :cond_d
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    const/4 p0, 0x0

    return p0

    .line 2658
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    .line 2659
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    if-eqz p1, :cond_25

    const/4 p0, 0x2

    return p0

    .line 2662
    :cond_25
    iget p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    const/4 p1, -0x1

    if-eq p0, p1, :cond_2c

    const/4 p0, 0x4

    return p0

    :cond_2c
    return v0
.end method

.method private getNetworkSuggestionsForFqdnMatch(Ljava/lang/String;)Ljava/util/Set;
    .registers 3

    .line 1828
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 1831
    :cond_8
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mPasspointInfo:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method private getNetworkSuggestionsForScanResultMatchInfo(Lcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/MacAddress;)Ljava/util/Set;
    .registers 5

    .line 1806
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    if-eqz p2, :cond_18

    .line 1808
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithBssid:Ljava/util/Map;

    .line 1810
    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p2

    .line 1809
    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Set;

    if-eqz p2, :cond_18

    .line 1812
    invoke-interface {v0, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1815
    :cond_18
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithNoBssid:Ljava/util/Map;

    .line 1816
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    if-eqz p0, :cond_25

    .line 1818
    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1820
    :cond_25
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, 0x0

    return-object p0

    :cond_2d
    return-object v0
.end method

.method private getPrivateBroadcast(Ljava/lang/String;Landroid/util/Pair;Landroid/util/Pair;)Landroid/app/PendingIntent;
    .registers 5

    .line 1675
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 1676
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getServiceWifiPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object v0, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    .line 1677
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object p2, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    iget-object p3, p3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p3, Ljava/io/Serializable;

    .line 1678
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    move-result-object p1

    .line 1679
    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mContext:Landroid/net/wifi/WifiContext;

    const/4 p3, 0x0

    const/high16 v0, 0xc000000

    invoke-virtual {p2, p0, p3, p1, v0}, Lcom/android/server/wifi/FrameworkFacade;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private handleConnectionFailure(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;I)V
    .registers 11

    .line 2197
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez v0, :cond_5

    goto :goto_5e

    .line 2201
    :cond_5
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p2

    .line 2202
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiNetworkSuggestionsManager"

    if-eqz v0, :cond_20

    .line 2203
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Network suggestions matching the connection failure "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_20
    if-eqz p2, :cond_5e

    .line 2207
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_29

    goto :goto_5e

    .line 2209
    :cond_29
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkSuggestionApiNumConnectFailure()V

    .line 2215
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getMatchedSuggestionsWithSameProfileKey(Ljava/util/Set;Landroid/net/wifi/WifiConfiguration;)Ljava/util/Set;

    move-result-object p1

    .line 2216
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_3e

    .line 2217
    const-string p0, "Current connection failure network suggestion is missing!"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2222
    :cond_3e
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_42
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 2223
    iget-object v0, p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v2, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    iget-object v3, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->featureId:Ljava/lang/String;

    iget v4, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    iget-object v5, p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    move-object v1, p0

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->sendConnectionFailureIfAllowed(Ljava/lang/String;Ljava/lang/String;ILandroid/net/wifi/WifiNetworkSuggestion;I)V

    goto :goto_42

    :cond_5e
    :goto_5e
    return-void
.end method

.method private handleConnectionSuccess(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 7

    .line 2128
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez v0, :cond_c

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isOpenNetwork()Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_c2

    .line 2132
    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p2

    .line 2134
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiNetworkSuggestionsManager"

    if-eqz v0, :cond_27

    .line 2135
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Network suggestions matching the connection "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_27
    if-eqz p2, :cond_c2

    .line 2139
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_31

    goto/16 :goto_c2

    .line 2142
    :cond_31
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-eqz v0, :cond_45

    .line 2144
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getMatchedSuggestionsWithSameProfileKey(Ljava/util/Set;Landroid/net/wifi/WifiConfiguration;)Ljava/util/Set;

    move-result-object p1

    .line 2146
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_72

    .line 2147
    const-string p0, "Current connected network suggestion is missing!"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2155
    :cond_45
    invoke-interface {p2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda24;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda24;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V

    .line 2156
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    const-wide/16 v2, 0x1

    .line 2159
    invoke-interface {p1, v2, v3}, Ljava/util/stream/Stream;->limit(J)Ljava/util/stream/Stream;

    move-result-object p1

    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    .line 2160
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_72

    .line 2161
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_c2

    .line 2162
    const-string p0, "No suggestion matched connected user saved open network."

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2168
    :cond_72
    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkSuggestionApiNumConnectSuccess()V

    .line 2171
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda25;

    invoke-direct {p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda25;-><init>()V

    .line 2172
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 2173
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    .line 2174
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_95

    goto :goto_c2

    .line 2180
    :cond_95
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_99
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_c2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 2181
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Connected to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v1, v1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ". featureId is first feature of the app using network suggestions"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->sendPostConnectionBroadcastIfAllowed(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Ljava/lang/String;)V

    goto :goto_99

    :cond_c2
    :goto_c2
    return-void
.end method

.method private handleUserAllowAction(ILjava/lang/String;)V
    .registers 5

    .line 593
    const-string v0, "WifiNetworkSuggestionsManager"

    const-string v1, "User clicked to allow app"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 595
    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->setHasUserApprovedForApp(ZILjava/lang/String;)V

    const-wide/16 p1, 0x0

    .line 596
    iput-wide p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mNotificationUpdateTime:J

    .line 597
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mIsLastUserApprovalUiDialog:Z

    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/WifiMetrics;->addUserApprovalSuggestionAppUiReaction(IZ)V

    return-void
.end method

.method private handleUserDisallowAction(ILjava/lang/String;)V
    .registers 6

    .line 603
    const-string v0, "WifiNetworkSuggestionsManager"

    const-string v1, "User clicked to disallow app"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mAppOps:Landroid/app/AppOpsManager;

    const-string v1, "android:change_wifi_state"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p1, p2, v2}, Landroid/app/AppOpsManager;->setMode(Ljava/lang/String;ILjava/lang/String;I)V

    const/4 v0, 0x0

    .line 608
    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->setHasUserApprovedForApp(ZILjava/lang/String;)V

    const-wide/16 p1, 0x0

    .line 609
    iput-wide p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mNotificationUpdateTime:J

    .line 610
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 p2, 0x2

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mIsLastUserApprovalUiDialog:Z

    invoke-virtual {p1, p2, p0}, Lcom/android/server/wifi/WifiMetrics;->addUserApprovalSuggestionAppUiReaction(IZ)V

    return-void
.end method

.method private handleUserDismissAction()V
    .registers 3

    .line 616
    const-string v0, "WifiNetworkSuggestionsManager"

    const-string v1, "User dismissed the notification"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x0

    .line 617
    iput-wide v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mNotificationUpdateTime:J

    .line 618
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 v1, 0x3

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mIsLastUserApprovalUiDialog:Z

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiMetrics;->addUserApprovalSuggestionAppUiReaction(IZ)V

    return-void
.end method

.method private hasSecureSuggestionFromSameCarrierAvailable(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Ljava/util/List;)Z
    .registers 10

    .line 2671
    iget-object v0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v0, v0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/net/wifi/WifiConfiguration;->isMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;)Z

    move-result v0

    .line 2673
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 2674
    iget-object v3, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v3, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    .line 2675
    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    .line 2674
    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1a
    :goto_1a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_75

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 2677
    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->isOpenSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z

    move-result v5

    if-nez v5, :cond_1a

    iget-boolean v5, v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    if-nez v5, :cond_31

    goto :goto_1a

    .line 2681
    :cond_31
    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getCarrierIdFromSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)I

    move-result v5

    .line 2682
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getCarrierIdFromSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)I

    move-result v6

    if-eq v5, v6, :cond_3c

    goto :goto_1a

    .line 2686
    :cond_3c
    iget-object v5, v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v5, v5, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-static {v5, v1}, Landroid/net/wifi/WifiConfiguration;->isMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;)Z

    move-result v5

    if-eq v5, v0, :cond_47

    goto :goto_1a

    .line 2691
    :cond_47
    iget-object v5, v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v5, v5, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget v5, v5, Landroid/net/wifi/WifiConfiguration;->priority:I

    iget-object v6, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v6, v6, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget v6, v6, Landroid/net/wifi/WifiConfiguration;->priority:I

    if-ge v5, v6, :cond_56

    goto :goto_1a

    .line 2695
    :cond_56
    iget-object v5, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v6, v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v6, v6, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 2696
    invoke-virtual {v6}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v5

    if-eqz v5, :cond_71

    .line 2698
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkEnabled()Z

    move-result v5

    if-nez v5, :cond_71

    goto :goto_1a

    .line 2701
    :cond_71
    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    .line 2704
    :cond_75
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_7d

    return v0

    .line 2707
    :cond_7d
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda23;

    invoke-direct {p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda23;-><init>()V

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 2708
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 2710
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_98
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 2711
    iget-object v1, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getMatchingScanResultsForSuggestion(Landroid/net/wifi/WifiNetworkSuggestion;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_98

    const/4 p0, 0x1

    return p0

    :cond_b2
    return v0
.end method

.method private internalConnectionEventToSuggestionFailureCode(I)I
    .registers 4

    .line 0
    const/4 p0, 0x2

    if-eq p1, p0, :cond_15

    const/4 v0, 0x3

    if-eq p1, v0, :cond_14

    const/4 v1, 0x4

    if-eq p1, v1, :cond_14

    const/16 p0, 0xa

    if-eq p1, p0, :cond_13

    const/16 p0, 0xb

    if-eq p1, p0, :cond_15

    const/4 p0, 0x0

    return p0

    :cond_13
    return v0

    :cond_14
    return p0

    :cond_15
    const/4 p0, 0x1

    return p0
.end method

.method private isOpenSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 2

    .line 2770
    iget-object p0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object p0, p0, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-eqz p0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 2773
    :cond_8
    iget-object p0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object p0, p0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isOpenNetwork()Z

    move-result p0

    return p0
.end method

.method private isSimBasedPhase1Suggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 5

    .line 1109
    iget-object p0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object p0, p0, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 1114
    iget-object v0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p0, :cond_2a

    .line 1110
    iget-object p0, v0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz p0, :cond_29

    iget-object p0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object p0, p0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 1111
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result p0

    if-eqz p0, :cond_29

    iget-object p0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object p0, p0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 1112
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->isEapMethodServerCertUsed()Z

    move-result p0

    if-nez p0, :cond_29

    return v2

    :cond_29
    return v1

    .line 1114
    :cond_2a
    iget-object p0, v0, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {p0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/hotspot2/pps/Credential;->getSimCredential()Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object p0

    if-eqz p0, :cond_37

    return v2

    :cond_37
    return v1
.end method

.method private isSuggestionFromForegroundApp(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    .line 1688
    :try_start_1
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {p0, p1}, Landroid/app/ActivityManager;->getPackageImportance(Ljava/lang/String;)I

    move-result p0
    :try_end_7
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_7} :catch_e

    const/16 p1, 0x64

    if-gt p0, p1, :cond_d

    const/4 p0, 0x1

    return p0

    :cond_d
    return v0

    :catch_e
    move-exception p0

    .line 1691
    const-string p1, "WifiNetworkSuggestionsManager"

    const-string v1, "Failed to check the app state"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private isValidCarrierMergedNetworkSuggestion(Landroid/net/wifi/WifiNetworkSuggestion;)Z
    .registers 5

    .line 1225
    iget-object v0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-boolean v0, v0, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 1229
    :cond_8
    iget-object v0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_1e

    iget-object v0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-nez v0, :cond_1e

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    .line 1230
    invoke-interface {p0}, Lcom/android/server/wifi/BuildProperties;->isUserBuild()Z

    move-result p0

    if-eqz p0, :cond_1e

    return v2

    .line 1234
    :cond_1e
    iget-object p0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    const/4 v0, -0x1

    if-ne p0, v0, :cond_2e

    iget-object p0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 1235
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object p0

    if-nez p0, :cond_2e

    return v2

    :cond_2e
    return v1
.end method

.method private static synthetic lambda$convertToExtendedWnsSet$1(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;Landroid/net/wifi/WifiNetworkSuggestion;)Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;
    .registers 3

    .line 869
    iget-boolean v0, p1, Landroid/net/wifi/WifiNetworkSuggestion;->isInitialAutoJoinEnabled:Z

    invoke-static {p1, p0, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->fromWns(Landroid/net/wifi/WifiNetworkSuggestion;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;Z)Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getAllApprovedNetworkSuggestions$7(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Ljava/util/stream/Stream;
    .registers 2

    .line 1599
    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->convertToWnsSet(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object p0

    .line 1600
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getAllNetworkSuggestions$5(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Ljava/util/stream/Stream;
    .registers 2

    .line 1587
    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->convertToWnsSet(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object p0

    .line 1588
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$getWifiConfigForMatchedNetworkSuggestionsSharedWithUser$10(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 2

    .line 1986
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-boolean v0, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    if-eqz v0, :cond_e

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-boolean p0, p0, Landroid/net/wifi/WifiNetworkSuggestion;->isUserAllowedToManuallyConnect:Z

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$handleConnectionSuccess$12(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 4

    .line 2156
    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget v0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_14

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    .line 2158
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkCarrierProvisioningPermission(I)Z

    move-result p0

    if-eqz p0, :cond_12

    goto :goto_14

    :cond_12
    const/4 p0, 0x0

    return p0

    :cond_14
    :goto_14
    const/4 p0, 0x1

    return p0
.end method

.method private static synthetic lambda$handleConnectionSuccess$13(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 1

    .line 2172
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-boolean p0, p0, Landroid/net/wifi/WifiNetworkSuggestion;->isAppInteractionRequired:Z

    return p0
.end method

.method private synthetic lambda$new$0()V
    .registers 4

    .line 714
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    new-instance v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnNetworkUpdateListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnNetworkUpdateListener;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager-IA;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->addOnNetworkUpdateListener(Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;)V

    return-void
.end method

.method private synthetic lambda$onUserConnectChoiceSetForSuggestion$19(Ljava/lang/String;Ljava/util/Set;ILcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 6

    .line 2785
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 2786
    invoke-virtual {p4, p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    .line 2787
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p0

    .line 2788
    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 p0, 0x0

    .line 2789
    iput-object p0, p4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoice:Ljava/lang/String;

    const/4 p0, 0x0

    .line 2790
    iput p0, p4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoiceRssi:I

    return-void

    .line 2791
    :cond_17
    invoke-interface {p2, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    .line 2792
    iput-object p1, p4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoice:Ljava/lang/String;

    .line 2793
    iput p3, p4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoiceRssi:I

    :cond_21
    return-void
.end method

.method private synthetic lambda$removeInternal$4(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 2

    .line 1357
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->removeSuggestionFromWifiConfigManager(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    return-void
.end method

.method private synthetic lambda$shouldBeIgnoredBySecureSuggestionFromSameCarrier$16(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z
    .registers 2

    .line 2633
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkCarrierProvisioningPermission(I)Z

    move-result p0

    return p0
.end method

.method private onSecurityParamsUpdateForSuggestion(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)V
    .registers 5

    .line 2885
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 2886
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 2888
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_32

    .line 2894
    :cond_f
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    const/4 v1, 0x0

    .line 2895
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->removeFromScanResultMatchInfoMapAndRemoveRelatedScoreCard(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Z)V

    .line 2896
    iget-object v1, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v1, v1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {v1, p2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(Ljava/util/List;)V

    .line 2897
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->addToScanResultMatchInfoMap(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    goto :goto_13

    .line 2899
    :cond_2e
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->saveToStore()V

    return-void

    .line 2889
    :cond_32
    :goto_32
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_49

    .line 2890
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onSecurityParamsUpdateForSuggestion: no network matches: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNetworkSuggestionsManager"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_49
    return-void
.end method

.method private onSuggestionUserApprovalStatusChanged(ILjava/lang/String;)V
    .registers 10

    .line 2813
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionUserApprovalStatusListenerPerApp:Ljava/util/HashMap;

    .line 2814
    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    if-eqz v0, :cond_55

    .line 2815
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v1

    if-nez v1, :cond_11

    goto :goto_55

    .line 2819
    :cond_11
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    const-string v2, "WifiNetworkSuggestionsManager"

    if-eqz v1, :cond_28

    .line 2820
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Sending user approval status change event to "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2822
    :cond_28
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    const/4 v3, 0x0

    :goto_2d
    if-ge v3, v1, :cond_52

    .line 2825
    :try_start_2f
    invoke-virtual {v0, v3}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/ISuggestionUserApprovalStatusListener;

    .line 2826
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionUserApprovalStatus(ILjava/lang/String;)I

    move-result v5

    .line 2825
    invoke-interface {v4, v5}, Landroid/net/wifi/ISuggestionUserApprovalStatusListener;->onUserApprovalStatusChange(I)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_2f .. :try_end_3c} :catch_3d

    goto :goto_4f

    :catch_3d
    move-exception v4

    .line 2828
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "sendUserApprovalStatusChange: remote exception -- "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4f
    add-int/lit8 v3, v3, 0x1

    goto :goto_2d

    .line 2831
    :cond_52
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    :cond_55
    :goto_55
    return-void
.end method

.method private onUserConnectChoiceRemoveForSuggestion(Ljava/lang/String;)V
    .registers 6

    .line 2800
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda13;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda13;-><init>()V

    .line 2801
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda14;

    invoke-direct {v1, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda14;-><init>(Ljava/lang/String;)V

    .line 2802
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda15;-><init>()V

    .line 2803
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->peek(Ljava/util/function/Consumer;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 2806
    invoke-interface {p1}, Ljava/util/stream/Stream;->count()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-nez p1, :cond_30

    return-void

    .line 2809
    :cond_30
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->saveToStore()V

    return-void
.end method

.method private onUserConnectChoiceSetForSuggestion(Ljava/util/Collection;Ljava/lang/String;I)V
    .registers 6

    .line 2778
    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda18;-><init>()V

    .line 2779
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda19;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda19;-><init>()V

    .line 2780
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 2781
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    .line 2782
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda20;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda20;-><init>()V

    .line 2783
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p2, p1, p3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda21;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Ljava/lang/String;Ljava/util/Set;I)V

    .line 2784
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 2796
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->saveToStore()V

    return-void
.end method

.method private removeFromPassPointInfoMap(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 4

    .line 839
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mPasspointInfo:Ljava/util/Map;

    iget-object v1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v1, v1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    .line 840
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-eqz v0, :cond_2c

    .line 842
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    goto :goto_2c

    .line 846
    :cond_17
    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 847
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 848
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mPasspointInfo:Ljava/util/Map;

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object p1, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2b
    return-void

    .line 843
    :cond_2c
    :goto_2c
    const-string p0, "WifiNetworkSuggestionsManager"

    const-string p1, "No Passpoint info found."

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private removeFromScanResultMatchInfoMapAndRemoveRelatedScoreCard(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Z)V
    .registers 8

    .line 766
    iget-object v0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v0, v0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 767
    invoke-static {v0}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v0

    .line 770
    iget-object v1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v1, v1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "No scan result match info found."

    const-string v3, "WifiNetworkSuggestionsManager"

    if-nez v1, :cond_5d

    .line 771
    iget-object v1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v1, v1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 773
    invoke-static {v1}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v1

    .line 772
    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    .line 775
    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithBssid:Ljava/util/Map;

    .line 776
    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    if-nez v4, :cond_34

    .line 780
    invoke-static {v3, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 783
    :cond_34
    invoke-interface {v4, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 785
    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8b

    .line 786
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithBssid:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 787
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithNoBssid:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8b

    if-eqz p2, :cond_53

    .line 789
    iget-object p2, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object p2, p2, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->removeNetworkFromScoreCard(Landroid/net/wifi/WifiConfiguration;)V

    .line 791
    :cond_53
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mLruConnectionTracker:Lcom/android/server/wifi/util/LruConnectionTracker;

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object p1, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/LruConnectionTracker;->removeNetwork(Landroid/net/wifi/WifiConfiguration;)V

    return-void

    .line 796
    :cond_5d
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithNoBssid:Ljava/util/Map;

    .line 797
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-nez v1, :cond_6b

    .line 801
    invoke-static {v3, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 804
    :cond_6b
    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 806
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8b

    .line 807
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveScanResultMatchInfoWithNoBssid:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_82

    .line 809
    iget-object p2, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object p2, p2, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->removeNetworkFromScoreCard(Landroid/net/wifi/WifiConfiguration;)V

    .line 811
    :cond_82
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mLruConnectionTracker:Lcom/android/server/wifi/util/LruConnectionTracker;

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object p1, p1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/LruConnectionTracker;->removeNetwork(Landroid/net/wifi/WifiConfiguration;)V

    :cond_8b
    return-void
.end method

.method private removeInternal(Ljava/util/Collection;Ljava/lang/String;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;I)V
    .registers 10

    .line 1325
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    .line 1326
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 1327
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1e

    .line 1329
    invoke-interface {v0, p1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 1330
    iget-object v1, p3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Collection;->removeAll(Ljava/util/Collection;)Z

    goto :goto_23

    .line 1333
    :cond_1e
    iget-object p1, p3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 1335
    :goto_23
    iget-object p1, p3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_42

    .line 1339
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_42

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "No active suggestions for "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiNetworkSuggestionsManager"

    invoke-static {p2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1342
    :cond_42
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p1

    .line 1343
    invoke-virtual {p1}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    .line 1344
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 1345
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_59
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ad

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 1346
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->removeNetworkSuggestionCache(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    .line 1347
    iget-object v1, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1348
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 1349
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 1350
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 1351
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v3

    .line 1350
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    if-eqz p1, :cond_a7

    if-eqz v2, :cond_a7

    .line 1352
    iget v2, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v3, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne v2, v3, :cond_a7

    const/4 v2, 0x1

    if-ne p4, v2, :cond_a7

    .line 1354
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v1

    .line 1355
    invoke-interface {v1, v2}, Lcom/android/server/wifi/ClientMode;->setShouldReduceNetworkScore(Z)V

    .line 1357
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mHandler:Lcom/android/server/wifi/RunnerHandler;

    new-instance v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    .line 1358
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getLingerDelayMs()I

    move-result v0

    int-to-long v3, v0

    .line 1357
    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_59

    .line 1362
    :cond_a7
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->removeSuggestionConfiguredNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    goto :goto_59

    .line 1365
    :cond_ad
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_b3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_c3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnSuggestionUpdateListener;

    .line 1366
    invoke-interface {p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnSuggestionUpdateListener;->onSuggestionsRemoved(Ljava/util/List;)V

    goto :goto_b3

    :cond_c3
    return-void
.end method

.method private removeNetworkFromScoreCard(Landroid/net/wifi/WifiConfiguration;)V
    .registers 4

    .line 818
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 819
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 821
    iget-boolean v0, v0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez v0, :cond_11

    return-void

    .line 824
    :cond_11
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiScoreCard()Lcom/android/server/wifi/WifiScoreCard;

    move-result-object p0

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->removeNetwork(Ljava/lang/String;)V

    return-void
.end method

.method private removeNetworkSuggestionCache(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 7

    .line 1371
    iget-object v0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v0, v0, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 1373
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getPasspointManager()Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object v0

    iget-object v2, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    iget-object v3, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v3, v3, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 1376
    invoke-virtual {v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 1373
    invoke-virtual {v0, v2, v1, v3, v4}, Lcom/android/server/wifi/hotspot2/PasspointManager;->removeProvider(IZLjava/lang/String;Ljava/lang/String;)Z

    .line 1377
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->removeFromPassPointInfoMap(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    return-void

    .line 1379
    :cond_21
    iget-object v0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v0, v0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 1380
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    iget-object v2, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v2, v2, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v2, v2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiKeyStore;->removeKeys(Landroid/net/wifi/WifiEnterpriseConfig;Z)V

    :cond_36
    const/4 v0, 0x1

    .line 1382
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->removeFromScanResultMatchInfoMapAndRemoveRelatedScoreCard(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Z)V

    .line 1383
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 1384
    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    .line 1385
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p0

    .line 1383
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiConfigManager;->removeConnectChoiceFromAllNetworks(Ljava/lang/String;)V

    return-void
.end method

.method private removeSuggestionFromWifiConfigManager(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 3

    .line 1391
    iget-object v0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    .line 1392
    iget-object v0, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 1396
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 1397
    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    .line 1396
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiConfigManager;->removeSuggestionConfiguredNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    return-void
.end method

.method private restoreInitialAutojoinForCarrierId(IZ)V
    .registers 9

    .line 1547
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    .line 1548
    iget-object v1, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_20
    :goto_20
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 1549
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->isSimBasedPhase1Suggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 1550
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getCarrierIdFromSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)I

    move-result v3

    if-eq v3, p1, :cond_39

    goto :goto_20

    .line 1553
    :cond_39
    iget-boolean v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    if-ne v3, p2, :cond_3e

    goto :goto_20

    .line 1556
    :cond_3e
    iget-boolean v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_55

    .line 1557
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Restore auto-join for suggestion: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WifiNetworkSuggestionsManager"

    invoke-static {v4, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_55
    if-eqz p2, :cond_61

    .line 1560
    iget-boolean v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    iget-object v4, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-boolean v4, v4, Landroid/net/wifi/WifiNetworkSuggestion;->isInitialAutoJoinEnabled:Z

    or-int/2addr v3, v4

    iput-boolean v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    goto :goto_64

    :cond_61
    const/4 v3, 0x0

    .line 1562
    iput-boolean v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    .line 1565
    :goto_64
    iget-object v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v3, v3, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-eqz v3, :cond_7f

    .line 1566
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiInjector;->getPasspointManager()Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object v3

    iget-object v4, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v4, v4, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 1567
    invoke-virtual {v4}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getUniqueId()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    iget-boolean v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    invoke-virtual {v3, v4, v5, v2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->enableAutojoin(Ljava/lang/String;Ljava/lang/String;Z)Z

    goto :goto_20

    .line 1571
    :cond_7f
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    iget-object v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget v4, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    iget-object v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v3, v4, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->updateWifiConfigInWcmIfPresent(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;)V

    goto :goto_20

    .line 1577
    :cond_8f
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->saveToStore()V

    return-void
.end method

.method private saveToStore()V
    .registers 2

    const/4 v0, 0x1

    .line 727
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mHasNewDataToSerialize:Z

    .line 728
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    move-result p0

    if-nez p0, :cond_12

    .line 729
    const-string p0, "WifiNetworkSuggestionsManager"

    const-string v0, "Failed to save to store"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    return-void
.end method

.method private sendConnectionFailureIfAllowed(Ljava/lang/String;Ljava/lang/String;ILandroid/net/wifi/WifiNetworkSuggestion;I)V
    .registers 10

    .line 2277
    const-string v0, "WifiNetworkSuggestionsManager"

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionStatusListenerPerApp:Ljava/util/HashMap;

    .line 2278
    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/RemoteCallbackList;

    if-eqz v1, :cond_6e

    .line 2279
    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v2

    if-nez v2, :cond_13

    goto :goto_6e

    .line 2283
    :cond_13
    :try_start_13
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    const-string v3, "Connection failure"

    invoke-virtual {v2, p1, p2, p3, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->enforceCanAccessScanResults(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_1a
    .catch Ljava/lang/SecurityException; {:try_start_13 .. :try_end_1a} :catch_5d

    .line 2289
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz p2, :cond_2f

    .line 2290
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Sending connection failure event to "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2292
    :cond_2f
    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result p1

    const/4 p2, 0x0

    :goto_34
    if-ge p2, p1, :cond_59

    .line 2295
    :try_start_36
    invoke-virtual {v1, p2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object p3

    check-cast p3, Landroid/net/wifi/ISuggestionConnectionStatusListener;

    .line 2296
    invoke-direct {p0, p5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->internalConnectionEventToSuggestionFailureCode(I)I

    move-result v2

    .line 2295
    invoke-interface {p3, p4, v2}, Landroid/net/wifi/ISuggestionConnectionStatusListener;->onConnectionStatus(Landroid/net/wifi/WifiNetworkSuggestion;I)V
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_43} :catch_44

    goto :goto_56

    :catch_44
    move-exception p3

    .line 2298
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sendNetworkCallback: remote exception -- "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_56
    add-int/lit8 p2, p2, 0x1

    goto :goto_34

    .line 2301
    :cond_59
    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void

    .line 2286
    :catch_5d
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Permission denied for sending connection failure event to "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6e
    :goto_6e
    return-void
.end method

.method private sendPostConnectionBroadcast(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V
    .registers 5

    .line 2087
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.action.WIFI_NETWORK_SUGGESTION_POST_CONNECTION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2088
    const-string v1, "android.net.wifi.extra.NETWORK_SUGGESTION"

    iget-object v2, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 2090
    iget-object v1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v1, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 2091
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mContext:Landroid/net/wifi/WifiContext;

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    .line 2092
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p1

    .line 2091
    invoke-virtual {p0, v0, p1}, Landroid/net/wifi/WifiContext;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private sendPostConnectionBroadcastIfAllowed(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Ljava/lang/String;)V
    .registers 8

    .line 2101
    const-string v0, "WifiNetworkSuggestionsManager"

    :try_start_2
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v2, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    iget-object v4, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->featureId:Ljava/lang/String;

    iget v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    invoke-virtual {v1, v3, v4, v2, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->enforceCanAccessScanResults(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_f
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_f} :catch_2c

    .line 2110
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz p2, :cond_28

    .line 2111
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Sending post connection broadcast to "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v1, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2114
    :cond_28
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->sendPostConnectionBroadcast(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    return-void

    .line 2106
    :catch_2c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Permission denied for sending post connection broadcast to "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private sendUserApprovalDialog(Ljava/lang/String;I)V
    .registers 6

    .line 1697
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/server/wifi/FrameworkFacade;->getAppName(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object v0

    .line 1698
    new-instance v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$2;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$2;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;ILjava/lang/String;)V

    .line 1721
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiDialogManager()Lcom/android/server/wifi/WifiDialogManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiDialogManager;->createSimpleDialogBuilder()Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mResources:Landroid/content/res/Resources;

    const v2, 0x7f0800a3

    .line 1722
    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setTitle(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mResources:Landroid/content/res/Resources;

    const v2, 0x7f08009e

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 1723
    invoke-virtual {p2, v2, v0}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setMessage(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x7f080098

    .line 1725
    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 1724
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setPositiveButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mResources:Landroid/content/res/Resources;

    const v0, 0x7f08009b

    .line 1727
    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 1726
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setNegativeButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/WifiThreadRunner;

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mHandler:Lcom/android/server/wifi/RunnerHandler;

    invoke-direct {p2, v0}, Lcom/android/server/wifi/WifiThreadRunner;-><init>(Landroid/os/Handler;)V

    .line 1728
    invoke-virtual {p1, v1, p2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setCallback(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    .line 1729
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->build()Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object p1

    .line 1730
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    .line 1731
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p1

    const-wide/32 v0, 0x927c0

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mNotificationUpdateTime:J

    const/4 p1, 0x1

    .line 1733
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mIsLastUserApprovalUiDialog:Z

    return-void
.end method

.method private sendUserApprovalNotification(Ljava/lang/String;I)V
    .registers 12

    .line 1737
    new-instance v0, Landroid/app/Notification$Action$Builder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mResources:Landroid/content/res/Resources;

    const v2, 0x7f080098

    .line 1739
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    .line 1741
    const-string v2, "com.android.server.wifi.extra.NetworkSuggestion.PACKAGE_NAME"

    invoke-static {v2, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    .line 1742
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "com.android.server.wifi.extra.NetworkSuggestion.UID"

    invoke-static {v5, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v4

    .line 1740
    const-string v6, "com.android.server.wifi.action.NetworkSuggestion.USER_ALLOWED_APP"

    invoke-direct {p0, v6, v3, v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getPrivateBroadcast(Ljava/lang/String;Landroid/util/Pair;Landroid/util/Pair;)Landroid/app/PendingIntent;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v0, v4, v1, v3}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 1743
    invoke-virtual {v0}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v0

    .line 1744
    new-instance v1, Landroid/app/Notification$Action$Builder;

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mResources:Landroid/content/res/Resources;

    const v6, 0x7f08009b

    .line 1746
    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    .line 1748
    invoke-static {v2, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v6

    .line 1749
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v7

    .line 1747
    const-string v8, "com.android.server.wifi.action.NetworkSuggestion.USER_DISALLOWED_APP"

    invoke-direct {p0, v8, v6, v7}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getPrivateBroadcast(Ljava/lang/String;Landroid/util/Pair;Landroid/util/Pair;)Landroid/app/PendingIntent;

    move-result-object v6

    invoke-direct {v1, v4, v3, v6}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 1750
    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    .line 1752
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v3, v4, p1, p2}, Lcom/android/server/wifi/FrameworkFacade;->getAppName(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object v3

    .line 1753
    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v6, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mContext:Landroid/net/wifi/WifiContext;

    const-string v7, "NETWORK_STATUS"

    invoke-virtual {v4, v6, v7}, Lcom/android/server/wifi/FrameworkFacade;->makeNotificationBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v4

    iget-object v6, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 1755
    invoke-virtual {v6}, Landroid/net/wifi/WifiContext;->getWifiOverlayApkPkgName()Ljava/lang/String;

    move-result-object v6

    const v7, 0x7f030001

    invoke-static {v6, v7}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object v4

    iget-object v6, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mResources:Landroid/content/res/Resources;

    const v7, 0x7f0800a3

    .line 1757
    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    iget-object v6, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mResources:Landroid/content/res/Resources;

    .line 1758
    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    new-instance v6, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v6}, Landroid/app/Notification$BigTextStyle;-><init>()V

    iget-object v7, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mResources:Landroid/content/res/Resources;

    const v8, 0x7f08009e

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 1760
    invoke-virtual {v7, v8, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v3

    .line 1759
    invoke-virtual {v4, v3}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 1762
    invoke-static {v2, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v5, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p2

    .line 1761
    const-string v2, "com.android.server.wifi.action.NetworkSuggestion.USER_DISMISSED"

    invoke-direct {p0, v2, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getPrivateBroadcast(Ljava/lang/String;Landroid/util/Pair;Landroid/util/Pair;)Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, 0x0

    .line 1763
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 v2, 0x1

    .line 1764
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mResources:Landroid/content/res/Resources;

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 1766
    invoke-virtual {v3}, Landroid/net/wifi/WifiContext;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    const v4, 0x106001c

    .line 1765
    invoke-virtual {v2, v4, v3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 1767
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 1768
    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p1

    const-wide/32 v0, 0xdbba0

    .line 1769
    invoke-virtual {p1, v0, v1}, Landroid/app/Notification$Builder;->setTimeoutAfter(J)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 1770
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 1773
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v1, 0x33

    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/WifiNotificationManager;->notify(ILandroid/app/Notification;)V

    .line 1774
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x927c0

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mNotificationUpdateTime:J

    .line 1776
    iput-boolean p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mIsLastUserApprovalUiDialog:Z

    return-void
.end method

.method private sendUserApprovalNotificationIfNotApproved(Ljava/lang/String;I)Z
    .registers 10

    .line 1787
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "WifiNetworkSuggestionsManager"

    const/4 v2, 0x0

    if-nez v0, :cond_1d

    .line 1788
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "AppInfo is missing for "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1791
    :cond_1d
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-boolean v0, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    if-eqz v0, :cond_2a

    return v2

    .line 1795
    :cond_2a
    iget-wide v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mNotificationUpdateTime:J

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-lez v0, :cond_37

    return v2

    .line 1798
    :cond_37
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Sending user approval notification for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1799
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->sendUserApprovalNotification(Ljava/lang/String;I)V

    const/4 p0, 0x1

    return p0
.end method

.method private startTrackingAppOpsChange(Ljava/lang/String;I)V
    .registers 5

    .line 853
    new-instance v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Ljava/lang/String;I)V

    .line 855
    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mAppOps:Landroid/app/AppOpsManager;

    const-string v1, "android:change_wifi_state"

    invoke-virtual {p2, v1, p1, v0}, Landroid/app/AppOpsManager;->startWatchingMode(Ljava/lang/String;Ljava/lang/String;Landroid/app/AppOpsManager$OnOpChangedListener;)V

    .line 856
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mAppOpsChangedListenerPerApp:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private stopTrackingAppOpsChange(Ljava/lang/String;)V
    .registers 3

    .line 1307
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mAppOpsChangedListenerPerApp:Ljava/util/Map;

    .line 1308
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;

    if-nez v0, :cond_1e

    .line 1310
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "No app ops listener found for "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNetworkSuggestionsManager"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1313
    :cond_1e
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mAppOps:Landroid/app/AppOpsManager;

    invoke-virtual {p0, v0}, Landroid/app/AppOpsManager;->stopWatchingMode(Landroid/app/AppOpsManager$OnOpChangedListener;)V

    return-void
.end method

.method private updateWifiConfigInWcmIfPresent(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;)V
    .registers 6

    .line 889
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 890
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_d

    goto :goto_3d

    .line 893
    :cond_d
    iget-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez v1, :cond_12

    goto :goto_3d

    .line 895
    :cond_12
    iget v1, v0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    if-ne v1, p2, :cond_3d

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 896
    invoke-static {v0, p3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1f

    goto :goto_3d

    .line 899
    :cond_1f
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object p1

    .line 901
    invoke-virtual {p1}, Lcom/android/server/wifi/NetworkUpdateResult;->isSuccess()Z

    move-result p1

    const-string p2, "WifiNetworkSuggestionsManager"

    if-nez p1, :cond_34

    .line 902
    const-string p0, "Failed to update config in WifiConfigManager"

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 905
    :cond_34
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_3d

    .line 906
    const-string p0, "Updated config in WifiConfigManager"

    invoke-static {p2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3d
    :goto_3d
    return-void
.end method

.method private validateCarrierNetworkSuggestions(Ljava/util/List;ILjava/lang/String;I)Z
    .registers 11

    .line 1245
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->isAppWorkingAsCrossCarrierProvider(Ljava/lang/String;)Z

    move-result v0

    .line 1247
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1248
    invoke-virtual {v1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkCarrierProvisioningPermission(I)Z

    move-result p2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p2, :cond_13

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    move p2, v2

    goto :goto_14

    :cond_13
    :goto_13
    move p2, v1

    .line 1251
    :goto_14
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ac

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiNetworkSuggestion;

    .line 1252
    iget-object v3, v0, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 1253
    iget-object v4, v0, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 1254
    iget-boolean v5, v3, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    if-eqz v5, :cond_33

    invoke-direct {p0, v3, p3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->areCarrierMergedSuggestionsAllowed(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_33

    return v2

    :cond_33
    if-nez p2, :cond_67

    const/4 v5, -0x1

    if-ne p4, v5, :cond_67

    .line 1263
    iget v0, v3, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    if-eq v0, v5, :cond_3d

    return v2

    .line 1266
    :cond_3d
    iget v0, v3, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    if-eq v0, v5, :cond_42

    return v2

    .line 1270
    :cond_42
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v0

    if-eqz v0, :cond_49

    return v2

    :cond_49
    if-nez v4, :cond_56

    .line 1274
    iget-object v0, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v0, :cond_18

    .line 1275
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v0

    if-eqz v0, :cond_18

    return v2

    .line 1279
    :cond_56
    invoke-virtual {v4}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 1280
    invoke-virtual {v4}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential;->getSimCredential()Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object v0

    if-eqz v0, :cond_18

    return v2

    :cond_67
    if-eqz p2, :cond_6c

    .line 1285
    iget v4, v3, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    goto :goto_6d

    :cond_6c
    move v4, p4

    .line 1288
    :goto_6d
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v5

    if-eqz v5, :cond_7e

    .line 1289
    iget-object v5, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 1290
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v3

    .line 1289
    invoke-virtual {v5, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getActiveSubscriptionIdInGroup(Landroid/os/ParcelUuid;)I

    move-result v3

    goto :goto_80

    .line 1292
    :cond_7e
    iget v3, v3, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    .line 1294
    :goto_80
    iget-object v5, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 1295
    invoke-virtual {v5, v3, v4}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isSubIdMatchingCarrierId(II)Z

    move-result v5

    if-nez v5, :cond_18

    .line 1296
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Subscription ID doesn\'t match the carrier. CarrierId:"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", subscriptionId:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", NetworkSuggestion:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNetworkSuggestionsManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_ac
    return v1
.end method

.method private validateNetworkSuggestions(Ljava/util/List;Ljava/lang/String;I)Z
    .registers 12

    .line 1129
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->checkNetworkSuggestionsNoNulls(Ljava/util/List;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 1133
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    .line 1134
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object v0

    .line 1136
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_123

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiNetworkSuggestion;

    .line 1137
    iget-object v4, v2, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    const-string v5, "WifiNetworkSuggestionsManager"

    if-nez v4, :cond_76

    .line 1138
    iget-object v4, v2, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 1139
    invoke-static {v4, v0, v3}, Lcom/android/server/wifi/WifiConfigurationUtil;->validate(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;Z)Z

    move-result v6

    if-nez v6, :cond_36

    return v1

    .line 1143
    :cond_36
    iget v6, v4, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    if-eq v6, v3, :cond_44

    const/4 v7, 0x2

    if-eq v6, v7, :cond_44

    .line 1146
    const-string v6, "MAC randomization setting is invalid. Automatically setting config to use persistent random MAC address."

    invoke-static {v5, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1148
    iput v3, v4, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 1150
    :cond_44
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v3

    if-eqz v3, :cond_a8

    .line 1151
    iget-object v3, v4, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 1152
    invoke-virtual {v3}, Landroid/net/wifi/WifiEnterpriseConfig;->isEapMethodServerCertUsed()Z

    move-result v4

    if-eqz v4, :cond_5e

    .line 1153
    invoke-virtual {v3}, Landroid/net/wifi/WifiEnterpriseConfig;->isMandatoryParameterSetForServerCertValidation()Z

    move-result v4

    if-nez v4, :cond_5e

    .line 1154
    const-string p0, "Insecure enterprise suggestion is invalid."

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1157
    :cond_5e
    invoke-virtual {v3}, Landroid/net/wifi/WifiEnterpriseConfig;->getClientKeyPairAliasInternal()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_a8

    .line 1158
    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    invoke-virtual {v4, v3, p3}, Lcom/android/server/wifi/WifiKeyStore;->validateKeyChainAlias(Ljava/lang/String;I)Z

    move-result v4

    if-nez v4, :cond_a8

    .line 1159
    const-string p0, "Invalid client key pair KeyChain alias: "

    invoke-virtual {p0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1165
    :cond_76
    iget-object v4, v2, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v4}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->validate()Z

    move-result v4

    if-nez v4, :cond_91

    .line 1166
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "Trying to add invalid passpoint suggestion"

    const-string p2, "245299920"

    filled-new-array {p2, p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const p1, 0x534e4554

    invoke-static {p1, p0}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    return v1

    .line 1170
    :cond_91
    iget-object v4, v2, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v4}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->isMacRandomizationEnabled()Z

    move-result v4

    if-nez v4, :cond_a8

    .line 1171
    const-string v4, "MAC randomization must be enabled on Passpoint suggestion. Defaulting to use persistent MAC randomization for invalid configuration."

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1174
    iget-object v4, v2, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v4, v3}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setMacRandomizationEnabled(Z)V

    .line 1175
    iget-object v3, v2, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    invoke-virtual {v3, v1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setNonPersistentMacRandomizationEnabled(Z)V

    .line 1178
    :cond_a8
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->isAppWorkingAsCrossCarrierProvider(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_ba

    .line 1179
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->isValidCarrierMergedNetworkSuggestion(Landroid/net/wifi/WifiNetworkSuggestion;)Z

    move-result v3

    if-nez v3, :cond_ba

    .line 1180
    const-string p0, "Merged carrier network must be a metered, enterprise config with a valid subscription Id"

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1184
    :cond_ba
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v3

    const/4 v4, -0x1

    if-nez v3, :cond_fb

    .line 1185
    iget-object v3, v2, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-boolean v3, v3, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    if-eqz v3, :cond_cd

    .line 1186
    const-string p0, "OEM paid suggestions are only allowed from Android S."

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1189
    :cond_cd
    iget-object v3, v2, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-boolean v3, v3, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    if-eqz v3, :cond_d9

    .line 1190
    const-string p0, "OEM private suggestions are only allowed from Android S."

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1193
    :cond_d9
    iget-object v3, v2, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget v3, v3, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    if-eq v3, v4, :cond_e5

    .line 1195
    const-string p0, "Setting Subscription Id is only allowed from Android S."

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1198
    :cond_e5
    iget v3, v2, Landroid/net/wifi/WifiNetworkSuggestion;->priorityGroup:I

    if-eqz v3, :cond_ef

    .line 1199
    const-string p0, "Setting Priority group is only allowed from Android S."

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1202
    :cond_ef
    iget-object v3, v2, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-boolean v3, v3, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    if-eqz v3, :cond_fb

    .line 1203
    const-string p0, "Setting carrier merged network is only allowed from Android S."

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1207
    :cond_fb
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v3

    if-nez v3, :cond_10f

    .line 1208
    iget-object v3, v2, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v3

    if-eqz v3, :cond_10f

    .line 1209
    const-string p0, "Setting subscription group is only allowed from Android T."

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1213
    :cond_10f
    iget-object v3, v2, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v3

    if-eqz v3, :cond_1a

    iget-object v2, v2, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget v2, v2, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    if-eq v2, v4, :cond_1a

    .line 1216
    const-string p0, "Setting both subscription group and subscription id are not allowed."

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_123
    return v3
.end method


# virtual methods
.method public add(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;)I
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    .line 916
    iget-object v2, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToCurrentUserOrDeviceOwner(I)Z

    move-result v2

    const/4 v9, 0x1

    const-string v10, "WifiNetworkSuggestionsManager"

    if-nez v2, :cond_2a

    .line 917
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UID "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " not visible to the current user"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v9

    .line 920
    :cond_2a
    iget-boolean v2, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mUserDataLoaded:Z

    if-eqz v2, :cond_32

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mIsDeviceShuttingDown:Z

    if-eqz v2, :cond_36

    :cond_32
    move/from16 v17, v9

    goto/16 :goto_38e

    :cond_36
    const/4 v11, 0x0

    if-eqz v1, :cond_377

    .line 925
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_41

    goto/16 :goto_377

    .line 929
    :cond_41
    iget-boolean v2, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_62

    .line 930
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Adding "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " networks from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 932
    :cond_62
    invoke-direct {v0, v1, v5, v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->validateNetworkSuggestions(Ljava/util/List;Ljava/lang/String;I)Z

    move-result v2

    const/4 v3, 0x7

    const-string v6, "Invalid suggestion add from app: "

    if-nez v2, :cond_7b

    .line 933
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 936
    :cond_7b
    iget-object v2, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 937
    invoke-virtual {v2, v5}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getCarrierIdForPackageWithCarrierPrivileges(Ljava/lang/String;)I

    move-result v2

    .line 938
    invoke-direct {v0, v1, v4, v5, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->validateCarrierNetworkSuggestions(Ljava/util/List;ILjava/lang/String;I)Z

    move-result v7

    if-nez v7, :cond_9a

    .line 939
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bad wifi suggestion from app: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x6

    return v0

    .line 942
    :cond_9a
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_9e
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_c7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/wifi/WifiNetworkSuggestion;

    .line 943
    iget-object v12, v8, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {v12}, Landroid/net/wifi/WifiConfiguration;->convertLegacyFieldsToSecurityParamsIfNeeded()V

    .line 944
    iget-object v8, v8, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-static {v8}, Lcom/android/server/wifi/WifiConfigurationUtil;->addUpgradableSecurityTypeIfNecessary(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v8

    if-nez v8, :cond_9e

    .line 946
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 951
    :cond_c7
    iget-object v3, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    const/4 v12, -0x1

    const/4 v13, 0x2

    if-nez v3, :cond_134

    .line 953
    new-instance v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    move-object/from16 v6, p4

    invoke-direct {v3, v4, v5, v6}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 954
    iget-object v6, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v6, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 955
    iget-object v6, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v6, v4}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkCarrierProvisioningPermission(I)Z

    move-result v6

    if-eqz v6, :cond_f4

    .line 956
    const-string v6, "Setting the carrier provisioning app approved"

    invoke-static {v10, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 957
    iput-boolean v9, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    .line 958
    iget-object v6, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v6, v13}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkSuggestionApiUsageNumOfAppInType(I)V

    goto :goto_12e

    .line 960
    :cond_f4
    iget-object v6, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v6, v4}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v6

    if-nez v6, :cond_127

    .line 961
    invoke-virtual {v0, v5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->isAppWorkingAsCrossCarrierProvider(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_103

    goto :goto_127

    :cond_103
    if-eq v2, v12, :cond_113

    .line 966
    const-string v6, "Setting the carrier privileged app approved"

    invoke-static {v10, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 967
    invoke-virtual {v3, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->setCarrierId(I)V

    .line 968
    iget-object v6, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v6, v9}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkSuggestionApiUsageNumOfAppInType(I)V

    goto :goto_12e

    .line 971
    :cond_113
    invoke-direct {v0, v5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->isSuggestionFromForegroundApp(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_11d

    .line 972
    invoke-direct {v0, v5, v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->sendUserApprovalDialog(Ljava/lang/String;I)V

    goto :goto_120

    .line 974
    :cond_11d
    invoke-direct {v0, v5, v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->sendUserApprovalNotificationIfNotApproved(Ljava/lang/String;I)Z

    .line 976
    :goto_120
    iget-object v6, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 v7, 0x3

    invoke-virtual {v6, v7}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkSuggestionApiUsageNumOfAppInType(I)V

    goto :goto_12e

    .line 963
    :cond_127
    :goto_127
    const-string v6, "Setting the test app approved"

    invoke-static {v10, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 964
    iput-boolean v9, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    .line 979
    :goto_12e
    invoke-direct {v0, v4, v5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->onSuggestionUserApprovalStatusChanged(ILjava/lang/String;)V

    .line 980
    invoke-direct {v0, v5, v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->startTrackingAppOpsChange(Ljava/lang/String;I)V

    :cond_134
    move-object v14, v3

    .line 983
    invoke-virtual {v14, v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->setUid(I)V

    .line 985
    invoke-virtual {v14, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->setCarrierId(I)V

    .line 987
    invoke-direct {v0, v1, v14}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->convertToExtendedWnsSet(Ljava/util/Collection;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Ljava/util/Set;

    move-result-object v2

    .line 988
    iget-object v3, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {v3}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v3

    .line 990
    invoke-static {v3}, Landroid/net/wifi/WifiManager;->getMaxNumberOfNetworkSuggestionsPerApp(Z)I

    move-result v3

    .line 991
    iget-object v6, v14, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->size()I

    move-result v6

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v7

    add-int/2addr v6, v7

    if-le v6, v3, :cond_1ae

    .line 994
    invoke-interface {v2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v6

    new-instance v7, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda5;

    invoke-direct {v7}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda5;-><init>()V

    .line 995
    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v6

    .line 996
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Set;

    .line 997
    new-instance v7, Ljava/util/HashSet;

    iget-object v8, v14, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 998
    invoke-interface {v7, v6}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 999
    invoke-interface {v7}, Ljava/util/Set;->size()I

    move-result v6

    if-le v6, v3, :cond_1ae

    .line 1000
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to add network suggestions for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ". Exceeds max per app, current list size: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v14, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    .line 1002
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", new list size: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1004
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1000
    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x4

    return v0

    .line 1009
    :cond_1ae
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_1b2
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e6

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 1010
    iget-object v3, v14, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    .line 1011
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->hashCode()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    if-eqz v3, :cond_1e8

    .line 1014
    iget-object v6, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoice:Ljava/lang/String;

    iput-object v6, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoice:Ljava/lang/String;

    .line 1015
    iget v6, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoiceRssi:I

    iput v6, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->connectChoiceRssi:I

    .line 1016
    iget-object v6, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->anonymousIdentity:Ljava/lang/String;

    iput-object v6, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->anonymousIdentity:Ljava/lang/String;

    .line 1018
    iget-boolean v6, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    iget-object v7, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-boolean v7, v7, Landroid/net/wifi/WifiNetworkSuggestion;->isInitialAutoJoinEnabled:Z

    if-eq v6, v7, :cond_1e8

    .line 1019
    iget-boolean v3, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    iput-boolean v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    .line 1024
    :cond_1e8
    invoke-direct {v0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->isSimBasedPhase1Suggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z

    move-result v3

    if-eqz v3, :cond_231

    .line 1025
    invoke-direct {v0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getCarrierIdFromSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)I

    move-result v3

    .line 1026
    iget-object v6, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v6, v6, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget v6, v6, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    if-ne v6, v12, :cond_217

    .line 1028
    iget-object v6, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v6, v6, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {v6}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v6

    .line 1032
    iget-object v7, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    if-eqz v6, :cond_213

    .line 1029
    iget-object v6, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v6, v6, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 1030
    invoke-virtual {v6}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v6

    .line 1029
    invoke-virtual {v7, v6}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getActiveSubscriptionIdInGroup(Landroid/os/ParcelUuid;)I

    move-result v6

    goto :goto_217

    .line 1032
    :cond_213
    invoke-virtual {v7, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getMatchingSubId(I)I

    move-result v6

    .line 1035
    :cond_217
    :goto_217
    iget-object v7, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v7, v6}, Lcom/android/server/wifi/WifiCarrierInfoManager;->requiresImsiEncryption(I)Z

    move-result v6

    if-nez v6, :cond_231

    iget-object v6, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 1036
    invoke-virtual {v6, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->hasUserApprovedImsiPrivacyExemptionForCarrier(I)Z

    move-result v6

    if-nez v6, :cond_231

    iget-object v6, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 1038
    invoke-virtual {v6, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v3

    if-nez v3, :cond_231

    .line 1040
    iput-boolean v11, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    .line 1043
    :cond_231
    iget-object v3, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v6, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget v6, v6, Landroid/net/wifi/WifiNetworkSuggestion;->priorityGroup:I

    invoke-virtual {v3, v6}, Lcom/android/server/wifi/WifiMetrics;->addNetworkSuggestionPriorityGroup(I)V

    .line 1044
    iget-object v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v3, v3, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    .line 1059
    iget-object v6, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    if-nez v3, :cond_280

    .line 1045
    iget-object v3, v6, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v3

    if-eqz v3, :cond_270

    .line 1046
    iget-object v3, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    iget-object v6, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v6, v6, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    const/4 v7, 0x0

    invoke-virtual {v3, v6, v7}, Lcom/android/server/wifi/WifiKeyStore;->updateNetworkKeys(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v3

    if-nez v3, :cond_270

    .line 1047
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "Enterprise network install failure for SSID: "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v2, v2, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v2, v2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1b2

    .line 1055
    :cond_270
    iget-object v3, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    invoke-direct {v0, v3, v4, v5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->updateWifiConfigInWcmIfPresent(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;)V

    .line 1057
    invoke-direct {v0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->addToScanResultMatchInfoMap(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    move/from16 v17, v9

    move-object v9, v2

    goto :goto_2cb

    .line 1059
    :cond_280
    iget-object v3, v6, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget-boolean v6, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    invoke-virtual {v3, v6}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setAutojoinEnabled(Z)V

    .line 1061
    iget-object v3, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiInjector;->getPasspointManager()Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object v3

    iget-object v6, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v6, v6, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    iget-object v7, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    .line 1063
    invoke-virtual {v7}, Landroid/net/wifi/WifiNetworkSuggestion;->isUntrusted()Z

    move-result v7

    xor-int/2addr v7, v9

    iget-object v8, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    .line 1064
    invoke-virtual {v8}, Landroid/net/wifi/WifiNetworkSuggestion;->isRestricted()Z

    move-result v8

    move-object/from16 v16, v2

    move-object v2, v3

    move-object v3, v6

    const/4 v6, 0x1

    move/from16 v17, v9

    move-object/from16 v9, v16

    .line 1061
    invoke-virtual/range {v2 .. v8}, Lcom/android/server/wifi/hotspot2/PasspointManager;->addOrUpdateProvider(Landroid/net/wifi/hotspot2/PasspointConfiguration;ILjava/lang/String;ZZZ)Z

    move-result v2

    if-nez v2, :cond_2c8

    .line 1065
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Passpoint profile install failure for FQDN: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v9, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v3, v3, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2c4
    move/from16 v9, v17

    goto/16 :goto_1b2

    .line 1069
    :cond_2c8
    invoke-direct {v0, v9}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->addToPasspointInfoMap(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    .line 1071
    :goto_2cb
    iget-object v2, v14, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-virtual {v9}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->hashCode()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1072
    iget-object v2, v14, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-virtual {v9}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->hashCode()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2c4

    :cond_2e6
    move/from16 v17, v9

    .line 1074
    iget-object v2, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mListeners:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2ee
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2fe

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnSuggestionUpdateListener;

    .line 1075
    invoke-interface {v3, v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnSuggestionUpdateListener;->onSuggestionsAddedOrUpdated(Ljava/util/List;)V

    goto :goto_2ee

    .line 1078
    :cond_2fe
    iget-object v2, v14, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    iget v3, v14, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->maxSize:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v14, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->maxSize:I

    .line 1080
    :try_start_30c
    invoke-direct {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->saveToStore()V
    :try_end_30f
    .catch Ljava/lang/OutOfMemoryError; {:try_start_30c .. :try_end_30f} :catch_31e

    .line 1096
    iget-object v1, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkSuggestionApiNumModification()V

    .line 1097
    iget-object v1, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getAllMaxSizes()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiMetrics;->noteNetworkSuggestionApiListSizeHistogram(Ljava/util/List;)V

    return v11

    .line 1082
    :catch_31e
    iget-object v2, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    .line 1083
    invoke-interface {v2}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda6;

    invoke-direct {v3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda6;-><init>()V

    .line 1084
    invoke-static {v3}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->max(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object v2

    .line 1085
    invoke-virtual {v2}, Ljava/util/Optional;->isPresent()Z

    move-result v3

    if-eqz v3, :cond_36e

    .line 1086
    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget v3, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Trying to add large number of suggestion, num="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1088
    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v6, "245299920"

    filled-new-array {v6, v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    const v3, 0x534e4554

    .line 1086
    invoke-static {v3, v2}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    goto :goto_373

    .line 1090
    :cond_36e
    const-string v2, "serialize out of memory but no app has suggestion!"

    invoke-static {v10, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1093
    :goto_373
    invoke-virtual {v0, v1, v4, v5, v13}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->remove(Ljava/util/List;ILjava/lang/String;I)I

    return v17

    .line 926
    :cond_377
    :goto_377
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Empty list of network suggestions for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ". Ignoring"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v11

    .line 921
    :goto_38e
    const-string v0, "Add Network suggestion before boot complete or when device is shutting down is not allowed."

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v17
.end method

.method public addOnSuggestionUpdateListener(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$OnSuggestionUpdateListener;)V
    .registers 2

    .line 2605
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addSuggestionUserApprovalStatusListener(Landroid/net/wifi/ISuggestionUserApprovalStatusListener;Ljava/lang/String;I)V
    .registers 6

    .line 2327
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionUserApprovalStatusListenerPerApp:Ljava/util/HashMap;

    .line 2328
    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    if-nez v0, :cond_f

    .line 2330
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    .line 2332
    :cond_f
    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 2333
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionUserApprovalStatusListenerPerApp:Ljava/util/HashMap;

    invoke-virtual {v1, p2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2336
    :try_start_17
    invoke-direct {p0, p3, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionUserApprovalStatus(ILjava/lang/String;)I

    move-result p0

    .line 2335
    invoke-interface {p1, p0}, Landroid/net/wifi/ISuggestionUserApprovalStatusListener;->onUserApprovalStatusChange(I)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception p0

    .line 2338
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "sendUserApprovalStatusChange: remote exception -- "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNetworkSuggestionsManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public allowNetworkSuggestionAutojoin(Landroid/net/wifi/WifiConfiguration;Z)Z
    .registers 8

    .line 2512
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    const-string v1, "WifiNetworkSuggestionsManager"

    const/4 v2, 0x0

    if-nez v0, :cond_19

    .line 2513
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "allowNetworkSuggestionAutojoin: on non-suggestion network: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 2518
    :cond_19
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 2519
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getPasspointManager()Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, p2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->enableAutojoin(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_31

    return v2

    .line 2525
    :cond_31
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 2527
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    .line 2526
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getMatchedSuggestionsWithSameProfileKey(Ljava/util/Set;Landroid/net/wifi/WifiConfiguration;)Ljava/util/Set;

    move-result-object v0

    .line 2528
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_53

    .line 2529
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "allowNetworkSuggestionAutojoin: network is missing: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 2533
    :cond_53
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_57
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 2534
    iput-boolean p2, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    goto :goto_57

    .line 2536
    :cond_66
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->saveToStore()V

    const/4 p0, 0x1

    return p0
.end method

.method public clear()V
    .registers 7

    .line 1498
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    .line 1499
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 1500
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    .line 1501
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1502
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    const/4 v5, 0x2

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->removeInternal(Ljava/util/Collection;Ljava/lang/String;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;I)V

    .line 1505
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->stopTrackingAppOpsChange(Ljava/lang/String;)V

    .line 1506
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_a

    .line 1508
    :cond_35
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionStatusListenerPerApp:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 1509
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionUserApprovalStatusListenerPerApp:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 1510
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->resetNotification()V

    .line 1511
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->saveToStore()V

    .line 1512
    const-string p0, "WifiNetworkSuggestionsManager"

    const-string v0, "Cleared all internal state"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 2856
    const-string p1, "Dump of WifiNetworkSuggestionsManager"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2857
    const-string p1, "WifiNetworkSuggestionsManager - Networks Begin ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2859
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_87

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 2860
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Package Name: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2861
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    .line 2862
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Has user approved: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2863
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Has carrier privileges: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_5e

    const/4 v0, 0x1

    goto :goto_5f

    :cond_5e
    const/4 v0, 0x0

    :goto_5f
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2866
    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_73
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_83

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 2867
    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_73

    .line 2869
    :cond_83
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    goto :goto_14

    .line 2871
    :cond_87
    const-string p0, "WifiNetworkSuggestionsManager - Networks End ----"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 722
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public get(Ljava/lang/String;I)Ljava/util/List;
    .registers 6

    .line 1475
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1476
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToCurrentUserOrDeviceOwner(I)Z

    move-result v1

    const-string v2, "WifiNetworkSuggestionsManager"

    if-nez v1, :cond_26

    .line 1477
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "UID "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not visible to the current user"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1480
    :cond_26
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mUserDataLoaded:Z

    if-nez p2, :cond_30

    .line 1481
    const-string p0, "Get Network suggestion before boot complete is not allowed."

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1484
    :cond_30
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    if-nez p0, :cond_3b

    goto :goto_57

    .line 1487
    :cond_3b
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    .line 1488
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    .line 1487
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_45
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_57

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 1489
    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_45

    :cond_57
    :goto_57
    return-object v0
.end method

.method public getAllApprovedNetworkSuggestions()Ljava/util/Set;
    .registers 3

    .line 1596
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    .line 1597
    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda2;-><init>()V

    .line 1598
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V

    .line 1599
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1601
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method public getAllNetworkSuggestions()Ljava/util/Set;
    .registers 3

    .line 1585
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    .line 1586
    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V

    .line 1587
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1589
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method public getAllPasspointScanOptimizationSuggestionNetworks(Z)Ljava/util/List;
    .registers 8

    .line 1640
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1641
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_72

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    .line 1642
    invoke-static {v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->-$$Nest$misApproved(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Z

    move-result v3

    if-nez v3, :cond_22

    goto :goto_f

    .line 1645
    :cond_22
    iget-object v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 1646
    iget-object v4, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    invoke-virtual {v4}, Landroid/net/wifi/WifiNetworkSuggestion;->getPasspointConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v4

    if-nez v4, :cond_41

    goto :goto_2c

    .line 1649
    :cond_41
    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v5, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    .line 1650
    invoke-virtual {v5}, Landroid/net/wifi/WifiNetworkSuggestion;->getWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v5

    .line 1651
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v5

    .line 1650
    invoke-virtual {v4, v5}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    if-nez v4, :cond_59

    .line 1653
    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    .line 1655
    :cond_59
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiInjector;->getPasspointManager()Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object v3

    .line 1656
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->getPasspointUniqueId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/android/server/wifi/hotspot2/PasspointManager;->getMostRecentSsidForProfile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-eqz p1, :cond_6e

    if-nez v3, :cond_6e

    goto :goto_2c

    .line 1660
    :cond_6e
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    :cond_72
    return-object v0
.end method

.method public getAllScanOptimizationSuggestionNetworks()Ljava/util/List;
    .registers 7

    .line 1608
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1609
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    .line 1610
    invoke-static {v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->-$$Nest$misApproved(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Z

    move-result v3

    if-nez v3, :cond_22

    goto :goto_f

    .line 1613
    :cond_22
    iget-object v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 1614
    iget-object v4, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    invoke-virtual {v4}, Landroid/net/wifi/WifiNetworkSuggestion;->getPasspointConfig()Landroid/net/wifi/hotspot2/PasspointConfiguration;

    move-result-object v4

    if-eqz v4, :cond_41

    goto :goto_2c

    .line 1617
    :cond_41
    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v5, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    .line 1618
    invoke-virtual {v5}, Landroid/net/wifi/WifiNetworkSuggestion;->getWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v5

    .line 1619
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v5

    .line 1618
    invoke-virtual {v4, v5}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    if-nez v4, :cond_59

    .line 1621
    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    .line 1623
    :cond_59
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    :cond_5d
    return-object v0
.end method

.method public getMatchingScanResults(Ljava/util/List;Ljava/util/List;)Ljava/util/Map;
    .registers 6

    .line 2550
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-eqz p1, :cond_35

    .line 2551
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_35

    if-eqz p2, :cond_35

    .line 2552
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_35

    .line 2555
    :cond_16
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1a
    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiNetworkSuggestion;

    if-eqz v1, :cond_1a

    .line 2556
    iget-object v2, v1, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    if-nez v2, :cond_2d

    goto :goto_1a

    .line 2560
    :cond_2d
    invoke-direct {p0, v1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getMatchingScanResultsForSuggestion(Landroid/net/wifi/WifiNetworkSuggestion;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 2559
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1a

    :cond_35
    :goto_35
    return-object v0
.end method

.method public getNetworkSuggestionsForFqdn(Ljava/lang/String;)Ljava/util/Set;
    .registers 7

    .line 1839
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForFqdnMatch(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    if-nez v0, :cond_9

    .line 1841
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0

    .line 1843
    :cond_9
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1844
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 1845
    iget-object v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    invoke-static {v3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->-$$Nest$misApproved(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Z

    move-result v3

    if-nez v3, :cond_30

    .line 1846
    iget-object v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    iget v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    invoke-direct {p0, v3, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->sendUserApprovalNotificationIfNotApproved(Ljava/lang/String;I)Z

    goto :goto_12

    .line 1850
    :cond_30
    iget-object v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v3, v3, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-boolean v3, v3, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    if-eqz v3, :cond_47

    iget-object v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v3, v3, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v4, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v4, v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v3, v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->areCarrierMergedSuggestionsAllowed(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_47

    goto :goto_12

    .line 1854
    :cond_47
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->isSimBasedPhase1Suggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z

    move-result v3

    if-eqz v3, :cond_56

    .line 1855
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 1856
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getCarrierIdFromSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)I

    move-result v4

    .line 1855
    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiCarrierInfoManager;->sendImsiProtectionExemptionNotificationIfRequired(I)V

    .line 1858
    :cond_56
    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 1861
    :cond_5a
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_63

    .line 1862
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0

    .line 1864
    :cond_63
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_82

    .line 1865
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "getNetworkSuggestionsForFqdn Found "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " for "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNetworkSuggestionsManager"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_82
    return-object v1
.end method

.method public getNetworkSuggestionsForScanDetail(Lcom/android/server/wifi/ScanDetail;)Ljava/util/Set;
    .registers 8

    .line 1876
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object p1

    .line 1877
    const-string v0, "WifiNetworkSuggestionsManager"

    if-nez p1, :cond_10

    .line 1878
    const-string p0, "No scan result found in scan detail"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1879
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0

    .line 1884
    :cond_10
    :try_start_10
    invoke-static {p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromScanResult(Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v1

    .line 1885
    iget-object v2, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    .line 1886
    invoke-static {v2}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v2

    .line 1885
    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForScanResultMatchInfo(Lcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/MacAddress;)Ljava/util/Set;

    move-result-object v1
    :try_end_1e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_1e} :catch_1f

    goto :goto_26

    :catch_1f
    move-exception v1

    .line 1888
    const-string v2, "Failed to lookup network from scan result match info map"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    :goto_26
    if-nez v1, :cond_2b

    .line 1891
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0

    .line 1893
    :cond_2b
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 1894
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_34
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 1895
    iget-object v4, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    invoke-static {v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->-$$Nest$misApproved(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Z

    move-result v4

    if-nez v4, :cond_52

    .line 1896
    iget-object v3, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v4, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    iget v3, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    invoke-direct {p0, v4, v3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->sendUserApprovalNotificationIfNotApproved(Ljava/lang/String;I)Z

    goto :goto_34

    .line 1900
    :cond_52
    iget-object v4, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v4, v4, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-boolean v4, v4, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    if-eqz v4, :cond_69

    iget-object v4, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v4, v4, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v5, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v5, v5, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v4, v5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->areCarrierMergedSuggestionsAllowed(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_69

    goto :goto_34

    .line 1904
    :cond_69
    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->isSimBasedPhase1Suggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)Z

    move-result v4

    if-eqz v4, :cond_78

    .line 1905
    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 1906
    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getCarrierIdFromSuggestion(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)I

    move-result v5

    .line 1905
    invoke-virtual {v4, v5}, Lcom/android/server/wifi/WifiCarrierInfoManager;->sendImsiProtectionExemptionNotificationIfRequired(I)V

    .line 1908
    :cond_78
    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_34

    .line 1911
    :cond_7c
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_85

    .line 1912
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0

    .line 1914
    :cond_85
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_b3

    .line 1915
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "getNetworkSuggestionsForScanDetail Found "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " for "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b3
    return-object v2
.end method

.method public getNetworkSuggestionsForWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/util/Set;
    .registers 6

    .line 1928
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    const-string v1, "WifiNetworkSuggestionsManager"

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    .line 1929
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForFqdnMatch(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p2

    goto :goto_28

    .line 1933
    :cond_10
    :try_start_10
    invoke-static {p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v0

    if-nez p2, :cond_18

    move-object p2, v2

    goto :goto_1c

    .line 1935
    :cond_18
    invoke-static {p2}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p2

    .line 1934
    :goto_1c
    invoke-direct {p0, v0, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForScanResultMatchInfo(Lcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/MacAddress;)Ljava/util/Set;

    move-result-object p2
    :try_end_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_20} :catch_21

    goto :goto_28

    :catch_21
    move-exception p2

    .line 1937
    const-string v0, "Failed to lookup network from scan result match info map"

    invoke-static {v1, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object p2, v2

    :goto_28
    if-eqz p2, :cond_83

    .line 1940
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_31

    goto :goto_83

    .line 1945
    :cond_31
    invoke-interface {p2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda4;-><init>()V

    .line 1946
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 1947
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Set;

    .line 1948
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4f

    return-object v2

    .line 1951
    :cond_4f
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_82

    .line 1952
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "getNetworkSuggestionsForWifiConfiguration Found "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " for "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "["

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_82
    return-object p2

    :cond_83
    :goto_83
    return-object v2
.end method

.method public getWifiConfigForMatchedNetworkSuggestionsSharedWithUser(Ljava/util/List;)Ljava/util/List;
    .registers 10

    .line 1966
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1967
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1968
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_e
    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ec

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/ScanResult;

    .line 1970
    invoke-static {v2}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromScanResult(Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v3

    .line 1971
    iget-object v4, v3, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_27

    goto :goto_e

    .line 1973
    :cond_27
    iget-object v4, v3, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_3b

    .line 1974
    invoke-virtual {v3}, Lcom/android/server/wifi/ScanResultMatchInfo;->getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v4

    if-nez v4, :cond_3b

    goto :goto_e

    .line 1978
    :cond_3b
    iget-object v4, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    .line 1980
    invoke-static {v4}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v4

    .line 1979
    invoke-direct {p0, v3, v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForScanResultMatchInfo(Lcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/MacAddress;)Ljava/util/Set;

    move-result-object v3

    if-eqz v3, :cond_e

    .line 1981
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4e

    goto :goto_e

    .line 1985
    :cond_4e
    invoke-interface {v3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda7;

    invoke-direct {v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda7;-><init>()V

    .line 1986
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 1988
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    .line 1989
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6c

    goto :goto_e

    .line 1992
    :cond_6c
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_70
    :goto_70
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 1993
    iget-boolean v5, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz v5, :cond_ac

    .line 1994
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "getWifiConfigForMatchedNetworkSuggestionsSharedWithUser Found "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v2, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v2, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "WifiNetworkSuggestionsManager"

    invoke-static {v6, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1998
    :cond_ac
    iget-object v5, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v5

    .line 2000
    iget v6, v5, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    const/4 v7, -0x1

    if-eq v6, v7, :cond_c2

    iget-object v6, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget v7, v5, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    .line 2001
    invoke-virtual {v6, v7}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isSimReady(I)Z

    move-result v6

    if-nez v6, :cond_c2

    goto :goto_70

    .line 2004
    :cond_c2
    iget-boolean v6, v5, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    if-eqz v6, :cond_d1

    iget-object v4, v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v4, v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v5, v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->areCarrierMergedSuggestionsAllowed(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_d1

    goto :goto_70

    .line 2008
    :cond_d1
    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 2009
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    if-nez v4, :cond_de

    goto :goto_70

    .line 2013
    :cond_de
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_70

    .line 2014
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_70

    :cond_ec
    return-object v1
.end method

.method public handleConnectionAttemptEnded(ILandroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 6

    .line 2257
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1f

    .line 2258
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleConnectionAttemptEnded "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNetworkSuggestionsManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1f
    const/4 v0, 0x1

    if-ne p1, v0, :cond_26

    .line 2261
    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->handleConnectionSuccess(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    return-void

    .line 2263
    :cond_26
    invoke-direct {p0, p2, p3, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->handleConnectionFailure(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;I)V

    return-void
.end method

.method public handleShutDown()V
    .registers 2

    const/4 v0, 0x1

    .line 2906
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mIsDeviceShuttingDown:Z

    return-void
.end method

.method public hasUserApprovedForApp(Ljava/lang/String;)Z
    .registers 2

    .line 1519
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 1522
    :cond_c
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    return p0
.end method

.method public isAppWorkingAsCrossCarrierProvider(Ljava/lang/String;)Z
    .registers 2

    .line 2737
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mCrossCarrierProvidersSet:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isPasspointSuggestionSharedWithUser(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 6

    const/4 v0, 0x0

    .line 2025
    invoke-static {p1, v0}, Landroid/net/wifi/WifiConfiguration;->isMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_11

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 2026
    invoke-virtual {v1, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isCarrierNetworkFromNonDefaultDataSim(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v1

    if-eqz v1, :cond_11

    return v2

    .line 2029
    :cond_11
    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_25

    .line 2030
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I

    move-result v1

    .line 2031
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v3, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isSimReady(I)Z

    move-result v1

    if-nez v1, :cond_25

    return v2

    .line 2035
    :cond_25
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    .line 2036
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForFqdnMatch(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    if-nez p0, :cond_2e

    goto :goto_46

    .line 2039
    :cond_2e
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda8;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda8;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 2040
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/util/Set;

    :goto_46
    if-eqz v0, :cond_6c

    .line 2041
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4f

    goto :goto_6c

    .line 2046
    :cond_4f
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 2047
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-boolean p1, p1, Landroid/net/wifi/WifiNetworkSuggestion;->isUserAllowedToManuallyConnect:Z

    if-eqz p1, :cond_6b

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    if-eqz p0, :cond_6b

    const/4 p0, 0x1

    return p0

    :cond_6b
    return v2

    .line 2042
    :cond_6c
    :goto_6c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Matched network suggestion is missing for FQDN:"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNetworkSuggestionsManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method public registerSuggestionConnectionStatusListener(Landroid/net/wifi/ISuggestionConnectionStatusListener;Ljava/lang/String;I)Z
    .registers 5

    .line 2370
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToCurrentUserOrDeviceOwner(I)Z

    move-result v0

    if-nez v0, :cond_22

    .line 2371
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "UID "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not visible to the current user"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNetworkSuggestionsManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 2374
    :cond_22
    iget-object p3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionStatusListenerPerApp:Ljava/util/HashMap;

    .line 2375
    invoke-virtual {p3, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/os/RemoteCallbackList;

    if-nez p3, :cond_31

    .line 2377
    new-instance p3, Landroid/os/RemoteCallbackList;

    invoke-direct {p3}, Landroid/os/RemoteCallbackList;-><init>()V

    .line 2379
    :cond_31
    invoke-virtual {p3, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 2380
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionStatusListenerPerApp:Ljava/util/HashMap;

    invoke-virtual {p0, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method public remove(Ljava/util/List;ILjava/lang/String;I)I
    .registers 11

    .line 1406
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToCurrentUserOrDeviceOwner(I)Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "WifiNetworkSuggestionsManager"

    if-nez v0, :cond_22

    .line 1407
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "UID "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not visible to the current user"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1410
    :cond_22
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mUserDataLoaded:Z

    if-eqz p2, :cond_f8

    iget-boolean p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mIsDeviceShuttingDown:Z

    if-eqz p2, :cond_2c

    goto/16 :goto_f8

    :cond_2c
    const/4 p2, 0x0

    if-nez p1, :cond_46

    .line 1416
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Null list of network suggestions for "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Ignoring"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return p2

    .line 1419
    :cond_46
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_67

    .line 1420
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Removing "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " networks from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1422
    :cond_67
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->checkNetworkSuggestionsNoNulls(Ljava/util/List;)Z

    move-result v0

    const/4 v1, 0x5

    if-nez v0, :cond_80

    .line 1423
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Null in suggestion remove from app: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1426
    :cond_80
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    .line 1427
    const-string v3, "Failed to remove network suggestions for "

    if-nez v0, :cond_a1

    .line 1428
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". No network suggestions found"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1433
    :cond_a1
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->convertToExtendedWnsSet(Ljava/util/Collection;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;)Ljava/util/Set;

    move-result-object p1

    .line 1435
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda5;

    invoke-direct {v5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda5;-><init>()V

    .line 1436
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v4

    .line 1437
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    .line 1439
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_e3

    iget-object v5, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    .line 1440
    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v4

    if-nez v4, :cond_e3

    .line 1441
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Network suggestions not found in active network suggestions"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1445
    :cond_e3
    invoke-direct {p0, p1, p3, v0, p4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->removeInternal(Ljava/util/Collection;Ljava/lang/String;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;I)V

    .line 1446
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->saveToStore()V

    .line 1447
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkSuggestionApiNumModification()V

    .line 1448
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getAllMaxSizes()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiMetrics;->noteNetworkSuggestionApiListSizeHistogram(Ljava/util/List;)V

    return p2

    .line 1411
    :cond_f8
    :goto_f8
    const-string p0, "Remove Network suggestion before boot complete or when device is shutting down is not allowed."

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public removeApp(Ljava/lang/String;)V
    .registers 5

    .line 1456
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    if-nez v0, :cond_b

    return-void

    .line 1458
    :cond_b
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/4 v2, 0x2

    invoke-direct {p0, v1, p1, v0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->removeInternal(Ljava/util/Collection;Ljava/lang/String;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;I)V

    .line 1460
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->stopTrackingAppOpsChange(Ljava/lang/String;)V

    .line 1462
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1463
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionStatusListenerPerApp:Ljava/util/HashMap;

    .line 1464
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    if-eqz v0, :cond_26

    .line 1465
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->kill()V

    .line 1466
    :cond_26
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->saveToStore()V

    .line 1467
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Removed "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNetworkSuggestionsManager"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public removeSuggestionUserApprovalStatusListener(Landroid/net/wifi/ISuggestionUserApprovalStatusListener;Ljava/lang/String;I)V
    .registers 4

    .line 2349
    iget-object p3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionUserApprovalStatusListenerPerApp:Ljava/util/HashMap;

    .line 2350
    invoke-virtual {p3, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/os/RemoteCallbackList;

    if-eqz p3, :cond_1d

    .line 2351
    invoke-virtual {p3, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_1d

    .line 2356
    :cond_11
    invoke-virtual {p3}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result p1

    if-nez p1, :cond_1c

    .line 2357
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionUserApprovalStatusListenerPerApp:Ljava/util/HashMap;

    invoke-virtual {p0, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1c
    return-void

    .line 2352
    :cond_1d
    :goto_1d
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "removeSuggestionUserApprovalStatusListener: Listener from "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " already removed."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNetworkSuggestionsManager"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public resetNotification()V
    .registers 3

    .line 2875
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v1, 0x33

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNotificationManager;->cancel(I)V

    const-wide/16 v0, 0x0

    .line 2876
    iput-wide v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mNotificationUpdateTime:J

    return-void
.end method

.method public resetSimNetworkSuggestions()V
    .registers 3

    .line 2499
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda16;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda16;-><init>()V

    .line 2500
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda17;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda17;-><init>()V

    .line 2501
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 2502
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->saveToStore()V

    return-void
.end method

.method public retrieveHiddenNetworkList(Z)Ljava/util/List;
    .registers 9

    .line 2059
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2060
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 2061
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_14
    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/16 v4, 0x64

    if-eqz v3, :cond_6b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    .line 2062
    iget-boolean v5, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    if-nez v5, :cond_27

    goto :goto_14

    .line 2063
    :cond_27
    iget-object v3, v3, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_31
    :goto_31
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_14

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 2064
    iget-object v6, v5, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v6, v6, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-boolean v6, v6, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    if-nez v6, :cond_46

    goto :goto_31

    :cond_46
    if-eqz p1, :cond_4d

    .line 2065
    iget-boolean v6, v5, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->isAutojoinEnabled:Z

    if-nez v6, :cond_4d

    goto :goto_31

    .line 2066
    :cond_4d
    iget-object v6, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v6}, Lcom/android/server/wifi/WifiInjector;->getSsidTranslator()Lcom/android/server/wifi/SsidTranslator;

    move-result-object v6

    iget-object v5, v5, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v5, v5, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v5, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 2067
    invoke-static {v5}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v5

    .line 2066
    invoke-virtual {v6, v5}, Lcom/android/server/wifi/SsidTranslator;->getAllPossibleOriginalSsids(Landroid/net/wifi/WifiSsid;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 2068
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v5

    if-lt v5, v4, :cond_31

    goto :goto_14

    .line 2073
    :cond_6b
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_8d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiSsid;

    .line 2074
    new-instance v1, Landroid/net/wifi/WifiScanner$ScanSettings$HiddenNetwork;

    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Landroid/net/wifi/WifiScanner$ScanSettings$HiddenNetwork;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2075
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lt p1, v4, :cond_6f

    :cond_8d
    return-object v0
.end method

.method public setAnonymousIdentity(Landroid/net/wifi/WifiConfiguration;)V
    .registers 6

    .line 2744
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-nez v0, :cond_63

    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez v0, :cond_b

    goto :goto_63

    .line 2747
    :cond_b
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const-string v1, "WifiNetworkSuggestionsManager"

    if-eqz v0, :cond_17

    .line 2748
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v0

    if-nez v0, :cond_1c

    .line 2749
    :cond_17
    const-string v0, "Network is not SIM based, AnonymousIdentity is invalid"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2751
    :cond_1c
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 2753
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    .line 2752
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getMatchedSuggestionsWithSameProfileKey(Ljava/util/Set;Landroid/net/wifi/WifiConfiguration;)Ljava/util/Set;

    move-result-object v0

    .line 2754
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_32

    .line 2755
    const-string p0, "Current connected SIM based network suggestion is missing!"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2758
    :cond_32
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_36
    :goto_36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_60

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 2759
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getAnonymousIdentity()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->anonymousIdentity:Ljava/lang/String;

    .line 2760
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 2762
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    iget-object v1, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->perAppInfo:Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget v3, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    iget-object v1, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->updateWifiConfigInWcmIfPresent(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;)V

    goto :goto_36

    .line 2766
    :cond_60
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->saveToStore()V

    :cond_63
    :goto_63
    return-void
.end method

.method public setAppWorkingAsCrossCarrierProvider(Ljava/lang/String;Z)V
    .registers 3

    .line 2727
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mCrossCarrierProvidersSet:Ljava/util/Set;

    if-eqz p2, :cond_8

    .line 2725
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    .line 2727
    :cond_8
    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public setHasUserApprovedForApp(ZILjava/lang/String;)V
    .registers 7

    .line 1529
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    if-nez v0, :cond_b

    return-void

    .line 1532
    :cond_b
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_2c

    .line 1533
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Setting the app "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_1e

    .line 1534
    const-string v2, " approved"

    goto :goto_20

    :cond_1e
    const-string v2, " not approved"

    :goto_20
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1533
    const-string v2, "WifiNetworkSuggestionsManager"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1536
    :cond_2c
    iput-boolean p1, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->hasUserApproved:Z

    .line 1537
    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->onSuggestionUserApprovalStatusChanged(ILjava/lang/String;)V

    .line 1538
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->saveToStore()V

    return-void
.end method

.method public shouldBeIgnoredBySecureSuggestionFromSameCarrier(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)Z
    .registers 5

    .line 2620
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mResources:Landroid/content/res/Resources;

    const v1, 0x7f020032

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_d

    return v1

    :cond_d
    if-eqz p1, :cond_5c

    if-eqz p2, :cond_5c

    .line 2624
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isOpenNetwork()Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_5c

    :cond_18
    const/4 v0, 0x0

    .line 2628
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->getNetworkSuggestionsForWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    if-eqz p1, :cond_5c

    .line 2629
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_26

    goto :goto_5c

    .line 2632
    :cond_26
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$$ExternalSyntheticLambda22;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 2634
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    .line 2635
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_44

    return v1

    .line 2638
    :cond_44
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_48
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 2639
    invoke-direct {p0, v0, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->hasSecureSuggestionFromSameCarrierAvailable(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_48

    const/4 p0, 0x1

    return p0

    :cond_5c
    :goto_5c
    return v1
.end method

.method public unregisterSuggestionConnectionStatusListener(Landroid/net/wifi/ISuggestionConnectionStatusListener;Ljava/lang/String;I)V
    .registers 6

    .line 2391
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToCurrentUserOrDeviceOwner(I)Z

    move-result v0

    const-string v1, "WifiNetworkSuggestionsManager"

    if-nez v0, :cond_21

    .line 2392
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "UID "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not visible to the current user"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2395
    :cond_21
    iget-object p3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionStatusListenerPerApp:Ljava/util/HashMap;

    .line 2396
    invoke-virtual {p3, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/os/RemoteCallbackList;

    if-eqz p3, :cond_31

    .line 2397
    invoke-virtual {p3, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    move-result p1

    if-nez p1, :cond_47

    .line 2398
    :cond_31
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "unregisterSuggestionConnectionStatusListener: Listener from "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " already unregister."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_47
    if-eqz p3, :cond_54

    .line 2401
    invoke-virtual {p3}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result p1

    if-nez p1, :cond_54

    .line 2402
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mSuggestionStatusListenerPerApp:Ljava/util/HashMap;

    invoke-virtual {p0, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_54
    return-void
.end method

.method public updateCarrierPrivilegedApps()V
    .registers 8

    .line 2412
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 2415
    :cond_7
    const-string v0, "SIM state is changed!"

    const-string v1, "WifiNetworkSuggestionsManager"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2416
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    .line 2417
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2418
    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8e

    .line 2419
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    .line 2420
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-object v4, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    .line 2421
    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getCarrierIdForPackageWithCarrierPrivileges(Ljava/lang/String;)I

    move-result v3

    .line 2422
    iget v4, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    if-ne v3, v4, :cond_37

    goto :goto_18

    .line 2434
    :cond_37
    iget-object v4, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    const/4 v5, -0x1

    if-ne v3, v5, :cond_5e

    .line 2426
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Carrier privilege revoked for "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2427
    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iget-object v4, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    const/4 v5, 0x2

    invoke-direct {p0, v3, v4, v2, v5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->removeInternal(Ljava/util/Collection;Ljava/lang/String;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;I)V

    .line 2430
    iget-object v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->stopTrackingAppOpsChange(Ljava/lang/String;)V

    .line 2431
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_18

    .line 2434
    :cond_5e
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Carrier privilege granted for "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2435
    iput v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    .line 2436
    iget-object v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_7b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_18

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 2437
    iget-object v4, v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v4, v4, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iput v3, v4, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    goto :goto_7b

    .line 2440
    :cond_8e
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->saveToStore()V

    return-void
.end method

.method public updateCarrierPrivilegedApps(Ljava/util/Set;)V
    .registers 8

    .line 2449
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 2452
    :cond_7
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiNetworkSuggestionsManager"

    if-eqz v0, :cond_39

    .line 2453
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Carrier privileged packages changed, privileged apps=["

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2455
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_18
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 2456
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_18

    .line 2458
    :cond_2d
    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2459
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2461
    :cond_39
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mActiveNetworkSuggestionsPerApp:Ljava/util/Map;

    .line 2462
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2463
    :cond_43
    :goto_43
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c5

    .line 2464
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    .line 2465
    iget-object v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    .line 2480
    iget v4, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    const/4 v5, -0x1

    if-eqz v3, :cond_9d

    if-eq v4, v5, :cond_63

    goto :goto_43

    .line 2471
    :cond_63
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget-object v4, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    .line 2472
    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getCarrierIdForPackageWithCarrierPrivileges(Ljava/lang/String;)I

    move-result v3

    .line 2473
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Carrier privilege granted for "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2474
    iput v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->carrierId:I

    .line 2475
    iget-object v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_8a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_43

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 2476
    iget-object v4, v4, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v4, v4, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iput v3, v4, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    goto :goto_8a

    :cond_9d
    if-ne v4, v5, :cond_a0

    goto :goto_43

    .line 2485
    :cond_a0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Carrier privilege revoked for "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2486
    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iget-object v4, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    const/4 v5, 0x2

    invoke-direct {p0, v3, v4, v2, v5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->removeInternal(Ljava/util/Collection;Ljava/lang/String;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;I)V

    .line 2489
    iget-object v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->stopTrackingAppOpsChange(Ljava/lang/String;)V

    .line 2490
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto/16 :goto_43

    .line 2492
    :cond_c5
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->saveToStore()V

    return-void
.end method
