.class public abstract Lcom/android/server/wifi/AvailableNetworkNotifier;
.super Ljava/lang/Object;
.source "AvailableNetworkNotifier.java"


# static fields
.field static final DEFAULT_REPEAT_DELAY_SEC:I = 0x384

.field static final STATE_SHOWING_RECOMMENDATION_NOTIFICATION:I = 0x1


# instance fields
.field private final mBlocklistedSsids:Ljava/util/Set;

.field private final mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mConnectHelper:Lcom/android/server/wifi/ConnectHelper;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mHandler:Landroid/os/Handler;

.field private final mMakeBeforeBreakManager:Lcom/android/server/wifi/MakeBeforeBreakManager;

.field private final mNominatorId:I

.field private final mNotificationBuilder:Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;

.field private final mNotificationRepeatDelay:J

.field private mNotificationRepeatTime:J

.field mRecommendedNetwork:Landroid/net/wifi/ScanResult;

.field private mScreenOn:Z

.field private mSettingEnabled:Z

.field mState:I

.field private final mStoreDataIdentifier:Ljava/lang/String;

.field private final mSystemMessageNotificationId:I

.field private final mTag:Ljava/lang/String;

.field private final mToggleSettingsKey:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field private final mToggleSettingsName:Ljava/lang/String;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private final mWifiSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;


