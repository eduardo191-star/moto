.class public Lcom/android/server/wifi/coex/CoexManager;
.super Ljava/lang/Object;
.source "CoexManager.java"


# static fields
.field static final CELL_CHANNEL_IDLE_DELAY_MILLIS:I = 0x7d0


# instance fields
.field private final mAvoid5gSoftApForLaaPerSubId:Landroid/util/SparseBooleanArray;

.field private final mAvoid5gWifiDirectForLaaPerSubId:Landroid/util/SparseBooleanArray;

.field private final mCallbackHandler:Landroid/os/Handler;

.field private mCarrierConfigChangedReceiver:Landroid/content/BroadcastReceiver;

.field private final mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

.field private final mCellChannelsPerSubId:Landroid/util/SparseArray;

.field private mCoexRestrictions:I

.field private final mContext:Landroid/content/Context;

.field private final mCurrentCoexUnsafeChannels:Ljava/util/List;

.field private final mDefaultTelephonyManager:Landroid/telephony/TelephonyManager;

.field private mIsUsingMockCellChannels:Z

.field private final mListeners:Ljava/util/Set;

.field private final mLock:Ljava/lang/Object;

.field private final mLteTableEntriesByBand:Landroid/util/SparseArray;

.field private final mMockCellChannels:Ljava/util/List;

.field private final mNrTableEntriesByBand:Landroid/util/SparseArray;

.field private final mRemoteCallbackList:Landroid/os/RemoteCallbackList;

.field private final mSubscriptionManager:Landroid/telephony/SubscriptionManager;

