.class public final Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;
.super Ljava/lang/Object;
.source "WifiServiceImpl.java"

# interfaces
.implements Lcom/android/server/wifi/WifiCountryCode$ChangeListener;


# instance fields
.field private final mRegisteredDriverCountryCodeListeners:Landroid/os/RemoteCallbackList;

.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method public static synthetic $r8$lambda$OnZ6dLJip1QDfoy2oJzTl0FEV-4(Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->lambda$onCountryCodeChangePending$0(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$S0Xoi2GdDhhpUMEjkdWThWpN1MQ(Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->lambda$onDriverCountryCodeChanged$1(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 2

    .line 2407
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2408
    new-instance p1, Landroid/os/RemoteCallbackList;

    invoke-direct {p1}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->mRegisteredDriverCountryCodeListeners:Landroid/os/RemoteCallbackList;

    return-void
.end method

.method private synthetic lambda$onCountryCodeChangePending$0(Ljava/lang/String;)V
    .registers 3

    .line 2447
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmTetheredSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 2448
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmTetheredSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->notifyNewCountryCodeChangePending(Ljava/lang/String;)V

    .line 2450
    :cond_11
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLohsSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;

    move-result-object v0

    if-eqz v0, :cond_22

    .line 2451
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLohsSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->notifyNewCountryCodeChangePending(Ljava/lang/String;)V

    :cond_22
    return-void
.end method

.method private synthetic lambda$onDriverCountryCodeChanged$1(Ljava/lang/String;)V
    .registers 15

    .line 2460
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Receive onDriverCountryCodeChanged to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", update available channel list"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    const/4 v2, 0x0

    if-eqz p1, :cond_11f

    .line 2465
    iget-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v3}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmCountryCode(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiCountryCode;

    move-result-object v3

    .line 2466
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiCountryCode;->getCurrentDriverCountryCode()Ljava/lang/String;

    move-result-object v3

    .line 2465
    invoke-static {p1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4f

    .line 2467
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Country code not consistent! expect "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " actual "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmCountryCode(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiCountryCode;

    move-result-object v4

    .line 2468
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiCountryCode;->getCurrentDriverCountryCode()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2467
    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2470
    :cond_4f
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 2471
    new-instance v4, Landroid/util/SparseArray;

    sget-object v5, Landroid/net/wifi/SoftApConfiguration;->BAND_TYPES:[I

    array-length v5, v5

    invoke-direct {v4, v5}, Landroid/util/SparseArray;-><init>(I)V

    .line 2473
    sget-object v5, Landroid/net/wifi/SoftApConfiguration;->BAND_TYPES:[I

    array-length v6, v5

    move v7, v2

    :goto_60
    const/4 v8, 0x1

    if-ge v7, v6, :cond_a7

    aget v9, v5, v7

    .line 2474
    iget-object v10, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v10}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/net/wifi/WifiContext;

    move-result-object v10

    invoke-static {v10, v9}, Lcom/android/server/wifi/util/ApConfigUtil;->isSoftApBandSupported(Landroid/content/Context;I)Z

    move-result v10

    if-nez v10, :cond_72

    goto :goto_a4

    .line 2477
    :cond_72
    iget-object v10, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v10}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v10

    invoke-static {v9, v10, v0, v8}, Lcom/android/server/wifi/util/ApConfigUtil;->getAvailableChannelFreqsForBand(ILcom/android/server/wifi/WifiNative;Landroid/content/res/Resources;Z)Ljava/util/List;

    move-result-object v8

    if-eqz v8, :cond_a4

    .line 2480
    invoke-interface {v3, v8}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2481
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v10

    new-array v10, v10, [I

    move v11, v2

    .line 2482
    :goto_88
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v12

    if-ge v11, v12, :cond_a1

    .line 2484
    invoke-interface {v8, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 2483
    invoke-static {v12}, Landroid/net/wifi/ScanResult;->convertFrequencyMhzToChannelIfSupported(I)I

    move-result v12

    aput v12, v10, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_88

    .line 2486
    :cond_a1
    invoke-virtual {v4, v9, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_a4
    :goto_a4
    add-int/lit8 v7, v7, 0x1

    goto :goto_60

    .line 2489
    :cond_a7
    iget-object v5, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v5}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmCountryCode(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiCountryCode;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/wifi/WifiCountryCode;->isDriverCountryCodeWorldMode()Z

    move-result v5

    if-eqz v5, :cond_c7

    iget-object v5, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v5}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v5

    sget-object v6, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SOFT_AP_COUNTRY_CODE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 2490
    invoke-virtual {v5, v6}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_e6

    .line 2494
    :cond_c7
    iget-object v5, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v5}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v5

    sget-object v6, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SOFT_AP_COUNTRY_CODE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {v5, v6, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    .line 2496
    iget-object v5, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v5}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v5

    sget-object v6, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_AVAILABLE_SOFT_AP_FREQS_MHZ:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7, v3}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    .line 2498
    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2496
    invoke-virtual {v5, v6, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    .line 2500
    :cond_e6
    iget-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v3}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmTetheredSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;

    move-result-object v3

    invoke-virtual {v3, p1, v4}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->updateAvailChannelListInSoftApCapability(Ljava/lang/String;Landroid/util/SparseArray;)V

    .line 2502
    iget-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v3}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLohsSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;

    move-result-object v3

    invoke-virtual {v3, p1, v4}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->updateAvailChannelListInSoftApCapability(Ljava/lang/String;Landroid/util/SparseArray;)V

    .line 2504
    iget-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v3}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmTetheredSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$TetheredSoftApTracker;

    move-result-object v4

    .line 2505
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->getSoftApCapability()Landroid/net/wifi/SoftApCapability;

    move-result-object v4

    .line 2504
    invoke-virtual {v3, v4, v8}, Lcom/android/server/wifi/ActiveModeWarden;->updateSoftApCapability(Landroid/net/wifi/SoftApCapability;I)V

    .line 2509
    iget-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v3}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmLohsSoftApTracker(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;

    move-result-object v4

    .line 2510
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->getSoftApCapability()Landroid/net/wifi/SoftApCapability;

    move-result-object v4

    const/4 v5, 0x2

    .line 2509
    invoke-virtual {v3, v4, v5}, Lcom/android/server/wifi/ActiveModeWarden;->updateSoftApCapability(Landroid/net/wifi/SoftApCapability;I)V

    .line 2513
    :cond_11f
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v3

    if-eqz v3, :cond_1b1

    .line 2514
    iget-object v3, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->mRegisteredDriverCountryCodeListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v3

    .line 2537
    :goto_12b
    iget-object v4, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->mRegisteredDriverCountryCodeListeners:Landroid/os/RemoteCallbackList;

    if-ge v2, v3, :cond_1ae

    .line 2519
    :try_start_12f
    invoke-virtual {v4, v2}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;

    .line 2520
    iget-object v5, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v5}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v5

    .line 2521
    invoke-virtual {v4}, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->getFeatureId()Ljava/lang/String;

    move-result-object v7

    .line 2522
    invoke-virtual {v4}, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->getUid()I

    move-result v8

    .line 2520
    invoke-virtual {v5, v6, v7, v8, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkCallersCoarseLocationPermission(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_16d

    .line 2523
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ReceiverIdentity="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " doesn\'t have ACCESS_COARSE_LOCATION permission now"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1aa

    :catch_16b
    move-exception v4

    goto :goto_199

    .line 2527
    :cond_16d
    iget-object v5, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v5}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiServiceImpl;)Z

    move-result v5

    if-eqz v5, :cond_18d

    .line 2528
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onDriverCountryCodeChanged, ReceiverIdentity="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2529
    invoke-virtual {v4}, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2528
    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2531
    :cond_18d
    iget-object v4, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->mRegisteredDriverCountryCodeListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v4, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;

    .line 2532
    invoke-interface {v4, p1}, Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;->onDriverCountryCodeChanged(Ljava/lang/String;)V
    :try_end_198
    .catch Landroid/os/RemoteException; {:try_start_12f .. :try_end_198} :catch_16b

    goto :goto_1aa

    .line 2534
    :goto_199
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "onDriverCountryCodeChanged: remote exception -- "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1aa
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_12b

    .line 2537
    :cond_1ae
    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 2539
    :cond_1b1
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmAfcManager(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/AfcManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/AfcManager;->onCountryCodeChange(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onCountryCodeChangePending(Ljava/lang/String;)V
    .registers 4

    .line 2446
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;Ljava/lang/String;)V

    .line 2453
    const-class p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "#onCountryCodeChangePending"

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2446
    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public onDriverCountryCodeChanged(Ljava/lang/String;)V
    .registers 4

    .line 2459
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;Ljava/lang/String;)V

    .line 2540
    const-class p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "#onCountryCodeChangePending"

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2459
    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public registerDriverCountryCodeChangedListener(Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;)V
    .registers 5

    .line 2420
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->mRegisteredDriverCountryCodeListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1, p2}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;Ljava/lang/Object;)Z

    move-result v0

    .line 2421
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiServiceImpl;)Z

    move-result p0

    if-eqz p0, :cond_35

    .line 2422
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "registerDriverCountryCodeChangedListener, listener:"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", CallerIdentity="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2423
    invoke-virtual {p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", result: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2422
    const-string p1, "WifiService"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_35
    return-void
.end method

.method public unregisterDriverCountryCodeChangedListener(Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;)V
    .registers 4

    .line 2436
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->mRegisteredDriverCountryCodeListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    move-result v0

    .line 2437
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$CountryCodeTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiServiceImpl;)Z

    move-result p0

    if-eqz p0, :cond_29

    .line 2438
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "unregisterDriverCountryCodeChangedListener, listener:"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", result:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiService"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_29
    return-void
.end method