# direct methods
.method public static synthetic $r8$lambda$-aHrGIfJbotqGG_5ks-J2gc_u78(Lcom/android/server/wifi/AvailableNetworkNotifier;Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/AvailableNetworkNotifier;->lambda$handleConnectToNetworkAction$3(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7s5jlLKXdcwEtAaW9lsCn13tdoE(Lcom/android/server/wifi/AvailableNetworkNotifier;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->lambda$handleConnectionFailure$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$VudcPmkO-HNbKqhECAxDCFlICjo(Lcom/android/server/wifi/AvailableNetworkNotifier;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->lambda$handleWifiConnected$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$xZtRlL_lsFFQ17A9wqJtH6DnXbs(Lcom/android/server/wifi/AvailableNetworkNotifier;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->lambda$handleConnectToNetworkAction$4()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmBlocklistedSsids(Lcom/android/server/wifi/AvailableNetworkNotifier;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mBlocklistedSsids:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/AvailableNetworkNotifier;)Landroid/net/wifi/WifiContext;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mContext:Landroid/net/wifi/WifiContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/AvailableNetworkNotifier;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/AvailableNetworkNotifier;)Lcom/android/server/wifi/FrameworkFacade;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTag(Lcom/android/server/wifi/AvailableNetworkNotifier;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmToggleSettingsName(Lcom/android/server/wifi/AvailableNetworkNotifier;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mToggleSettingsName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/AvailableNetworkNotifier;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmSettingEnabled(Lcom/android/server/wifi/AvailableNetworkNotifier;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mSettingEnabled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleConnectToNetworkAction(Lcom/android/server/wifi/AvailableNetworkNotifier;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->handleConnectToNetworkAction()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleConnectionAttemptFailedToSend(Lcom/android/server/wifi/AvailableNetworkNotifier;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->handleConnectionAttemptFailedToSend()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandlePickWifiNetworkAfterConnectFailure(Lcom/android/server/wifi/AvailableNetworkNotifier;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->handlePickWifiNetworkAfterConnectFailure()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleSeeAllNetworksAction(Lcom/android/server/wifi/AvailableNetworkNotifier;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->handleSeeAllNetworksAction()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUserDismissedAction(Lcom/android/server/wifi/AvailableNetworkNotifier;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->handleUserDismissedAction()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;IILandroid/net/wifi/WifiContext;Landroid/os/Looper;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/ConnectHelper;Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;Lcom/android/server/wifi/MakeBeforeBreakManager;Lcom/android/server/wifi/WifiNotificationManager;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;)V
    .registers 25

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 103
    iput v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    .line 125
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mBlocklistedSsids:Ljava/util/Set;

    .line 250
    new-instance v1, Lcom/android/server/wifi/AvailableNetworkNotifier$1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/AvailableNetworkNotifier$1;-><init>(Lcom/android/server/wifi/AvailableNetworkNotifier;)V

    iput-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 184
    iput-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    .line 185
    iput-object p2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mStoreDataIdentifier:Ljava/lang/String;

    .line 186
    iput-object p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mToggleSettingsName:Ljava/lang/String;

    .line 187
    iput-object p4, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mToggleSettingsKey:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 188
    iput p5, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mSystemMessageNotificationId:I

    .line 189
    iput p6, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNominatorId:I

    .line 190
    iput-object p7, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 191
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p8}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mHandler:Landroid/os/Handler;

    .line 192
    iput-object p9, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    move-object p3, p11

    .line 193
    iput-object p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    move-object p3, p10

    .line 194
    iput-object p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mClock:Lcom/android/server/wifi/Clock;

    move-object/from16 p3, p12

    .line 195
    iput-object p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    move-object/from16 p3, p14

    .line 196
    iput-object p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mConnectHelper:Lcom/android/server/wifi/ConnectHelper;

    move-object/from16 p3, p15

    .line 197
    iput-object p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNotificationBuilder:Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;

    move-object/from16 p3, p16

    .line 198
    iput-object p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mMakeBeforeBreakManager:Lcom/android/server/wifi/MakeBeforeBreakManager;

    move-object/from16 p3, p17

    .line 199
    iput-object p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    move-object/from16 p3, p18

    .line 200
    iput-object p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object/from16 p3, p19

    .line 201
    iput-object p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-object/from16 p3, p20

    .line 202
    iput-object p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 203
    iput-boolean v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mScreenOn:Z

    .line 204
    new-instance p3, Lcom/android/server/wifi/SsidSetStoreData;

    new-instance p4, Lcom/android/server/wifi/AvailableNetworkNotifier$AvailableNetworkNotifierStoreData;

    const/4 v0, 0x0

    invoke-direct {p4, p0, v0}, Lcom/android/server/wifi/AvailableNetworkNotifier$AvailableNetworkNotifierStoreData;-><init>(Lcom/android/server/wifi/AvailableNetworkNotifier;Lcom/android/server/wifi/AvailableNetworkNotifier-IA;)V

    invoke-direct {p3, p2, p4}, Lcom/android/server/wifi/SsidSetStoreData;-><init>(Ljava/lang/String;Lcom/android/server/wifi/SsidSetStoreData$DataSource;)V

    move-object/from16 p2, p13

    invoke-virtual {p2, p3}, Lcom/android/server/wifi/WifiConfigStore;->registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z

    .line 208
    const-string p2, "wifi_networks_available_repeat_delay"

    const/16 p3, 0x384

    invoke-virtual {p9, p7, p2, p3}, Lcom/android/server/wifi/FrameworkFacade;->getIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p2

    int-to-long p2, p2

    const-wide/16 v2, 0x3e8

    mul-long/2addr p2, v2

    iput-wide p2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNotificationRepeatDelay:J

    .line 211
    new-instance p2, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;

    invoke-direct {p2, p0, p1}, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;-><init>(Lcom/android/server/wifi/AvailableNetworkNotifier;Landroid/os/Handler;)V

    .line 213
    invoke-virtual {p2}, Lcom/android/server/wifi/AvailableNetworkNotifier$NotificationEnabledSettingObserver;->register()V

    .line 215
    new-instance p0, Landroid/content/IntentFilter;

    invoke-direct {p0}, Landroid/content/IntentFilter;-><init>()V

    .line 216
    const-string p2, "com.android.server.wifi.ConnectToNetworkNotification.USER_DISMISSED_NOTIFICATION"

    invoke-virtual {p0, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 217
    const-string p2, "com.android.server.wifi.ConnectToNetworkNotification.CONNECT_TO_NETWORK"

    invoke-virtual {p0, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 218
    const-string p2, "com.android.server.wifi.ConnectToNetworkNotification.PICK_WIFI_NETWORK"

    invoke-virtual {p0, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 219
    const-string p2, "com.android.server.wifi.ConnectToNetworkNotification.PICK_NETWORK_AFTER_FAILURE"

    invoke-virtual {p0, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 224
    invoke-virtual {p7, v1, p0, v0, p1}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method private addNetworkToBlocklist(Ljava/lang/String;)V
    .registers 5

    .line 535
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mBlocklistedSsids:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 536
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mBlocklistedSsids:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->setNetworkRecommenderBlocklistSize(Ljava/lang/String;I)V

    .line 537
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    .line 538
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Network is added to the network notification blocklist: \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleConnectToNetworkAction()V
    .registers 6

    .line 492
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    iget v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/WifiMetrics;->incrementConnectToNetworkNotificationAction(Ljava/lang/String;II)V

    .line 494
    iget v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_10

    return-void

    .line 497
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNotificationBuilder:Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mRecommendedNetwork:Landroid/net/wifi/ScanResult;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->createNetworkConnectingNotification(Ljava/lang/String;Landroid/net/wifi/ScanResult;)Landroid/app/Notification;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->postNotification(Landroid/app/Notification;)V

    .line 499
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lcom/android/server/wifi/WifiMetrics;->incrementConnectToNetworkNotification(Ljava/lang/String;I)V

    .line 502
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "User initiated connection to recommended network: \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mRecommendedNetwork:Landroid/net/wifi/ScanResult;

    iget-object v2, v2, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mRecommendedNetwork:Landroid/net/wifi/ScanResult;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->createRecommendedNetworkConfig(Landroid/net/wifi/ScanResult;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_50

    .line 507
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    const-string v0, "Cannot create the network from the scan result."

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 511
    :cond_50
    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    const/16 v2, 0x3f2

    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object v0

    .line 512
    invoke-virtual {v0}, Lcom/android/server/wifi/NetworkUpdateResult;->isSuccess()Z

    move-result v1

    if-eqz v1, :cond_80

    .line 513
    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result v2

    iget v4, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNominatorId:I

    invoke-virtual {v1, v2, v4}, Lcom/android/server/wifi/WifiMetrics;->setNominatorForNetwork(II)V

    .line 514
    new-instance v1, Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;-><init>(Lcom/android/server/wifi/AvailableNetworkNotifier;Lcom/android/server/wifi/AvailableNetworkNotifier-IA;)V

    .line 515
    iget-object v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mMakeBeforeBreakManager:Lcom/android/server/wifi/MakeBeforeBreakManager;

    new-instance v4, Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v0, v1}, Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/AvailableNetworkNotifier;Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;)V

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/MakeBeforeBreakManager;->stopAllSecondaryTransientClientModeManagers(Ljava/lang/Runnable;)V

    .line 521
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mRecommendedNetwork:Landroid/net/wifi/ScanResult;

    iget-object v0, v0, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->addNetworkToBlocklist(Ljava/lang/String;)V

    .line 524
    :cond_80
    iput v3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    .line 525
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/AvailableNetworkNotifier;)V

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private handleConnectionAttemptFailedToSend()V
    .registers 2

    .line 576
    invoke-virtual {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->handleConnectionFailure()V

    .line 577
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumNetworkConnectMessageFailedToSend(Ljava/lang/String;)V

    return-void
.end method

.method private handlePickWifiNetworkAfterConnectFailure()V
    .registers 5

    .line 581
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    iget v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/WifiMetrics;->incrementConnectToNetworkNotificationAction(Ljava/lang/String;II)V

    .line 584
    invoke-direct {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->startWifiSettings()V

    return-void
.end method

.method private handleSeeAllNetworksAction()V
    .registers 5

    .line 560
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    iget v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/WifiMetrics;->incrementConnectToNetworkNotificationAction(Ljava/lang/String;II)V

    .line 562
    invoke-direct {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->startWifiSettings()V

    return-void
.end method

.method private handleUserDismissedAction()V
    .registers 5

    .line 588
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "User dismissed notification with state="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    iget v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/WifiMetrics;->incrementConnectToNetworkNotificationAction(Ljava/lang/String;II)V

    .line 591
    iget v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    if-ne v0, v3, :cond_2a

    .line 593
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mRecommendedNetwork:Landroid/net/wifi/ScanResult;

    iget-object v0, v0, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->addNetworkToBlocklist(Ljava/lang/String;)V

    .line 595
    :cond_2a
    invoke-direct {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->resetStateAndDelayNotification()V

    return-void
.end method

.method private isControllerEnabled()Z
    .registers 3

    .line 334
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mContext:Landroid/net/wifi/WifiContext;

    const-class v1, Landroid/os/UserManager;

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 335
    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->getCurrentUser()I

    move-result v1

    invoke-static {v1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 336
    iget-boolean p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mSettingEnabled:Z

    if-eqz p0, :cond_30

    const-string p0, "no_config_wifi"

    .line 337
    invoke-virtual {v0, p0, v1}, Landroid/os/UserManager;->hasUserRestrictionForUser(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0

    if-nez p0, :cond_30

    .line 339
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p0

    if-eqz p0, :cond_2e

    const-string p0, "no_add_wifi_config"

    invoke-virtual {v0, p0, v1}, Landroid/os/UserManager;->hasUserRestrictionForUser(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0

    if-nez p0, :cond_30

    :cond_2e
    const/4 p0, 0x1

    return p0

    :cond_30
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$handleConnectToNetworkAction$3(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;)V
    .registers 9

    .line 516
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mConnectHelper:Lcom/android/server/wifi/ConnectHelper;

    new-instance v1, Lcom/android/server/wifi/NetworkUpdateResult;

    .line 518
    invoke-virtual {p1}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result p1

    invoke-direct {v1, p1}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    new-instance v2, Lcom/android/server/wifi/util/ActionListenerWrapper;

    invoke-direct {v2, p2}, Lcom/android/server/wifi/util/ActionListenerWrapper;-><init>(Landroid/net/wifi/IActionListener;)V

    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mContext:Landroid/net/wifi/WifiContext;

    .line 520
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getOpPackageName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v3, 0x3e8

    .line 516
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/ConnectHelper;->connectToNetwork(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$handleConnectToNetworkAction$4()V
    .registers 3

    .line 527
    iget v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_8

    .line 528
    invoke-virtual {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->handleConnectionFailure()V

    :cond_8
    return-void
.end method

.method private synthetic lambda$handleConnectionFailure$2()V
    .registers 3

    .line 459
    iget v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_9

    const/4 v0, 0x0

    .line 460
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->clearPendingNotification(Z)V

    :cond_9
    return-void
.end method

.method private synthetic lambda$handleWifiConnected$1()V
    .registers 3

    .line 436
    iget v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    .line 437
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->clearPendingNotification(Z)V

    :cond_9
    return-void
.end method

.method private postInitialNotification(Landroid/net/wifi/ScanResult;)V
    .registers 6

    .line 467
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mRecommendedNetwork:Landroid/net/wifi/ScanResult;

    if-eqz v0, :cond_f

    iget-object v0, v0, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    iget-object v1, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    .line 468
    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    .line 472
    :cond_f
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNotificationBuilder:Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->createConnectToAvailableNetworkNotification(Ljava/lang/String;Landroid/net/wifi/ScanResult;)Landroid/app/Notification;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->postNotification(Landroid/app/Notification;)V

    .line 475
    iget v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    .line 479
    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 v2, 0x1

    if-nez v0, :cond_27

    .line 476
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/WifiMetrics;->incrementConnectToNetworkNotification(Ljava/lang/String;I)V

    goto :goto_2c

    .line 479
    :cond_27
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumNetworkRecommendationUpdates(Ljava/lang/String;)V

    .line 481
    :goto_2c
    iput v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    .line 482
    iput-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mRecommendedNetwork:Landroid/net/wifi/ScanResult;

    .line 483
    iget-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNotificationRepeatDelay:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNotificationRepeatTime:J

    return-void
.end method

.method private postNotification(Landroid/app/Notification;)V
    .registers 4

    .line 487
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    iget v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mSystemMessageNotificationId:I

    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/WifiNotificationManager;->notify(ILandroid/app/Notification;)V

    .line 488
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    const-string p1, "notification send"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private removeNetworkFromBlocklist(Ljava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    goto :goto_b

    .line 546
    :cond_3
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mBlocklistedSsids:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    :goto_b
    return-void

    .line 549
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mBlocklistedSsids:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->setNetworkRecommenderBlocklistSize(Ljava/lang/String;I)V

    .line 550
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    .line 551
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Network is removed from the network notification blocklist: \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private resetStateAndDelayNotification()V
    .registers 5

    const/4 v0, 0x0

    .line 599
    iput v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    .line 600
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNotificationRepeatDelay:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNotificationRepeatTime:J

    const/4 v0, 0x0

    .line 601
    iput-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mRecommendedNetwork:Landroid/net/wifi/ScanResult;

    return-void
.end method

.method private startWifiSettings()V
    .registers 4

    .line 567
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mContext:Landroid/net/wifi/WifiContext;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiContext;->sendBroadcast(Landroid/content/Intent;)V

    .line 568
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mContext:Landroid/net/wifi/WifiContext;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.WIFI_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x10000000

    .line 570
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    sget-object v2, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    .line 568
    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/WifiContext;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    const/4 v0, 0x0

    .line 572
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->clearPendingNotification(Z)V

    return-void
.end method


# virtual methods
.method public clearPendingNotification(Z)V
    .registers 4

    if-eqz p1, :cond_6

    const-wide/16 v0, 0x0

    .line 298
    iput-wide v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNotificationRepeatTime:J

    .line 301
    :cond_6
    iget p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    if-eqz p1, :cond_48

    .line 302
    iget-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    iget v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mSystemMessageNotificationId:I

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiNotificationManager;->cancel(I)V

    .line 303
    iget-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    const-string v0, "notification canceled"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    iget-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mRecommendedNetwork:Landroid/net/wifi/ScanResult;

    if-eqz p1, :cond_42

    .line 306
    iget-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Notification with state="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " was cleared for recommended network: \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mRecommendedNetwork:Landroid/net/wifi/ScanResult;

    iget-object v1, v1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_42
    const/4 p1, 0x0

    .line 311
    iput p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    const/4 p1, 0x0

    .line 312
    iput-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mRecommendedNetwork:Landroid/net/wifi/ScanResult;

    :cond_48
    return-void
.end method

.method createRecommendedNetworkConfig(Landroid/net/wifi/ScanResult;)Landroid/net/wifi/WifiConfiguration;
    .registers 2

    .line 556
    invoke-static {p1}, Landroid/net/wifi/util/ScanResultUtil;->createNetworkFromScanResult(Landroid/net/wifi/ScanResult;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 606
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ": "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 607
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mSettingEnabled "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mSettingEnabled:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 608
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "currentTime: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p3}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 609
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mNotificationRepeatTime: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNotificationRepeatTime:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 610
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mState: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 611
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mBlocklistedSsids: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mBlocklistedSsids:Ljava/util/Set;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public handleConnectionFailure()V
    .registers 5

    .line 447
    iget v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_6

    return-void

    .line 450
    :cond_6
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNotificationBuilder:Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->createNetworkFailedNotification(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->postNotification(Landroid/app/Notification;)V

    .line 452
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "User failed to connect to recommended network: \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mRecommendedNetwork:Landroid/net/wifi/ScanResult;

    iget-object v2, v2, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->incrementConnectToNetworkNotification(Ljava/lang/String;I)V

    .line 456
    iput v2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    .line 457
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/AvailableNetworkNotifier;)V

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public handleScanResults(Ljava/util/List;)V
    .registers 9

    .line 349
    invoke-direct {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->isControllerEnabled()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_b

    .line 350
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->clearPendingNotification(Z)V

    return-void

    .line 353
    :cond_b
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1a

    iget v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    if-ne v0, v1, :cond_1a

    .line 354
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/AvailableNetworkNotifier;->clearPendingNotification(Z)V

    return-void

    .line 359
    :cond_1a
    iget v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mClock:Lcom/android/server/wifi/Clock;

    .line 360
    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNotificationRepeatTime:J

    cmp-long v0, v3, v5

    if-gez v0, :cond_2b

    goto :goto_39

    .line 365
    :cond_2b
    iget v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    if-nez v0, :cond_34

    iget-boolean v3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mScreenOn:Z

    if-nez v3, :cond_34

    goto :goto_39

    :cond_34
    if-eqz v0, :cond_3a

    if-ne v0, v1, :cond_39

    goto :goto_3a

    :cond_39
    :goto_39
    return-void

    .line 373
    :cond_3a
    :goto_3a
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->recommendNetwork(Ljava/util/List;)Landroid/net/wifi/ScanResult;

    move-result-object p1

    if-eqz p1, :cond_44

    .line 376
    invoke-direct {p0, p1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->postInitialNotification(Landroid/net/wifi/ScanResult;)V

    return-void

    .line 378
    :cond_44
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/AvailableNetworkNotifier;->clearPendingNotification(Z)V

    return-void
.end method

.method public handleScreenStateChanged(Z)V
    .registers 2

    .line 409
    iput-boolean p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mScreenOn:Z

    return-void
.end method

.method public handleWifiConnected(Ljava/lang/String;)V
    .registers 5

    .line 420
    invoke-direct {p0, p1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->removeNetworkFromBlocklist(Ljava/lang/String;)V

    .line 421
    iget p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    const/4 v0, 0x2

    if-eq p1, v0, :cond_d

    const/4 p1, 0x1

    .line 422
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->clearPendingNotification(Z)V

    return-void

    .line 426
    :cond_d
    iget-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mNotificationBuilder:Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mRecommendedNetwork:Landroid/net/wifi/ScanResult;

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;->createNetworkConnectedNotification(Ljava/lang/String;Landroid/net/wifi/ScanResult;)Landroid/app/Notification;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->postNotification(Landroid/app/Notification;)V

    .line 429
    iget-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "User connected to recommended network: \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mRecommendedNetwork:Landroid/net/wifi/ScanResult;

    iget-object v1, v1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    iget-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mTag:Ljava/lang/String;

    const/4 v1, 0x3

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/WifiMetrics;->incrementConnectToNetworkNotification(Ljava/lang/String;I)V

    .line 433
    iput v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mState:I

    .line 434
    iget-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/AvailableNetworkNotifier;)V

    const-wide/16 v1, 0x1388

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public isSettingEnabled()Z
    .registers 1

    .line 317
    iget-boolean p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mSettingEnabled:Z

    return p0
.end method

.method public recommendNetwork(Ljava/util/List;)Landroid/net/wifi/ScanResult;
    .registers 7

    .line 392
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    const/high16 v1, -0x80000000

    move-object v2, v0

    :cond_8
    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/ScanDetail;

    .line 393
    invoke-virtual {v3}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v3

    .line 395
    iget v4, v3, Landroid/net/wifi/ScanResult;->level:I

    if-le v4, v1, :cond_8

    move-object v2, v3

    move v1, v4

    goto :goto_8

    :cond_1f
    if-eqz v2, :cond_2c

    .line 401
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mBlocklistedSsids:Ljava/util/Set;

    iget-object p1, v2, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2c

    return-object v0

    :cond_2c
    return-object v2
.end method

.method public setSettingsEnabled(Z)V
    .registers 5

    .line 328
    iput-boolean p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mSettingEnabled:Z

    .line 329
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mWifiSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mToggleSettingsKey:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    .line 330
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mContext:Landroid/net/wifi/WifiContext;

    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier;->mToggleSettingsName:Ljava/lang/String;

    invoke-virtual {v0, v1, p0, p1}, Lcom/android/server/wifi/FrameworkFacade;->setIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)Z

    return-void
.end method