.field private final mTelephonyManagersAndCallbacks:Ljava/util/List;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallbackHandler(Lcom/android/server/wifi/coex/CoexManager;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mCallbackHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCellChannelsPerSubId(Lcom/android/server/wifi/coex/CoexManager;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mCellChannelsPerSubId:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDefaultTelephonyManager(Lcom/android/server/wifi/coex/CoexManager;)Landroid/telephony/TelephonyManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mDefaultTelephonyManager:Landroid/telephony/TelephonyManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsUsingMockCellChannels(Lcom/android/server/wifi/coex/CoexManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mIsUsingMockCellChannels:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubscriptionManager(Lcom/android/server/wifi/coex/CoexManager;)Landroid/telephony/SubscriptionManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTelephonyManagersAndCallbacks(Lcom/android/server/wifi/coex/CoexManager;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mTelephonyManagersAndCallbacks:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/coex/CoexManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetCellChannelsForAllSubIds(Lcom/android/server/wifi/coex/CoexManager;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/coex/CoexManager;->getCellChannelsForAllSubIds()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mupdateCarrierConfigs(Lcom/android/server/wifi/coex/CoexManager;Ljava/util/List;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/coex/CoexManager;->updateCarrierConfigs(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateCoexUnsafeChannels(Lcom/android/server/wifi/coex/CoexManager;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/coex/CoexManager;->updateCoexUnsafeChannels(Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiNative;Landroid/telephony/TelephonyManager;Landroid/telephony/SubscriptionManager;Landroid/telephony/CarrierConfigManager;Landroid/os/Handler;)V
    .registers 9

    .line 302
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 113
    iput-boolean v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    .line 132
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/coex/CoexManager;->mTelephonyManagersAndCallbacks:Ljava/util/List;

    .line 258
    new-instance v1, Landroid/util/SparseBooleanArray;

    invoke-direct {v1}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/coex/CoexManager;->mAvoid5gSoftApForLaaPerSubId:Landroid/util/SparseBooleanArray;

    .line 259
    new-instance v1, Landroid/util/SparseBooleanArray;

    invoke-direct {v1}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/coex/CoexManager;->mAvoid5gWifiDirectForLaaPerSubId:Landroid/util/SparseBooleanArray;

    .line 260
    new-instance v1, Lcom/android/server/wifi/coex/CoexManager$1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/coex/CoexManager$1;-><init>(Lcom/android/server/wifi/coex/CoexManager;)V

    iput-object v1, p0, Lcom/android/server/wifi/coex/CoexManager;->mCarrierConfigChangedReceiver:Landroid/content/BroadcastReceiver;

    .line 272
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/coex/CoexManager;->mCellChannelsPerSubId:Landroid/util/SparseArray;

    .line 275
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/coex/CoexManager;->mMockCellChannels:Ljava/util/List;

    .line 277
    iput-boolean v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mIsUsingMockCellChannels:Z

    .line 279
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mLock:Ljava/lang/Object;

    .line 281
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mCurrentCoexUnsafeChannels:Ljava/util/List;

    .line 286
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mLteTableEntriesByBand:Landroid/util/SparseArray;

    .line 288
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mNrTableEntriesByBand:Landroid/util/SparseArray;

    .line 291
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mListeners:Ljava/util/Set;

    .line 293
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mRemoteCallbackList:Landroid/os/RemoteCallbackList;

    .line 303
    iput-object p1, p0, Lcom/android/server/wifi/coex/CoexManager;->mContext:Landroid/content/Context;

    .line 304
    iput-object p2, p0, Lcom/android/server/wifi/coex/CoexManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 305
    iput-object p3, p0, Lcom/android/server/wifi/coex/CoexManager;->mDefaultTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 306
    iput-object p4, p0, Lcom/android/server/wifi/coex/CoexManager;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 307
    iput-object p5, p0, Lcom/android/server/wifi/coex/CoexManager;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 308
    iput-object p6, p0, Lcom/android/server/wifi/coex/CoexManager;->mCallbackHandler:Landroid/os/Handler;

    .line 309
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f02001e

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p2

    if-nez p2, :cond_7d

    .line 310
    const-string p0, "WifiCoexManager"

    const-string p1, "Default coex algorithm is disabled."

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 313
    :cond_7d
    invoke-virtual {p0}, Lcom/android/server/wifi/coex/CoexManager;->readTableFromXml()Z

    .line 314
    new-instance p2, Landroid/content/IntentFilter;

    invoke-direct {p2}, Landroid/content/IntentFilter;-><init>()V

    .line 315
    const-string p3, "android.telephony.action.CARRIER_CONFIG_CHANGED"

    invoke-virtual {p2, p3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 320
    iget-object p3, p0, Lcom/android/server/wifi/coex/CoexManager;->mCarrierConfigChangedReceiver:Landroid/content/BroadcastReceiver;

    const/4 p5, 0x0

    invoke-virtual {p1, p3, p2, p5, p6}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 323
    new-instance p1, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    invoke-direct {p1, p6}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    new-instance p2, Lcom/android/server/wifi/coex/CoexManager$CoexOnSubscriptionsChangedListener;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/coex/CoexManager$CoexOnSubscriptionsChangedListener;-><init>(Lcom/android/server/wifi/coex/CoexManager;)V

    invoke-virtual {p4, p1, p2}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Ljava/util/concurrent/Executor;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    return-void
.end method

.method private getCellChannelsForAllSubIds()Ljava/util/List;
    .registers 5

    .line 902
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 903
    iget-object v1, p0, Lcom/android/server/wifi/coex/CoexManager;->mCellChannelsPerSubId:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v1, :cond_1c

    .line 904
    iget-object v3, p0, Lcom/android/server/wifi/coex/CoexManager;->mCellChannelsPerSubId:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_1c
    return-object v0
.end method

.method private notifyListeners()V
    .registers 2

    .line 448
    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mListeners:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/coex/CoexManager$CoexListener;

    .line 449
    invoke-interface {v0}, Lcom/android/server/wifi/coex/CoexManager$CoexListener;->onCoexUnsafeChannelsChanged()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private notifyRemoteCallbacks()V
    .registers 7

    .line 454
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_37

    .line 457
    :try_start_9
    iget-object v2, p0, Lcom/android/server/wifi/coex/CoexManager;->mLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_c} :catch_20

    .line 458
    :try_start_c
    iget-object v3, p0, Lcom/android/server/wifi/coex/CoexManager;->mRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/ICoexCallback;

    iget-object v4, p0, Lcom/android/server/wifi/coex/CoexManager;->mCurrentCoexUnsafeChannels:Ljava/util/List;

    iget v5, p0, Lcom/android/server/wifi/coex/CoexManager;->mCoexRestrictions:I

    invoke-interface {v3, v4, v5}, Landroid/net/wifi/ICoexCallback;->onCoexUnsafeChannelsChanged(Ljava/util/List;I)V

    .line 460
    monitor-exit v2

    goto :goto_34

    :catchall_1d
    move-exception v3

    monitor-exit v2
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_1d

    :try_start_1f
    throw v3
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_20} :catch_20

    :catch_20
    move-exception v2

    .line 462
    const-string v3, "WifiCoexManager"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onCoexUnsafeChannelsChanged: remote exception -- "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_34
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 465
    :cond_37
    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private updateCarrierConfigs(Ljava/util/List;)Z
    .registers 8

    .line 818
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mAvoid5gSoftApForLaaPerSubId:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0}, Landroid/util/SparseBooleanArray;->clone()Landroid/util/SparseBooleanArray;

    move-result-object v0

    .line 819
    iget-object v1, p0, Lcom/android/server/wifi/coex/CoexManager;->mAvoid5gWifiDirectForLaaPerSubId:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1}, Landroid/util/SparseBooleanArray;->clone()Landroid/util/SparseBooleanArray;

    move-result-object v1

    .line 820
    iget-object v2, p0, Lcom/android/server/wifi/coex/CoexManager;->mAvoid5gSoftApForLaaPerSubId:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->clear()V

    .line 821
    iget-object v2, p0, Lcom/android/server/wifi/coex/CoexManager;->mAvoid5gWifiDirectForLaaPerSubId:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->clear()V

    if-eqz p1, :cond_4b

    .line 823
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1c
    :goto_1c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/SubscriptionInfo;

    .line 824
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    .line 825
    iget-object v3, p0, Lcom/android/server/wifi/coex/CoexManager;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    invoke-virtual {v3, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v3

    if-eqz v3, :cond_1c

    .line 827
    iget-object v4, p0, Lcom/android/server/wifi/coex/CoexManager;->mAvoid5gSoftApForLaaPerSubId:Landroid/util/SparseBooleanArray;

    const-string v5, "wifi.avoid_5ghz_softap_for_laa_bool"

    invoke-virtual {v3, v5}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v4, v2, v5}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 829
    iget-object v4, p0, Lcom/android/server/wifi/coex/CoexManager;->mAvoid5gWifiDirectForLaaPerSubId:Landroid/util/SparseBooleanArray;

    const-string v5, "wifi.avoid_5ghz_wifi_direct_for_laa_bool"

    invoke-virtual {v3, v5}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v4, v2, v3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    goto :goto_1c

    .line 834
    :cond_4b
    iget-object p1, p0, Lcom/android/server/wifi/coex/CoexManager;->mAvoid5gSoftApForLaaPerSubId:Landroid/util/SparseBooleanArray;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5e

    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mAvoid5gWifiDirectForLaaPerSubId:Landroid/util/SparseBooleanArray;

    .line 835
    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5c

    goto :goto_5e

    :cond_5c
    const/4 p0, 0x0

    return p0

    :cond_5e
    :goto_5e
    const/4 p0, 0x1

    return p0
.end method

.method private updateCoexUnsafeChannels(Ljava/util/List;)V
    .registers 34

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 483
    const-string v2, "WifiCoexManager"

    if-nez v1, :cond_e

    .line 484
    const-string v0, "updateCoexUnsafeChannels called with null cell channel list"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 487
    :cond_e
    iget-boolean v3, v0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_23

    .line 488
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "updateCoexUnsafeChannels called with cell channels: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    :cond_23
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 498
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const v10, 0x7fffffff

    const v11, 0x7fffffff

    :goto_35
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_501

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;

    .line 500
    invoke-virtual {v12}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getRat()I

    move-result v5

    const/16 v6, 0xd

    if-eq v5, v6, :cond_5c

    const/16 v6, 0x14

    if-eq v5, v6, :cond_4f

    const/4 v5, 0x0

    goto :goto_68

    .line 505
    :cond_4f
    iget-object v5, v0, Lcom/android/server/wifi/coex/CoexManager;->mNrTableEntriesByBand:Landroid/util/SparseArray;

    invoke-virtual {v12}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getBand()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/coex/Entry;

    goto :goto_68

    .line 502
    :cond_5c
    iget-object v5, v0, Lcom/android/server/wifi/coex/CoexManager;->mLteTableEntriesByBand:Landroid/util/SparseArray;

    invoke-virtual {v12}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getBand()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/coex/Entry;

    .line 510
    :goto_68
    invoke-virtual {v12}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkFreqKhz()I

    move-result v6

    .line 511
    invoke-virtual {v12}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkBandwidthKhz()I

    move-result v14

    .line 512
    invoke-virtual {v12}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getUplinkFreqKhz()I

    move-result v15

    .line 513
    invoke-virtual {v12}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getUplinkBandwidthKhz()I

    move-result v13

    .line 514
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz v5, :cond_3fb

    .line 517
    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Entry;->hasPowerCapDbm()Z

    move-result v18

    if-eqz v18, :cond_ae

    move-object/from16 v27, v4

    .line 518
    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Entry;->getPowerCapDbm()I

    move-result v4

    move-object/from16 v18, v5

    .line 519
    iget-boolean v5, v0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz v5, :cond_ab

    .line 520
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move/from16 v28, v7

    const-string v7, " sets wifi power cap "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b7

    :cond_ab
    move/from16 v28, v7

    goto :goto_b7

    :cond_ae
    move-object/from16 v27, v4

    move-object/from16 v18, v5

    move/from16 v28, v7

    const v4, 0x7fffffff

    .line 525
    :goto_b7
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/wifi/coex/Entry;->getParams()Lcom/android/server/wifi/coex/Params;

    move-result-object v5

    .line 526
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/wifi/coex/Entry;->getOverride()Lcom/android/server/wifi/coex/Override;

    move-result-object v7

    if-eqz v5, :cond_2de

    .line 529
    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Params;->getNeighborThresholds()Lcom/android/server/wifi/coex/NeighborThresholds;

    move-result-object v7

    .line 530
    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Params;->getHarmonicParams2g()Lcom/android/server/wifi/coex/HarmonicParams;

    move-result-object v17

    .line 531
    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Params;->getHarmonicParams5g()Lcom/android/server/wifi/coex/HarmonicParams;

    move-result-object v18

    .line 532
    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Params;->getIntermodParams2g()Lcom/android/server/wifi/coex/IntermodParams;

    move-result-object v29

    .line 533
    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Params;->getIntermodParams2g()Lcom/android/server/wifi/coex/IntermodParams;

    move-result-object v30

    .line 534
    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Params;->getDefaultChannels()Lcom/android/server/wifi/coex/DefaultChannels;

    move-result-object v5

    if-ltz v6, :cond_116

    if-lez v14, :cond_116

    if-eqz v7, :cond_116

    .line 537
    invoke-virtual {v7}, Lcom/android/server/wifi/coex/NeighborThresholds;->hasCellVictimMhz()Z

    move-result v19

    if-eqz v19, :cond_116

    move-object/from16 v31, v5

    .line 542
    invoke-virtual {v7}, Lcom/android/server/wifi/coex/NeighborThresholds;->getCellVictimMhz()I

    move-result v5

    mul-int/lit16 v5, v5, 0x3e8

    .line 539
    invoke-static {v6, v14, v5, v4}, Lcom/android/server/wifi/coex/CoexUtils;->getNeighboringCoexUnsafeChannels(IIII)Ljava/util/List;

    move-result-object v5

    .line 544
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_118

    .line 545
    iget-boolean v6, v0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz v6, :cond_112

    .line 546
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v14, " is neighboring victim of "

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 549
    :cond_112
    invoke-interface {v1, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_118

    :cond_116
    move-object/from16 v31, v5

    :cond_118
    :goto_118
    if-ltz v15, :cond_2bc

    if-lez v13, :cond_2bc

    if-eqz v7, :cond_152

    .line 555
    invoke-virtual {v7}, Lcom/android/server/wifi/coex/NeighborThresholds;->hasWifiVictimMhz()Z

    move-result v5

    if-eqz v5, :cond_152

    .line 560
    invoke-virtual {v7}, Lcom/android/server/wifi/coex/NeighborThresholds;->getWifiVictimMhz()I

    move-result v5

    mul-int/lit16 v5, v5, 0x3e8

    .line 557
    invoke-static {v15, v13, v5, v4}, Lcom/android/server/wifi/coex/CoexUtils;->getNeighboringCoexUnsafeChannels(IIII)Ljava/util/List;

    move-result-object v5

    .line 562
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_152

    .line 563
    iget-boolean v6, v0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz v6, :cond_14f

    .line 564
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " is neighboring aggressor to "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 567
    :cond_14f
    invoke-interface {v1, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 570
    :cond_152
    const-string v5, " has harmonic interference with "

    if-eqz v17, :cond_184

    .line 575
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/wifi/coex/HarmonicParams;->getN()I

    move-result v6

    .line 576
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/wifi/coex/HarmonicParams;->getOverlap()I

    move-result v7

    .line 572
    invoke-static {v15, v13, v6, v7, v4}, Lcom/android/server/wifi/coex/CoexUtils;->get2gHarmonicCoexUnsafeChannels(IIIII)Ljava/util/List;

    move-result-object v6

    .line 578
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_184

    .line 579
    iget-boolean v7, v0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz v7, :cond_181

    .line 580
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 583
    :cond_181
    invoke-interface {v1, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_184
    if-eqz v18, :cond_1b4

    .line 591
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/wifi/coex/HarmonicParams;->getN()I

    move-result v6

    .line 592
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/wifi/coex/HarmonicParams;->getOverlap()I

    move-result v7

    .line 588
    invoke-static {v15, v13, v6, v7, v4}, Lcom/android/server/wifi/coex/CoexUtils;->get5gHarmonicCoexUnsafeChannels(IIIII)Ljava/util/List;

    move-result-object v6

    .line 594
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1b4

    .line 595
    iget-boolean v7, v0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz v7, :cond_1b1

    .line 596
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 599
    :cond_1b1
    invoke-interface {v1, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 603
    :cond_1b4
    const-string v5, " have intermod interference on "

    const-string v6, " and "

    if-eqz v29, :cond_22c

    .line 604
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1be
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_22c

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;

    .line 605
    invoke-virtual {v14}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkFreqKhz()I

    move-result v17

    if-ltz v17, :cond_21f

    .line 606
    invoke-virtual {v14}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkBandwidthKhz()I

    move-result v17

    if-lez v17, :cond_21f

    .line 611
    invoke-virtual {v14}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkFreqKhz()I

    move-result v19

    .line 612
    invoke-virtual {v14}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkBandwidthKhz()I

    move-result v20

    .line 613
    invoke-virtual/range {v29 .. v29}, Lcom/android/server/wifi/coex/IntermodParams;->getN()I

    move-result v21

    .line 614
    invoke-virtual/range {v29 .. v29}, Lcom/android/server/wifi/coex/IntermodParams;->getM()I

    move-result v22

    .line 615
    invoke-virtual/range {v29 .. v29}, Lcom/android/server/wifi/coex/IntermodParams;->getOverlap()I

    move-result v23

    const/16 v24, 0x1

    move/from16 v25, v4

    move/from16 v18, v13

    move/from16 v17, v15

    .line 608
    invoke-static/range {v17 .. v25}, Lcom/android/server/wifi/coex/CoexUtils;->getIntermodCoexUnsafeChannels(IIIIIIIII)Ljava/util/List;

    move-result-object v4

    .line 618
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_225

    .line 619
    iget-boolean v13, v0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz v13, :cond_21b

    .line 620
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v2, v13}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 624
    :cond_21b
    invoke-interface {v1, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_225

    :cond_21f
    move/from16 v25, v4

    move/from16 v18, v13

    move/from16 v17, v15

    :cond_225
    :goto_225
    move/from16 v15, v17

    move/from16 v13, v18

    move/from16 v4, v25

    goto :goto_1be

    :cond_22c
    move/from16 v25, v4

    move/from16 v18, v13

    move/from16 v17, v15

    if-eqz v30, :cond_2b5

    .line 630
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_238
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2b5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;

    .line 631
    invoke-virtual {v7}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkFreqKhz()I

    move-result v13

    if-ltz v13, :cond_2a0

    .line 632
    invoke-virtual {v7}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkBandwidthKhz()I

    move-result v13

    if-lez v13, :cond_2a0

    .line 637
    invoke-virtual {v7}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkFreqKhz()I

    move-result v19

    .line 638
    invoke-virtual {v7}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getDownlinkBandwidthKhz()I

    move-result v20

    .line 639
    invoke-virtual/range {v30 .. v30}, Lcom/android/server/wifi/coex/IntermodParams;->getN()I

    move-result v21

    .line 640
    invoke-virtual/range {v30 .. v30}, Lcom/android/server/wifi/coex/IntermodParams;->getM()I

    move-result v22

    .line 641
    invoke-virtual/range {v30 .. v30}, Lcom/android/server/wifi/coex/IntermodParams;->getOverlap()I

    move-result v23

    const/16 v24, 0x2

    .line 634
    invoke-static/range {v17 .. v25}, Lcom/android/server/wifi/coex/CoexUtils;->getIntermodCoexUnsafeChannels(IIIIIIIII)Ljava/util/List;

    move-result-object v13

    move/from16 v14, v17

    move/from16 v15, v18

    move-object/from16 v17, v4

    move/from16 v4, v25

    .line 644
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v18

    if-nez v18, :cond_29d

    move/from16 v18, v9

    .line 645
    iget-boolean v9, v0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz v9, :cond_299

    .line 646
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 650
    :cond_299
    invoke-interface {v1, v13}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_2aa

    :cond_29d
    move/from16 v18, v9

    goto :goto_2aa

    :cond_2a0
    move/from16 v14, v17

    move/from16 v15, v18

    move-object/from16 v17, v4

    move/from16 v18, v9

    move/from16 v4, v25

    :goto_2aa
    move/from16 v25, v4

    move-object/from16 v4, v17

    move/from16 v9, v18

    move/from16 v17, v14

    move/from16 v18, v15

    goto :goto_238

    :cond_2b5
    move/from16 v14, v17

    move/from16 v15, v18

    move/from16 v18, v9

    goto :goto_2c0

    :cond_2bc
    move/from16 v18, v9

    move v14, v15

    move v15, v13

    :goto_2c0
    if-eqz v31, :cond_403

    .line 659
    invoke-virtual/range {v31 .. v31}, Lcom/android/server/wifi/coex/DefaultChannels;->hasDefault2g()Z

    move-result v4

    if-eqz v4, :cond_2cf

    .line 660
    invoke-virtual/range {v31 .. v31}, Lcom/android/server/wifi/coex/DefaultChannels;->getDefault2g()I

    move-result v4

    if-ge v4, v10, :cond_2cf

    move v10, v4

    .line 665
    :cond_2cf
    invoke-virtual/range {v31 .. v31}, Lcom/android/server/wifi/coex/DefaultChannels;->hasDefault5g()Z

    move-result v4

    if-eqz v4, :cond_403

    .line 666
    invoke-virtual/range {v31 .. v31}, Lcom/android/server/wifi/coex/DefaultChannels;->getDefault5g()I

    move-result v4

    if-ge v4, v11, :cond_403

    move v11, v4

    goto/16 :goto_403

    :cond_2de
    move/from16 v18, v9

    move v14, v15

    move v15, v13

    if-eqz v7, :cond_403

    .line 674
    invoke-virtual {v7}, Lcom/android/server/wifi/coex/Override;->getOverride2g()Lcom/android/server/wifi/coex/Override2g;

    move-result-object v5

    if-eqz v5, :cond_358

    .line 676
    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Override2g;->getChannel()Ljava/util/List;

    move-result-object v6

    .line 677
    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Override2g;->getCategory()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2f6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_319

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/wifi/coex/OverrideCategory2g;

    .line 678
    sget-object v13, Lcom/android/server/wifi/coex/OverrideCategory2g;->all:Lcom/android/server/wifi/coex/OverrideCategory2g;

    invoke-virtual {v13, v9}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2f6

    const/4 v9, 0x1

    :goto_30b
    const/16 v13, 0xe

    if-gt v9, v13, :cond_2f6

    .line 680
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v6, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_30b

    .line 684
    :cond_319
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_358

    .line 685
    iget-boolean v5, v0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz v5, :cond_33a

    .line 686
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, " sets override 2g channels "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 689
    :cond_33a
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_33e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_358

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 690
    new-instance v9, Landroid/net/wifi/CoexUnsafeChannel;

    const/4 v13, 0x1

    invoke-direct {v9, v13, v6, v4}, Landroid/net/wifi/CoexUnsafeChannel;-><init>(III)V

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_33e

    .line 695
    :cond_358
    invoke-virtual {v7}, Lcom/android/server/wifi/coex/Override;->getOverride5g()Lcom/android/server/wifi/coex/Override5g;

    move-result-object v5

    if-eqz v5, :cond_403

    .line 697
    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Override5g;->getChannel()Ljava/util/List;

    move-result-object v6

    .line 698
    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Override5g;->getCategory()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_36a
    :goto_36a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3bc

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/wifi/coex/OverrideCategory5g;

    .line 699
    sget-object v9, Lcom/android/server/wifi/coex/OverrideCategory5g;->_20Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

    invoke-virtual {v9, v7}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_384

    .line 700
    sget-object v7, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_20_MHZ:Ljava/util/NavigableSet;

    invoke-interface {v6, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_36a

    .line 701
    :cond_384
    sget-object v9, Lcom/android/server/wifi/coex/OverrideCategory5g;->_40Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

    invoke-virtual {v9, v7}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_392

    .line 702
    sget-object v7, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_40_MHZ:Ljava/util/NavigableSet;

    invoke-interface {v6, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_36a

    .line 703
    :cond_392
    sget-object v9, Lcom/android/server/wifi/coex/OverrideCategory5g;->_80Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

    invoke-virtual {v9, v7}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3a0

    .line 704
    sget-object v7, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_80_MHZ:Ljava/util/NavigableSet;

    invoke-interface {v6, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_36a

    .line 705
    :cond_3a0
    sget-object v9, Lcom/android/server/wifi/coex/OverrideCategory5g;->_160Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

    invoke-virtual {v9, v7}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3ae

    .line 706
    sget-object v7, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ_160_MHZ:Ljava/util/NavigableSet;

    invoke-interface {v6, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_36a

    .line 707
    :cond_3ae
    sget-object v9, Lcom/android/server/wifi/coex/OverrideCategory5g;->all:Lcom/android/server/wifi/coex/OverrideCategory5g;

    invoke-virtual {v9, v7}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_36a

    .line 708
    sget-object v7, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ:Ljava/util/NavigableSet;

    invoke-interface {v6, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_36a

    .line 711
    :cond_3bc
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_403

    .line 712
    iget-boolean v5, v0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz v5, :cond_3dd

    .line 713
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " sets override 5g channels "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 716
    :cond_3dd
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3e1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_403

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 717
    new-instance v7, Landroid/net/wifi/CoexUnsafeChannel;

    const/4 v9, 0x2

    invoke-direct {v7, v9, v6, v4}, Landroid/net/wifi/CoexUnsafeChannel;-><init>(III)V

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3e1

    :cond_3fb
    move-object/from16 v27, v4

    move/from16 v28, v7

    move/from16 v18, v9

    move v14, v15

    move v15, v13

    .line 725
    :cond_403
    :goto_403
    invoke-virtual {v12}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getRat()I

    move-result v4

    const/16 v5, 0xd

    if-ne v4, v5, :cond_481

    .line 726
    invoke-virtual {v12}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getBand()I

    move-result v4

    const/16 v5, 0x2e

    if-ne v4, v5, :cond_481

    .line 727
    iget-object v4, v0, Lcom/android/server/wifi/coex/CoexManager;->mAvoid5gSoftApForLaaPerSubId:Landroid/util/SparseBooleanArray;

    .line 728
    invoke-virtual {v12}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getSubId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v4

    .line 729
    iget-object v5, v0, Lcom/android/server/wifi/coex/CoexManager;->mAvoid5gWifiDirectForLaaPerSubId:Landroid/util/SparseBooleanArray;

    .line 730
    invoke-virtual {v12}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;->getSubId()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v5

    if-nez v4, :cond_42b

    if-eqz v5, :cond_481

    .line 732
    :cond_42b
    sget-object v6, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ:Ljava/util/NavigableSet;

    invoke-interface {v6}, Ljava/util/NavigableSet;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_431
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_44b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 733
    new-instance v9, Landroid/net/wifi/CoexUnsafeChannel;

    const/4 v13, 0x2

    invoke-direct {v9, v13, v7}, Landroid/net/wifi/CoexUnsafeChannel;-><init>(II)V

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_431

    :cond_44b
    if-eqz v4, :cond_465

    .line 737
    iget-boolean v4, v0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz v4, :cond_462

    .line 738
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Avoiding 5g softap due to LAA channel "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_462
    or-int/lit8 v7, v28, 0x2

    goto :goto_467

    :cond_465
    move/from16 v7, v28

    :goto_467
    if-eqz v5, :cond_483

    .line 743
    iget-boolean v4, v0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz v4, :cond_47e

    .line 744
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Avoiding 5g wifi direct due to LAA channel "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_47e
    or-int/lit8 v7, v7, 0x1

    goto :goto_483

    :cond_481
    move/from16 v7, v28

    .line 752
    :cond_483
    :goto_483
    iget-object v4, v0, Lcom/android/server/wifi/coex/CoexManager;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f02001c

    .line 753
    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v5

    if-eqz v5, :cond_4a4

    if-ltz v14, :cond_4a4

    if-ltz v15, :cond_4a4

    const v5, 0x7f05001f

    .line 757
    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v4

    .line 755
    invoke-static {v14, v15, v4}, Lcom/android/server/wifi/coex/CoexUtils;->getCoexUnsafeChannelsForGpsL1(III)Ljava/util/List;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 763
    :cond_4a4
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    move/from16 v9, v18

    const/4 v5, 0x0

    :goto_4ab
    if-ge v5, v4, :cond_4fb

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Landroid/net/wifi/CoexUnsafeChannel;

    .line 764
    invoke-virtual {v6}, Landroid/net/wifi/CoexUnsafeChannel;->getBand()I

    move-result v12

    .line 765
    invoke-virtual {v6}, Landroid/net/wifi/CoexUnsafeChannel;->getChannel()I

    move-result v13

    .line 766
    new-instance v14, Landroid/util/Pair;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-direct {v14, v15, v13}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 768
    invoke-interface {v3, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/net/wifi/CoexUnsafeChannel;

    if-eqz v13, :cond_4e9

    .line 770
    invoke-virtual {v6}, Landroid/net/wifi/CoexUnsafeChannel;->getPowerCapDbm()I

    move-result v12

    const v15, 0x7fffffff

    if-ne v12, v15, :cond_4dc

    goto :goto_4ab

    .line 773
    :cond_4dc
    invoke-virtual {v13}, Landroid/net/wifi/CoexUnsafeChannel;->getPowerCapDbm()I

    move-result v12

    if-eq v12, v15, :cond_4f7

    .line 775
    invoke-virtual {v6}, Landroid/net/wifi/CoexUnsafeChannel;->getPowerCapDbm()I

    move-result v13

    if-ge v12, v13, :cond_4f7

    goto :goto_4ab

    :cond_4e9
    const/4 v13, 0x1

    const v15, 0x7fffffff

    if-ne v12, v13, :cond_4f2

    add-int/lit8 v8, v8, 0x1

    goto :goto_4f7

    :cond_4f2
    const/4 v13, 0x2

    if-ne v12, v13, :cond_4f7

    add-int/lit8 v9, v9, 0x1

    .line 787
    :cond_4f7
    :goto_4f7
    invoke-interface {v3, v14, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4ab

    :cond_4fb
    move-object/from16 v1, p1

    move-object/from16 v4, v27

    goto/16 :goto_35

    :cond_501
    move/from16 v28, v7

    move/from16 v18, v9

    if-nez v28, :cond_56b

    .line 793
    const-string v1, " from unsafe set."

    const/16 v13, 0xe

    if-ne v8, v13, :cond_537

    .line 794
    iget-boolean v4, v0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz v4, :cond_525

    .line 795
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Omitting default 2g channel "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 798
    :cond_525
    new-instance v4, Landroid/util/Pair;

    const/16 v26, 0x1

    .line 799
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 798
    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 801
    :cond_537
    sget-object v4, Lcom/android/server/wifi/coex/CoexUtils;->CHANNEL_SET_5_GHZ:Ljava/util/NavigableSet;

    invoke-interface {v4}, Ljava/util/NavigableSet;->size()I

    move-result v4

    move/from16 v5, v18

    if-ne v5, v4, :cond_56b

    .line 802
    iget-boolean v4, v0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz v4, :cond_559

    .line 803
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Omitting default 5g channel "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 806
    :cond_559
    new-instance v1, Landroid/util/Pair;

    const/16 v16, 0x2

    .line 807
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v1, v2, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 806
    invoke-interface {v3, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 810
    :cond_56b
    new-instance v1, Ljava/util/ArrayList;

    .line 811
    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move/from16 v5, v28

    .line 810
    invoke-virtual {v0, v1, v5}, Lcom/android/server/wifi/coex/CoexManager;->setCoexUnsafeChannels(Ljava/util/List;I)V

    return-void
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 2

    .line 913
    iput-boolean p1, p0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public getCellChannels()Ljava/util/List;
    .registers 2

    .line 895
    iget-boolean v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mIsUsingMockCellChannels:Z

    if-eqz v0, :cond_7

    .line 896
    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mMockCellChannels:Ljava/util/List;

    return-object p0

    .line 898
    :cond_7
    invoke-direct {p0}, Lcom/android/server/wifi/coex/CoexManager;->getCellChannelsForAllSubIds()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getCoexRestrictions()I
    .registers 1

    .line 352
    iget p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mCoexRestrictions:I

    return p0
.end method

.method public getCoexUnsafeChannels()Ljava/util/List;
    .registers 3

    .line 340
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 341
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mCurrentCoexUnsafeChannels:Ljava/util/List;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception p0

    .line 342
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method readTableFromXml()Z
    .registers 9

    .line 844
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080006

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 846
    const-string v2, "WifiCoexManager"

    if-nez v0, :cond_18

    .line 847
    const-string p0, "Coex table filepath was null"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 850
    :cond_18
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 851
    :try_start_1d
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_27
    .catch Ljava/io/FileNotFoundException; {:try_start_1d .. :try_end_27} :catch_9e
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_27} :catch_81

    .line 852
    :try_start_27
    iget-object v4, p0, Lcom/android/server/wifi/coex/CoexManager;->mLteTableEntriesByBand:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->clear()V

    .line 853
    iget-object v4, p0, Lcom/android/server/wifi/coex/CoexManager;->mNrTableEntriesByBand:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->clear()V

    .line 854
    invoke-static {v0}, Lcom/android/server/wifi/coex/XmlParser;->readTable(Ljava/io/InputStream;)Lcom/android/server/wifi/coex/Table;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/wifi/coex/Table;->getEntry()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3d
    :goto_3d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_77

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/coex/Entry;

    .line 855
    sget-object v6, Lcom/android/server/wifi/coex/RatType;->LTE:Lcom/android/server/wifi/coex/RatType;

    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Entry;->getRat()Lcom/android/server/wifi/coex/RatType;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_61

    .line 856
    iget-object v6, p0, Lcom/android/server/wifi/coex/CoexManager;->mLteTableEntriesByBand:Landroid/util/SparseArray;

    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Entry;->getBand()I

    move-result v7

    invoke-virtual {v6, v7, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_3d

    :catchall_5f
    move-exception p0

    goto :goto_83

    .line 857
    :cond_61
    sget-object v6, Lcom/android/server/wifi/coex/RatType;->NR:Lcom/android/server/wifi/coex/RatType;

    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Entry;->getRat()Lcom/android/server/wifi/coex/RatType;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3d

    .line 858
    iget-object v6, p0, Lcom/android/server/wifi/coex/CoexManager;->mNrTableEntriesByBand:Landroid/util/SparseArray;

    invoke-virtual {v5}, Lcom/android/server/wifi/coex/Entry;->getBand()I

    move-result v7

    invoke-virtual {v6, v7, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_3d

    .line 861
    :cond_77
    const-string p0, "Successfully read coex table from file"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7c
    .catchall {:try_start_27 .. :try_end_7c} :catchall_5f

    const/4 p0, 0x1

    .line 863
    :try_start_7d
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_80
    .catch Ljava/io/FileNotFoundException; {:try_start_7d .. :try_end_80} :catch_9e
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_80} :catch_81

    return p0

    :catch_81
    move-exception p0

    goto :goto_8c

    .line 851
    :goto_83
    :try_start_83
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_86
    .catchall {:try_start_83 .. :try_end_86} :catchall_87

    goto :goto_8b

    :catchall_87
    move-exception v0

    :try_start_88
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8b
    throw p0
    :try_end_8c
    .catch Ljava/io/FileNotFoundException; {:try_start_88 .. :try_end_8c} :catch_9e
    .catch Ljava/lang/Exception; {:try_start_88 .. :try_end_8c} :catch_81

    .line 866
    :goto_8c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Failed to read coex table file: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_af

    .line 864
    :catch_9e
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "No coex table file found at "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_af
    return v1
.end method

.method public registerCoexListener(Lcom/android/server/wifi/coex/CoexManager$CoexListener;)V
    .registers 2

    if-nez p1, :cond_a

    .line 401
    const-string p0, "WifiCoexManager"

    const-string p1, "registerCoexListener called with null listener"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 404
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mListeners:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerRemoteCoexCallback(Landroid/net/wifi/ICoexCallback;)V
    .registers 4

    .line 428
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 430
    :try_start_5
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_8} :catch_14

    .line 431
    :try_start_8
    iget-object v1, p0, Lcom/android/server/wifi/coex/CoexManager;->mCurrentCoexUnsafeChannels:Ljava/util/List;

    iget p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mCoexRestrictions:I

    invoke-interface {p1, v1, p0}, Landroid/net/wifi/ICoexCallback;->onCoexUnsafeChannelsChanged(Ljava/util/List;I)V

    .line 432
    monitor-exit v0

    return-void

    :catchall_11
    move-exception p0

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_8 .. :try_end_13} :catchall_11

    :try_start_13
    throw p0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_14} :catch_14

    :catch_14
    move-exception p0

    .line 434
    const-string p1, "WifiCoexManager"

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onCoexUnsafeChannelsChanged: remote exception -- "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public resetMockCellChannels()V
    .registers 2

    const/4 v0, 0x0

    .line 886
    iput-boolean v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mIsUsingMockCellChannels:Z

    .line 887
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mMockCellChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 888
    invoke-direct {p0}, Lcom/android/server/wifi/coex/CoexManager;->getCellChannelsForAllSubIds()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/coex/CoexManager;->updateCoexUnsafeChannels(Ljava/util/List;)V

    return-void
.end method

.method public setCoexUnsafeChannels(Ljava/util/List;I)V
    .registers 7

    .line 367
    const-string v0, "Current unsafe channels: "

    if-nez p1, :cond_c

    .line 368
    const-string p0, "WifiCoexManager"

    const-string p1, "setCoexUnsafeChannels called with null unsafe channel set"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_c
    and-int/lit8 v1, p2, -0x8

    if-eqz v1, :cond_18

    .line 373
    const-string p0, "WifiCoexManager"

    const-string p1, "setCoexUnsafeChannels called with undefined restriction flags"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 376
    :cond_18
    iget-object v1, p0, Lcom/android/server/wifi/coex/CoexManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 377
    :try_start_1b
    new-instance v2, Ljava/util/HashSet;

    iget-object v3, p0, Lcom/android/server/wifi/coex/CoexManager;->mCurrentCoexUnsafeChannels:Ljava/util/List;

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    iget v2, p0, Lcom/android/server/wifi/coex/CoexManager;->mCoexRestrictions:I

    if-ne v2, p2, :cond_35

    .line 380
    monitor-exit v1

    return-void

    :catchall_33
    move-exception p0

    goto :goto_73

    .line 382
    :cond_35
    iget-object v2, p0, Lcom/android/server/wifi/coex/CoexManager;->mCurrentCoexUnsafeChannels:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 383
    iget-object v2, p0, Lcom/android/server/wifi/coex/CoexManager;->mCurrentCoexUnsafeChannels:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 384
    iput p2, p0, Lcom/android/server/wifi/coex/CoexManager;->mCoexRestrictions:I

    .line 385
    iget-boolean p1, p0, Lcom/android/server/wifi/coex/CoexManager;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_62

    .line 386
    const-string p1, "WifiCoexManager"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mCurrentCoexUnsafeChannels:Ljava/util/List;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", restrictions: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mCoexRestrictions:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    :cond_62
    iget-object p1, p0, Lcom/android/server/wifi/coex/CoexManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p2, p0, Lcom/android/server/wifi/coex/CoexManager;->mCurrentCoexUnsafeChannels:Ljava/util/List;

    iget v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mCoexRestrictions:I

    invoke-virtual {p1, p2, v0}, Lcom/android/server/wifi/WifiNative;->setCoexUnsafeChannels(Ljava/util/List;I)V

    .line 390
    monitor-exit v1
    :try_end_6c
    .catchall {:try_start_1b .. :try_end_6c} :catchall_33

    .line 391
    invoke-direct {p0}, Lcom/android/server/wifi/coex/CoexManager;->notifyListeners()V

    .line 392
    invoke-direct {p0}, Lcom/android/server/wifi/coex/CoexManager;->notifyRemoteCallbacks()V

    return-void

    .line 390
    :goto_73
    :try_start_73
    monitor-exit v1
    :try_end_74
    .catchall {:try_start_73 .. :try_end_74} :catchall_33

    throw p0
.end method

.method public setMockCellChannels(Ljava/util/List;)V
    .registers 3

    const/4 v0, 0x1

    .line 876
    iput-boolean v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mIsUsingMockCellChannels:Z

    .line 877
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mMockCellChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 878
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager;->mMockCellChannels:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 879
    iget-object p1, p0, Lcom/android/server/wifi/coex/CoexManager;->mMockCellChannels:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/coex/CoexManager;->updateCoexUnsafeChannels(Ljava/util/List;)V

    return-void
.end method

.method public unregisterCoexListener(Lcom/android/server/wifi/coex/CoexManager$CoexListener;)V
    .registers 4

    .line 412
    const-string v0, "WifiCoexManager"

    if-nez p1, :cond_a

    .line 413
    const-string p0, "unregisterCoexListener called with null listener"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 416
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mListeners:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_23

    .line 417
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "unregisterCoexListener called on listener that was not registered: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_23
    return-void
.end method

.method public unregisterRemoteCoexCallback(Landroid/net/wifi/ICoexCallback;)V
    .registers 2

    .line 444
    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager;->mRemoteCallbackList:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    return-void
.end method
