.class public Lcom/android/server/wifi/WifiCarrierInfoManager;
.super Ljava/lang/Object;
.source "WifiCarrierInfoManager.java"


# static fields
.field public static final CONFIG_WIFI_OOB_PSEUDONYM_ENABLED:Ljava/lang/String; = "config_wifiOobPseudonymEnabled"

.field private static final CONTENT_URI:Landroid/net/Uri;

.field private static final EAP_METHOD_PREFIX:Ljava/util/HashMap;

.field public static final EXTRA_CARRIER_ID:Ljava/lang/String; = "com.android.server.wifi.extra.CarrierNetwork.CARRIER_ID"

.field public static final EXTRA_CARRIER_NAME:Ljava/lang/String; = "com.android.server.wifi.extra.CarrierNetwork.CARRIER_NAME"

.field public static final NOTIFICATION_USER_ALLOWED_CARRIER_INTENT_ACTION:Ljava/lang/String; = "com.android.server.wifi.action.CarrierNetwork.USER_ALLOWED_CARRIER"

.field public static final NOTIFICATION_USER_CLICKED_INTENT_ACTION:Ljava/lang/String; = "com.android.server.wifi.action.CarrierNetwork.USER_CLICKED"

.field public static final NOTIFICATION_USER_DISALLOWED_CARRIER_INTENT_ACTION:Ljava/lang/String; = "com.android.server.wifi.action.CarrierNetwork.USER_DISALLOWED_CARRIER"

.field public static final NOTIFICATION_USER_DISMISSED_INTENT_ACTION:Ljava/lang/String; = "com.android.server.wifi.action.CarrierNetwork.USER_DISMISSED"


# instance fields
.field private mActiveSubInfos:Ljava/util/List;

.field private volatile mAutoJoinFlippedOnOobPseudonymEnabled:Z

.field private final mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private final mCachedCarrierConfigPerSubId:Landroid/util/SparseArray;

.field private mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

.field private final mCarrierNetworkOffloadMapLock:Ljava/lang/Object;

.field private mCarrierPrivilegeCallbacks:Ljava/util/List;

.field private final mCarrierPrivilegedPackagesBySimSlot:Landroid/util/SparseArray;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mHandler:Landroid/os/Handler;

.field private mHasNewSharedDataToSerialize:Z

.field private mHasNewUserDataToSerialize:Z

.field private mImsManager:Landroid/telephony/ims/ImsManager;

.field private mImsMmTelManagerMap:Ljava/util/Map;

.field private mImsiEncryptionInfoAvailable:Landroid/util/SparseBooleanArray;

.field private final mImsiPrivacyProtectionExemptionMap:Ljava/util/Map;

.field private final mIntentFilter:Landroid/content/IntentFilter;

.field private mIsLastUserApprovalUiDialog:Z

.field private mMergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

.field private final mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

.field private mNotificationUpdateTime:J

.field private final mOnCarrierOffloadDisabledListeners:Ljava/util/List;

.field private final mOnImsiProtectedOrUserApprovedListeners:Ljava/util/List;

.field private final mSubIdToSimInfoSparseArray:Landroid/util/SparseArray;

.field private final mSubscriptionGroupMap:Ljava/util/Map;

.field private final mSubscriptionManager:Landroid/telephony/SubscriptionManager;

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private mUnmergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

.field private final mUserDataEnabled:Landroid/util/SparseBooleanArray;

.field private final mUserDataEnabledListenerList:Ljava/util/List;

.field private mUserDataLoaded:Z

.field private mVerboseLogEnabled:Z

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;


# direct methods
.method public static synthetic $r8$lambda$J-qMNSZKKRXsuVGQDyaMq8jDg08(Lcom/android/server/wifi/WifiCarrierInfoManager;ZIZ)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->lambda$setCarrierNetworkOffloadEnabled$2(ZIZ)V

    return-void
.end method

.method public static synthetic $r8$lambda$QhDhabR9cJkC9O-VgitUx3dAeBY(Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/net/wifi/WifiContext;Ljava/lang/Boolean;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->lambda$new$0(Landroid/net/wifi/WifiContext;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gdX-cMD8PbFgy4ZK2eu21gOLYVo(ILandroid/telephony/SubscriptionInfo;)Z
    .registers 2

    .line 1011
    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result p1

    if-ne p1, p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmActiveSubInfos(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAutoJoinFlippedOnOobPseudonymEnabled(Lcom/android/server/wifi/WifiCarrierInfoManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mAutoJoinFlippedOnOobPseudonymEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCarrierNetworkOffloadMapLock(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierNetworkOffloadMapLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCarrierPrivilegeCallbacks(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierPrivilegeCallbacks:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCarrierPrivilegedPackagesBySimSlot(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierPrivilegedPackagesBySimSlot:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiContext;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiCarrierInfoManager;)Lcom/android/server/wifi/DeviceConfigFacade;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHasNewSharedDataToSerialize(Lcom/android/server/wifi/WifiCarrierInfoManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mHasNewSharedDataToSerialize:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmHasNewUserDataToSerialize(Lcom/android/server/wifi/WifiCarrierInfoManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mHasNewUserDataToSerialize:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmImsMmTelManagerMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsMmTelManagerMap:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmImsiPrivacyProtectionExemptionMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsiPrivacyProtectionExemptionMap:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMergedCarrierNetworkOffloadMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/util/SparseBooleanArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mMergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNotificationManager(Lcom/android/server/wifi/WifiCarrierInfoManager;)Lcom/android/server/wifi/WifiNotificationManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnCarrierOffloadDisabledListeners(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mOnCarrierOffloadDisabledListeners:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubIdToSimInfoSparseArray(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mSubIdToSimInfoSparseArray:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubscriptionGroupMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mSubscriptionGroupMap:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubscriptionManager(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/telephony/SubscriptionManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTelephonyManager(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/telephony/TelephonyManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUnmergedCarrierNetworkOffloadMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/util/SparseBooleanArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUnmergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserDataEnabled(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/util/SparseBooleanArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUserDataEnabled:Landroid/util/SparseBooleanArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLogEnabled(Lcom/android/server/wifi/WifiCarrierInfoManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mVerboseLogEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiPseudonymManager(Lcom/android/server/wifi/WifiCarrierInfoManager;)Lcom/android/server/wifi/WifiPseudonymManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmActiveSubInfos(Lcom/android/server/wifi/WifiCarrierInfoManager;Ljava/util/List;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmAutoJoinFlippedOnOobPseudonymEnabled(Lcom/android/server/wifi/WifiCarrierInfoManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mAutoJoinFlippedOnOobPseudonymEnabled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmHasNewSharedDataToSerialize(Lcom/android/server/wifi/WifiCarrierInfoManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mHasNewSharedDataToSerialize:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmHasNewUserDataToSerialize(Lcom/android/server/wifi/WifiCarrierInfoManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mHasNewUserDataToSerialize:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmMergedCarrierNetworkOffloadMap(Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/util/SparseBooleanArray;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mMergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmUnmergedCarrierNetworkOffloadMap(Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/util/SparseBooleanArray;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUnmergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmUserDataLoaded(Lcom/android/server/wifi/WifiCarrierInfoManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUserDataLoaded:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUserAllowCarrierExemptionAction(Lcom/android/server/wifi/WifiCarrierInfoManager;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->handleUserAllowCarrierExemptionAction(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUserDisallowCarrierExemptionAction(Lcom/android/server/wifi/WifiCarrierInfoManager;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->handleUserDisallowCarrierExemptionAction(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUserDismissAction(Lcom/android/server/wifi/WifiCarrierInfoManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->handleUserDismissAction()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monCarrierConfigChanged(Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/content/Context;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->onCarrierConfigChanged(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mresetCarrierPrivilegedApps(Lcom/android/server/wifi/WifiCarrierInfoManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->resetCarrierPrivilegedApps()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendImsiPrivacyConfirmationDialog(Lcom/android/server/wifi/WifiCarrierInfoManager;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->sendImsiPrivacyConfirmationDialog(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtryResetAutoJoinOnOobPseudonymFlagChanged(Lcom/android/server/wifi/WifiCarrierInfoManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->tryResetAutoJoinOnOobPseudonymFlagChanged(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateSubIdsInNetworkFactoryFilters(Lcom/android/server/wifi/WifiCarrierInfoManager;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->updateSubIdsInNetworkFactoryFilters(Ljava/util/List;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 150
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/wifi/WifiCarrierInfoManager;->EAP_METHOD_PREFIX:Ljava/util/HashMap;

    const/4 v1, 0x5

    .line 152
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "0"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x4

    .line 153
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x6

    .line 154
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "6"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    const-string v0, "content://carrier_information/carrier"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiCarrierInfoManager;->CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Landroid/telephony/TelephonyManager;Landroid/telephony/SubscriptionManager;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/FrameworkFacade;Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiConfigStore;Landroid/os/Handler;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiPseudonymManager;)V
    .registers 15

    .line 601
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 200
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsMmTelManagerMap:Ljava/util/Map;

    .line 206
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCachedCarrierConfigPerSubId:Landroid/util/SparseArray;

    const/4 v0, 0x0

    .line 214
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mVerboseLogEnabled:Z

    .line 215
    new-instance v1, Landroid/util/SparseBooleanArray;

    invoke-direct {v1}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsiEncryptionInfoAvailable:Landroid/util/SparseBooleanArray;

    .line 216
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsiPrivacyProtectionExemptionMap:Ljava/util/Map;

    .line 217
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierNetworkOffloadMapLock:Ljava/lang/Object;

    .line 218
    new-instance v1, Landroid/util/SparseBooleanArray;

    invoke-direct {v1}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mMergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

    .line 220
    new-instance v1, Landroid/util/SparseBooleanArray;

    invoke-direct {v1}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUnmergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

    .line 222
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mOnImsiProtectedOrUserApprovedListeners:Ljava/util/List;

    .line 224
    new-instance v1, Landroid/util/SparseBooleanArray;

    invoke-direct {v1}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUserDataEnabled:Landroid/util/SparseBooleanArray;

    .line 225
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUserDataEnabledListenerList:Ljava/util/List;

    .line 227
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mOnCarrierOffloadDisabledListeners:Ljava/util/List;

    .line 229
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mSubIdToSimInfoSparseArray:Landroid/util/SparseArray;

    .line 230
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mSubscriptionGroupMap:Ljava/util/Map;

    .line 232
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierPrivilegedPackagesBySimSlot:Landroid/util/SparseArray;

    const/4 v1, 0x0

    .line 235
    iput-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    .line 237
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mHasNewUserDataToSerialize:Z

    .line 238
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mHasNewSharedDataToSerialize:Z

    .line 239
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUserDataLoaded:Z

    .line 240
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mIsLastUserApprovalUiDialog:Z

    const-wide/16 v2, 0x0

    .line 247
    iput-wide v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mNotificationUpdateTime:J

    .line 252
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mAutoJoinFlippedOnOobPseudonymEnabled:Z

    .line 445
    new-instance v2, Lcom/android/server/wifi/WifiCarrierInfoManager$1;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiCarrierInfoManager$1;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager;)V

    iput-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 602
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 603
    iput-object p5, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 604
    iput-object p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 605
    iput-object p7, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mHandler:Landroid/os/Handler;

    .line 606
    iput-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 607
    iput-object p4, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 608
    iput-object p8, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 609
    invoke-virtual {p3}, Lcom/android/server/wifi/WifiInjector;->getWifiNotificationManager()Lcom/android/server/wifi/WifiNotificationManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    .line 610
    invoke-virtual {p3}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 611
    iput-object p9, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 612
    iput-object p10, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    .line 614
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mIntentFilter:Landroid/content/IntentFilter;

    .line 615
    const-string p8, "com.android.server.wifi.action.CarrierNetwork.USER_DISMISSED"

    invoke-virtual {p1, p8}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 616
    const-string p8, "com.android.server.wifi.action.CarrierNetwork.USER_ALLOWED_CARRIER"

    invoke-virtual {p1, p8}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 617
    const-string p8, "com.android.server.wifi.action.CarrierNetwork.USER_DISALLOWED_CARRIER"

    invoke-virtual {p1, p8}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 618
    const-string p8, "com.android.server.wifi.action.CarrierNetwork.USER_CLICKED"

    invoke-virtual {p1, p8}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 623
    const-string p8, "android.permission.NETWORK_SETTINGS"

    invoke-virtual {p5, v2, p1, p8, p7}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 626
    new-instance p1, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;

    invoke-direct {p1, p0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiCarrierInfoManager-IA;)V

    invoke-virtual {p3, p1}, Lcom/android/server/wifi/WifiInjector;->makeWifiCarrierInfoStoreManagerData(Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;)Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;

    move-result-object p1

    invoke-virtual {p6, p1}, Lcom/android/server/wifi/WifiConfigStore;->registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z

    .line 628
    new-instance p1, Lcom/android/server/wifi/WifiCarrierInfoManager$ImsiProtectionExemptionDataSource;

    invoke-direct {p1, p0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager$ImsiProtectionExemptionDataSource;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiCarrierInfoManager-IA;)V

    invoke-virtual {p3, p1}, Lcom/android/server/wifi/WifiInjector;->makeImsiPrivacyProtectionExemptionStoreData(Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;)Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData;

    move-result-object p1

    invoke-virtual {p6, p1}, Lcom/android/server/wifi/WifiConfigStore;->registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z

    .line 631
    new-instance p1, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    invoke-direct {p1, p7}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    new-instance p3, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;

    invoke-direct {p3, p0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiCarrierInfoManager-IA;)V

    invoke-virtual {p2, p1, p3}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Ljava/util/concurrent/Executor;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 633
    invoke-direct {p0, p5}, Lcom/android/server/wifi/WifiCarrierInfoManager;->onCarrierConfigChanged(Landroid/content/Context;)V

    .line 636
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    .line 637
    const-string p2, "android.telephony.action.CARRIER_CONFIG_CHANGED"

    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 638
    const-string p2, "android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED"

    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 639
    new-instance p2, Lcom/android/server/wifi/WifiCarrierInfoManager$2;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/WifiCarrierInfoManager$2;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager;)V

    .line 679
    invoke-virtual {p5, p2, p1}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 683
    sget-object p1, Lcom/android/server/wifi/WifiCarrierInfoManager;->CONTENT_URI:Landroid/net/Uri;

    new-instance p2, Lcom/android/server/wifi/WifiCarrierInfoManager$3;

    invoke-direct {p2, p0, p7, p5}, Lcom/android/server/wifi/WifiCarrierInfoManager$3;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/os/Handler;Landroid/net/wifi/WifiContext;)V

    invoke-virtual {p4, p5, p1, v0, p2}, Lcom/android/server/wifi/FrameworkFacade;->registerContentObserver(Landroid/content/Context;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 695
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p1

    if-eqz p1, :cond_114

    .line 696
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierPrivilegeCallbacks:Ljava/util/List;

    .line 700
    :cond_114
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    new-instance p2, Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p5}, Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/net/wifi/WifiContext;)V

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/DeviceConfigFacade;->setOobPseudonymFeatureFlagChangedListener(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private static buildEncryptedIdentity(Ljava/lang/String;Landroid/telephony/ImsiEncryptionInfo;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    .line 1149
    const-string v1, "WifiCarrierInfoManager"

    if-nez p1, :cond_b

    .line 1150
    const-string p0, "imsiEncryptionInfo is not valid"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_b
    if-nez p0, :cond_13

    .line 1154
    const-string p0, "identity is not valid"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1160
    :cond_13
    invoke-virtual {p1}, Landroid/telephony/ImsiEncryptionInfo;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    const/4 v3, 0x2

    .line 1159
    invoke-static {v2, p0, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->encryptDataUsingPublicKey(Ljava/security/PublicKey;[BI)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_28

    .line 1162
    const-string p0, "Failed to encrypt IMSI"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1165
    :cond_28
    const-string v0, "\u0000"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1166
    invoke-virtual {p1}, Landroid/telephony/ImsiEncryptionInfo;->getKeyIdentifier()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4c

    .line 1168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ","

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/telephony/ImsiEncryptionInfo;->getKeyIdentifier()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_4c
    return-object p0
.end method

.method private buildIdentity(ILjava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    if-eqz p2, :cond_48

    .line 1204
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_48

    :cond_a
    if-eqz p4, :cond_f

    .line 1209
    const-string p1, "\u0000"

    goto :goto_1b

    :cond_f
    sget-object p4, Lcom/android/server/wifi/WifiCarrierInfoManager;->EAP_METHOD_PREFIX:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :goto_1b
    if-nez p1, :cond_1e

    return-object v0

    .line 1214
    :cond_1e
    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->extractMccMnc(Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    .line 1216
    iget-object p3, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    iget-object p0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    filled-new-array {p3, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p3, "wlan.mnc%s.mcc%s.3gppnetwork.org"

    invoke-static {p3, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 1218
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "@"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1205
    :cond_48
    :goto_48
    const-string p0, "WifiCarrierInfoManager"

    const-string p1, "No IMSI or IMSI is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private static concatHex([B[B)[B
    .registers 8

    .line 1325
    array-length v0, p0

    array-length v1, p1

    add-int/2addr v0, v1

    .line 1327
    new-array v0, v0, [B

    .line 1330
    array-length v1, p0

    const/4 v2, 0x0

    if-eqz v1, :cond_17

    .line 1331
    array-length v1, p0

    move v3, v2

    move v4, v3

    :goto_c
    if-ge v3, v1, :cond_18

    aget-byte v5, p0, v3

    .line 1332
    aput-byte v5, v0, v4

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_17
    move v4, v2

    .line 1337
    :cond_18
    array-length p0, p1

    if-eqz p0, :cond_27

    .line 1338
    array-length p0, p1

    :goto_1c
    if-ge v2, p0, :cond_27

    aget-byte v1, p1, v2

    .line 1339
    aput-byte v1, v0, v4

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    :cond_27
    return-object v0
.end method

.method private disableFlipOnAutoJoinForOobPseudonym()V
    .registers 2

    const/4 v0, 0x1

    .line 2462
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mAutoJoinFlippedOnOobPseudonymEnabled:Z

    .line 2463
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->saveToStore()V

    return-void
.end method

.method private enableFlipOnAutoJoinForOobPseudonym()V
    .registers 2

    const/4 v0, 0x0

    .line 2467
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mAutoJoinFlippedOnOobPseudonymEnabled:Z

    .line 2468
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->saveToStore()V

    return-void
.end method

.method public static encryptDataUsingPublicKey(Ljava/security/PublicKey;[BI)Ljava/lang/String;
    .registers 5

    .line 1122
    :try_start_0
    const-string v0, "RSA/ECB/OAEPwithSHA-256andMGF1Padding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    const/4 v1, 0x1

    .line 1123
    invoke-virtual {v0, v1, p0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 1124
    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    .line 1126
    array-length p1, p0

    const/4 v0, 0x0

    invoke-static {p0, v0, p1, p2}, Landroid/util/Base64;->encodeToString([BIII)Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_14} :catch_15
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_0 .. :try_end_14} :catch_15
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_14} :catch_15
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_14} :catch_15
    .catch Ljavax/crypto/BadPaddingException; {:try_start_0 .. :try_end_14} :catch_15

    return-object p0

    :catch_15
    move-exception p0

    .line 1129
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Encryption failed: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/security/GeneralSecurityException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiCarrierInfoManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private extractMccMnc(Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x3

    if-eqz p2, :cond_27

    .line 2320
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_27

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x5

    if-lt v2, v3, :cond_27

    .line 2321
    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 2322
    invoke-virtual {p2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 2323
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x2

    if-ne p2, v0, :cond_58

    .line 2324
    const-string p2, "0"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_58

    :cond_27
    if-eqz p1, :cond_5d

    .line 2326
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_5d

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v2, 0x6

    if-lt p2, v2, :cond_5d

    .line 2328
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 2329
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 2330
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Guessing from IMSI, MCC="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "; MNC="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    move-object p0, p2

    .line 2334
    :cond_58
    :goto_58
    invoke-static {p0, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :cond_5d
    const/4 p0, 0x0

    return-object p0
.end method

.method private getBestMatchSubscriptionIdForEnterprise(Landroid/net/wifi/WifiConfiguration;)I
    .registers 4

    .line 976
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_a

    .line 977
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getMatchingSubId(I)I

    move-result p0

    return p0

    .line 980
    :cond_a
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz p1, :cond_2b

    .line 981
    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result p1

    if-nez p1, :cond_15

    goto :goto_2b

    .line 985
    :cond_15
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result p1

    .line 986
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isSimReady(I)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 987
    const-string v0, "carrierId is not assigned, using the default data sub."

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    return p1

    .line 990
    :cond_25
    const-string p1, "data sim is not present."

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    return v1

    .line 982
    :cond_2b
    :goto_2b
    const-string p0, "WifiCarrierInfoManager"

    const-string p1, "The legacy config is not using EAP-SIM."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;
    .registers 5

    .line 735
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCachedCarrierConfigPerSubId:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 736
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCachedCarrierConfigPerSubId:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PersistableBundle;

    return-object p0

    .line 738
    :cond_11
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 739
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimApplicationState()I

    move-result v0

    const/16 v1, 0xa

    const/4 v2, 0x0

    if-eq v0, v1, :cond_21

    return-object v2

    .line 742
    :cond_21
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    if-nez v0, :cond_31

    .line 743
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    const-class v1, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    iput-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 745
    :cond_31
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    if-nez v0, :cond_36

    return-object v2

    .line 748
    :cond_36
    invoke-virtual {v0, p1}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 749
    invoke-static {v0}, Landroid/telephony/CarrierConfigManager;->isConfigForIdentifiedCarrier(Landroid/os/PersistableBundle;)Z

    move-result v1

    if-nez v1, :cond_41

    return-object v2

    .line 752
    :cond_41
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCachedCarrierConfigPerSubId:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-object v0
.end method

.method private getGsmAuthResponseWithLength([Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;I)Ljava/lang/String;
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 1384
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I

    move-result v2

    .line 1385
    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_12

    return-object v4

    .line 1389
    :cond_12
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1390
    array-length v5, v1

    const/4 v6, 0x0

    move v7, v6

    :goto_1a
    if-ge v7, v5, :cond_117

    aget-object v8, v1, v7

    if-eqz v8, :cond_26

    .line 1391
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_2c

    :cond_26
    move/from16 v12, p3

    move-object/from16 p2, v4

    goto/16 :goto_110

    .line 1394
    :cond_2c
    const-string v9, "RAND = "

    invoke-virtual {v9, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "WifiCarrierInfoManager"

    invoke-static {v10, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1398
    :try_start_37
    invoke-static {v8}, Lcom/android/server/wifi/WifiCarrierInfoManager;->parseHex(Ljava/lang/String;)[B

    move-result-object v8
    :try_end_3b
    .catch Ljava/lang/NumberFormatException; {:try_start_37 .. :try_end_3b} :catch_107

    const/4 v9, 0x2

    .line 1404
    invoke-static {v8, v9}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v8

    .line 1405
    iget-object v9, v0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v9, v2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v9

    const/16 v11, 0x80

    move/from16 v12, p3

    .line 1406
    invoke-virtual {v9, v12, v11, v8}, Landroid/telephony/TelephonyManager;->getIccAuthentication(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1408
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "Raw Response - "

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v10, v9}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v8, :cond_68

    .line 1410
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v11, 0x4

    if-gt v9, v11, :cond_6c

    :cond_68
    move-object/from16 p2, v4

    goto/16 :goto_f5

    .line 1415
    :cond_6c
    invoke-static {v8, v6}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v9

    .line 1416
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "Hex Response -"

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v9}, Lcom/android/server/wifi/WifiCarrierInfoManager;->makeHex([B)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1417
    aget-byte v11, v9, v6

    .line 1418
    const-string v13, "malformed response - "

    if-ltz v11, :cond_8e

    array-length v14, v9

    if-lt v11, v14, :cond_91

    :cond_8e
    move-object/from16 p2, v4

    goto :goto_ed

    :cond_91
    const/4 v14, 0x1

    .line 1422
    invoke-static {v9, v14, v11}, Lcom/android/server/wifi/WifiCarrierInfoManager;->makeHex([BII)Ljava/lang/String;

    move-result-object v14

    add-int/lit8 v15, v11, 0x1

    move-object/from16 p2, v4

    .line 1424
    array-length v4, v9

    if-lt v15, v4, :cond_a5

    .line 1425
    invoke-virtual {v13, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 1428
    :cond_a5
    aget-byte v4, v9, v15

    if-ltz v4, :cond_e5

    add-int/2addr v15, v4

    .line 1429
    array-length v6, v9

    if-le v15, v6, :cond_ae

    goto :goto_e5

    :cond_ae
    add-int/lit8 v11, v11, 0x2

    .line 1433
    invoke-static {v9, v11, v4}, Lcom/android/server/wifi/WifiCarrierInfoManager;->makeHex([BII)Ljava/lang/String;

    move-result-object v4

    .line 1434
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, ":"

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1435
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "kc:"

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " sres:"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v10, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_110

    .line 1430
    :cond_e5
    :goto_e5
    invoke-virtual {v13, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 1419
    :goto_ed
    invoke-virtual {v13, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 1411
    :goto_f5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bad response - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    :catch_107
    move/from16 v12, p3

    move-object/from16 p2, v4

    .line 1400
    const-string v4, "malformed challenge"

    invoke-static {v10, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_110
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v4, p2

    const/4 v6, 0x0

    goto/16 :goto_1a

    .line 1438
    :cond_117
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getPrivateBroadcast(Ljava/lang/String;Landroid/util/Pair;Landroid/util/Pair;)Landroid/app/PendingIntent;
    .registers 5

    .line 2138
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2139
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getServiceWifiPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object v0, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    .line 2140
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object p2, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    iget-object p3, p3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p3, Ljava/io/Serializable;

    .line 2141
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    move-result-object p1

    .line 2142
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    const/4 p3, 0x0

    const/high16 v0, 0xc000000

    invoke-virtual {p2, p0, p3, p1, v0}, Lcom/android/server/wifi/FrameworkFacade;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private static getSimMethodForConfig(Landroid/net/wifi/WifiConfiguration;)I
    .registers 4

    if-eqz p0, :cond_2a

    .line 1228
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v0, :cond_2a

    .line 1229
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_2a

    .line 1232
    :cond_d
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v0

    if-nez v0, :cond_29

    .line 1235
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getPhase2Method()I

    move-result p0

    const/4 v1, 0x5

    if-eq p0, v1, :cond_27

    const/4 v2, 0x6

    if-eq p0, v2, :cond_26

    const/4 v1, 0x7

    if-eq p0, v1, :cond_25

    goto :goto_29

    :cond_25
    return v2

    :cond_26
    return v1

    :cond_27
    const/4 p0, 0x4

    return p0

    :cond_29
    :goto_29
    return v0

    :cond_2a
    :goto_2a
    const/4 p0, -0x1

    return p0
.end method

.method private getSubscriptionsInGroup(Landroid/os/ParcelUuid;)Ljava/util/List;
    .registers 4

    if-nez p1, :cond_5

    .line 2347
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 2349
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mSubscriptionGroupMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 2350
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mSubscriptionGroupMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0

    .line 2352
    :cond_16
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0, p1}, Landroid/telephony/SubscriptionManager;->getSubscriptionsInGroup(Landroid/os/ParcelUuid;)Ljava/util/List;

    move-result-object v0

    .line 2353
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda3;-><init>()V

    .line 2354
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 2355
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 2356
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mSubscriptionGroupMap:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private handleUserAllowCarrierExemptionAction(Ljava/lang/String;I)V
    .registers 5

    .line 497
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "User clicked to allow carrier:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiCarrierInfoManager"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 498
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->setHasUserApprovedImsiPrivacyExemptionForCarrier(ZI)V

    const-wide/16 v0, 0x0

    .line 499
    iput-wide v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mNotificationUpdateTime:J

    .line 500
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mIsLastUserApprovalUiDialog:Z

    invoke-virtual {p2, p1, p0}, Lcom/android/server/wifi/WifiMetrics;->addUserApprovalCarrierUiReaction(IZ)V

    return-void
.end method

.method private handleUserDisallowCarrierExemptionAction(Ljava/lang/String;I)V
    .registers 5

    .line 506
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "User clicked to disallow carrier:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiCarrierInfoManager"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 507
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->setHasUserApprovedImsiPrivacyExemptionForCarrier(ZI)V

    const-wide/16 p1, 0x0

    .line 508
    iput-wide p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mNotificationUpdateTime:J

    .line 509
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 p2, 0x2

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mIsLastUserApprovalUiDialog:Z

    invoke-virtual {p1, p2, p0}, Lcom/android/server/wifi/WifiMetrics;->addUserApprovalCarrierUiReaction(IZ)V

    return-void
.end method

.method private handleUserDismissAction()V
    .registers 7

    .line 489
    const-string v0, "WifiCarrierInfoManager"

    const-string v1, "User dismissed the notification"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050060

    .line 491
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mNotificationUpdateTime:J

    .line 492
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 v1, 0x3

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mIsLastUserApprovalUiDialog:Z

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiMetrics;->addUserApprovalCarrierUiReaction(IZ)V

    return-void
.end method

.method public static isAnonymousAtRealmIdentity(Ljava/lang/String;)Z
    .registers 5

    .line 1255
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 1257
    :cond_8
    const-string v0, "anonymous@"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_1d

    .line 1258
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1c

    goto :goto_1d

    :cond_1c
    return v1

    :cond_1d
    :goto_1d
    return v3
.end method

.method private isEapMethodPrefixEnabled(I)Z
    .registers 2

    .line 2338
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 2342
    :cond_8
    const-string p1, "enable_eap_method_prefix_bool"

    invoke-virtual {p0, p1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private isMobileDataEnabled(I)Z
    .registers 6

    .line 2190
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 2196
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUserDataEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_17

    .line 2197
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUserDataEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result p0

    return p0

    .line 2199
    :cond_17
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 2202
    :try_start_1d
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->isDataEnabled()Z

    move-result v1
    :try_end_21
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_21} :catch_22

    goto :goto_33

    :catch_22
    move-exception v1

    .line 2204
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    instance-of v2, v2, Landroid/os/DeadObjectException;

    if-eqz v2, :cond_4d

    .line 2205
    const-string v1, "WifiCarrierInfoManager"

    const-string v2, "Telephony service died, skipping data enabled check"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 2210
    :goto_33
    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUserDataEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 2211
    new-instance v2, Lcom/android/server/wifi/WifiCarrierInfoManager$UserDataEnabledChangedListener;

    invoke-direct {v2, p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager$UserDataEnabledChangedListener;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager;I)V

    .line 2212
    new-instance p1, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    iget-object v3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mHandler:Landroid/os/Handler;

    invoke-direct {p1, v3}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    invoke-virtual {v0, p1, v2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 2213
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUserDataEnabledListenerList:Ljava/util/List;

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return v1

    .line 2207
    :cond_4d
    throw v1
.end method

.method private isOobPseudonymFeatureEnabledInResource(I)Z
    .registers 3

    .line 2441
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2442
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getMatchingSubId(I)I

    move-result p0

    invoke-virtual {v0, p0, p1}, Landroid/net/wifi/WifiContext;->getStringResourceWrapper(II)Landroid/net/wifi/WifiStringResourceWrapper;

    move-result-object p0

    .line 2443
    const-string p1, "config_wifiOobPseudonymEnabled"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/wifi/WifiStringResourceWrapper;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$new$0(Landroid/net/wifi/WifiContext;Ljava/lang/Boolean;)V
    .registers 3

    .line 703
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->tryResetAutoJoinOnOobPseudonymFlagChanged(Z)V

    .line 704
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->onCarrierConfigChanged(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic lambda$setCarrierNetworkOffloadEnabled$2(ZIZ)V
    .registers 5

    if-nez p1, :cond_18

    .line 2164
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mOnCarrierOffloadDisabledListeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiCarrierInfoManager$OnCarrierOffloadDisabledListener;

    .line 2165
    invoke-interface {v0, p2, p3}, Lcom/android/server/wifi/WifiCarrierInfoManager$OnCarrierOffloadDisabledListener;->onCarrierOffloadDisabled(IZ)V

    goto :goto_8

    .line 2168
    :cond_18
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->saveToStore()V

    return-void
.end method

.method private static makeHex([B)Ljava/lang/String;
    .registers 6

    .line 1308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1309
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_1f

    aget-byte v3, p0, v2

    .line 1310
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 1312
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static makeHex([BII)Ljava/lang/String;
    .registers 7

    .line 1316
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_6
    if-ge v1, p2, :cond_20

    add-int v2, p1, v1

    .line 1318
    aget-byte v2, p0, v2

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%02x"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 1320
    :cond_20
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private onCarrierConfigChanged(Landroid/content/Context;)V
    .registers 8

    .line 851
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCachedCarrierConfigPerSubId:Landroid/util/SparseArray;

    .line 852
    invoke-virtual {p1}, Landroid/util/SparseArray;->clone()Landroid/util/SparseArray;

    move-result-object p1

    .line 853
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCachedCarrierConfigPerSubId:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 854
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsiEncryptionInfoAvailable:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0}, Landroid/util/SparseBooleanArray;->clear()V

    .line 855
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    if-eqz v0, :cond_c9

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1c

    goto/16 :goto_c9

    .line 858
    :cond_1c
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionInfo;

    .line 859
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    .line 860
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v3

    const/4 v4, 0x1

    if-nez v3, :cond_4d

    .line 862
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Carrier config is missing for: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "WifiCarrierInfoManager"

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_98

    .line 865
    :cond_4d
    :try_start_4d
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->requiresImsiEncryption(I)Z

    move-result v3

    if-eqz v3, :cond_7f

    iget-object v3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 866
    invoke-virtual {v3, v2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v3

    const/4 v5, 0x2

    .line 867
    invoke-virtual {v3, v5}, Landroid/telephony/TelephonyManager;->getCarrierInfoForImsiEncryption(I)Landroid/telephony/ImsiEncryptionInfo;

    move-result-object v3

    if-eqz v3, :cond_7f

    .line 869
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "IMSI encryption info is available for "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    .line 870
    iget-object v3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsiEncryptionInfoAvailable:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3, v2, v4}, Landroid/util/SparseBooleanArray;->put(IZ)V
    :try_end_79
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4d .. :try_end_79} :catch_7a

    goto :goto_7f

    .line 873
    :catch_7a
    const-string v3, "IMSI encryption info is not available."

    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    .line 875
    :cond_7f
    :goto_7f
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v3

    if-eqz v3, :cond_98

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isSimReady(I)Z

    move-result v3

    if-eqz v3, :cond_98

    .line 876
    iget-object v3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result v1

    invoke-virtual {v3, v1}, Lcom/android/server/wifi/WifiPseudonymManager;->retrieveOobPseudonymIfNeeded(I)V

    .line 879
    :cond_98
    :goto_98
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PersistableBundle;

    if-eqz v1, :cond_22

    .line 880
    const-string v3, "carrier_provisions_wifi_merged_networks_bool"

    invoke-virtual {v1, v3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 882
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->areMergedCarrierWifiNetworksAllowed(I)Z

    move-result v1

    if-nez v1, :cond_22

    .line 883
    const-string v1, "Allow carrier merged change from true to false"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    .line 885
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mOnCarrierOffloadDisabledListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_22

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiCarrierInfoManager$OnCarrierOffloadDisabledListener;

    .line 886
    invoke-interface {v3, v2, v4}, Lcom/android/server/wifi/WifiCarrierInfoManager$OnCarrierOffloadDisabledListener;->onCarrierOffloadDisabled(IZ)V

    goto :goto_b9

    :cond_c9
    :goto_c9
    return-void
.end method

.method private static parseHex(C)I
    .registers 4

    const/16 v0, 0x30

    if-gt v0, p0, :cond_a

    const/16 v1, 0x39

    if-gt p0, v1, :cond_a

    sub-int/2addr p0, v0

    return p0

    :cond_a
    const/16 v0, 0x61

    if-gt v0, p0, :cond_15

    const/16 v0, 0x66

    if-gt p0, v0, :cond_15

    add-int/lit8 p0, p0, -0x57

    return p0

    :cond_15
    const/16 v0, 0x41

    if-gt v0, p0, :cond_20

    const/16 v0, 0x46

    if-gt p0, v0, :cond_20

    add-int/lit8 p0, p0, -0x37

    return p0

    .line 1270
    :cond_20
    new-instance v0, Ljava/lang/NumberFormatException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p0, " is not a valid hex digit"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static parseHex(Ljava/lang/String;)[B
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_6

    .line 1277
    new-array p0, v0, [B

    return-object p0

    .line 1280
    :cond_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    rem-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_47

    .line 1284
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    const/4 v2, 0x1

    add-int/2addr v1, v2

    new-array v1, v1, [B

    .line 1285
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-byte v3, v3

    aput-byte v3, v1, v0

    move v3, v2

    .line 1286
    :goto_22
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v0, v4, :cond_46

    .line 1287
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/android/server/wifi/WifiCarrierInfoManager;->parseHex(C)I

    move-result v4

    mul-int/lit8 v4, v4, 0x10

    add-int/lit8 v5, v0, 0x1

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lcom/android/server/wifi/WifiCarrierInfoManager;->parseHex(C)I

    move-result v5

    add-int/2addr v4, v5

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    .line 1289
    aput-byte v4, v1, v3

    add-int/lit8 v0, v0, 0x2

    add-int/2addr v3, v2

    goto :goto_22

    :cond_46
    return-object v1

    .line 1281
    :cond_47
    new-instance v0, Ljava/lang/NumberFormatException;

    const-string v1, " is not a valid hex string"

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static parseHexWithoutLength(Ljava/lang/String;)[B
    .registers 5

    .line 1296
    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->parseHex(Ljava/lang/String;)[B

    move-result-object p0

    .line 1297
    array-length v0, p0

    if-nez v0, :cond_8

    return-object p0

    .line 1301
    :cond_8
    array-length v0, p0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    new-array v0, v0, [B

    .line 1302
    array-length v2, p0

    sub-int/2addr v2, v1

    const/4 v3, 0x0

    invoke-static {p0, v1, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private resetCarrierPrivilegedApps()V
    .registers 4

    .line 1854
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    .line 1855
    :goto_6
    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierPrivilegedPackagesBySimSlot:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 1856
    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierPrivilegedPackagesBySimSlot:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v0, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 1858
    :cond_1c
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiNetworkSuggestionsManager()Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->updateCarrierPrivilegedApps(Ljava/util/Set;)V

    return-void
.end method

.method private saveToStore()V
    .registers 2

    const/4 v0, 0x1

    .line 2245
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mHasNewUserDataToSerialize:Z

    .line 2246
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mHasNewSharedDataToSerialize:Z

    .line 2247
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiConfigManager()Lcom/android/server/wifi/WifiConfigManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    move-result p0

    if-nez p0, :cond_18

    .line 2248
    const-string p0, "WifiCarrierInfoManager"

    const-string v0, "Failed to save to store"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_18
    return-void
.end method

.method private sendImsiPrivacyConfirmationDialog(Ljava/lang/String;I)V
    .registers 7

    .line 2043
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mIsLastUserApprovalUiDialog:Z

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiMetrics;->addUserApprovalCarrierUiReaction(IZ)V

    .line 2045
    new-instance v0, Lcom/android/server/wifi/WifiCarrierInfoManager$4;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager$4;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager;Ljava/lang/String;I)V

    .line 2068
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiDialogManager()Lcom/android/server/wifi/WifiDialogManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiDialogManager;->createSimpleDialogBuilder()Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p2

    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2069
    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f0800a1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setTitle(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p2

    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2071
    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f0800a0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v3, p1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setMessage(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2074
    invoke-virtual {p2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f08009a

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setPositiveButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2076
    invoke-virtual {p2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f08009d

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setNegativeButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/WifiThreadRunner;

    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mHandler:Landroid/os/Handler;

    invoke-direct {p2, v1}, Lcom/android/server/wifi/WifiThreadRunner;-><init>(Landroid/os/Handler;)V

    .line 2078
    invoke-virtual {p1, v0, p2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setCallback(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    .line 2079
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->build()Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object p1

    .line 2080
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    .line 2081
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mIsLastUserApprovalUiDialog:Z

    return-void
.end method

.method private sendImsiPrivacyNotification(I)V
    .registers 12

    .line 1986
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getMatchingSubId(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getCarrierNameForSubId(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    return-void

    .line 1991
    :cond_b
    new-instance v1, Landroid/app/Notification$Action$Builder;

    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 1993
    invoke-virtual {v2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f080099

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    .line 1996
    const-string v3, "com.android.server.wifi.extra.CarrierNetwork.CARRIER_NAME"

    invoke-static {v3, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v4

    .line 1997
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "com.android.server.wifi.extra.CarrierNetwork.CARRIER_ID"

    invoke-static {v6, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v5

    .line 1995
    const-string v7, "com.android.server.wifi.action.CarrierNetwork.USER_ALLOWED_CARRIER"

    invoke-direct {p0, v7, v4, v5}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getPrivateBroadcast(Ljava/lang/String;Landroid/util/Pair;Landroid/util/Pair;)Landroid/app/PendingIntent;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v1, v5, v2, v4}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 1998
    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    .line 1999
    new-instance v2, Landroid/app/Notification$Action$Builder;

    iget-object v4, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2001
    invoke-virtual {v4}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v7, 0x7f08009c

    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    .line 2004
    invoke-static {v3, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v7

    .line 2005
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v8

    .line 2003
    const-string v9, "com.android.server.wifi.action.CarrierNetwork.USER_DISALLOWED_CARRIER"

    invoke-direct {p0, v9, v7, v8}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getPrivateBroadcast(Ljava/lang/String;Landroid/util/Pair;Landroid/util/Pair;)Landroid/app/PendingIntent;

    move-result-object v7

    invoke-direct {v2, v5, v4, v7}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 2006
    invoke-virtual {v2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v2

    .line 2008
    iget-object v4, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v5, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    const-string v7, "NETWORK_STATUS"

    invoke-virtual {v4, v5, v7}, Lcom/android/server/wifi/FrameworkFacade;->makeNotificationBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2010
    invoke-virtual {v5}, Landroid/net/wifi/WifiContext;->getWifiOverlayApkPkgName()Ljava/lang/String;

    move-result-object v5

    const v7, 0x7f030001

    invoke-static {v5, v7}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2012
    invoke-virtual {v5}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v7

    const v8, 0x7f0800a2

    invoke-virtual {v5, v8, v7}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2014
    invoke-virtual {v5}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v8, v7}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    new-instance v5, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v5}, Landroid/app/Notification$BigTextStyle;-><init>()V

    iget-object v7, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2017
    invoke-virtual {v7}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f08009f

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v5

    .line 2016
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 2020
    invoke-static {v3, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v5

    .line 2021
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v7

    .line 2019
    const-string v8, "com.android.server.wifi.action.CarrierNetwork.USER_CLICKED"

    invoke-direct {p0, v8, v5, v7}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getPrivateBroadcast(Ljava/lang/String;Landroid/util/Pair;Landroid/util/Pair;)Landroid/app/PendingIntent;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 2023
    invoke-static {v3, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    .line 2024
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v6, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    .line 2022
    const-string v3, "com.android.server.wifi.action.CarrierNetwork.USER_DISMISSED"

    invoke-direct {p0, v3, v0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getPrivateBroadcast(Ljava/lang/String;Landroid/util/Pair;Landroid/util/Pair;)Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 v0, 0x0

    .line 2025
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 v3, 0x1

    .line 2026
    invoke-virtual {p1, v3}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    iget-object v3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2027
    invoke-virtual {v3}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 2029
    invoke-virtual {v4}, Landroid/net/wifi/WifiContext;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v4

    const v5, 0x106001c

    .line 2028
    invoke-virtual {v3, v5, v4}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v3

    .line 2027
    invoke-virtual {p1, v3}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 2030
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 2031
    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p1

    const-wide/32 v1, 0xdbba0

    .line 2032
    invoke-virtual {p1, v1, v2}, Landroid/app/Notification$Builder;->setTimeoutAfter(J)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 2033
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 2036
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v2, 0x3f

    invoke-virtual {v1, v2, p1}, Lcom/android/server/wifi/WifiNotificationManager;->notify(ILandroid/app/Notification;)V

    .line 2037
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    const-wide/32 v3, 0x927c0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mNotificationUpdateTime:J

    .line 2039
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mIsLastUserApprovalUiDialog:Z

    return-void
.end method

.method private tryResetAutoJoinOnOobPseudonymFlagChanged(Z)V
    .registers 7

    .line 813
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUserDataLoaded:Z

    if-nez v0, :cond_6

    goto/16 :goto_78

    .line 817
    :cond_6
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    if-eqz v0, :cond_78

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_78

    :cond_11
    if-eqz p1, :cond_26

    .line 822
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->shouldFlipOnAutoJoinForOobPseudonym()Z

    move-result p1

    if-nez p1, :cond_1a

    goto :goto_78

    .line 826
    :cond_1a
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->disableFlipOnAutoJoinForOobPseudonym()V

    .line 827
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v0, 0x3f

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiNotificationManager;->cancel(I)V

    const/4 p1, 0x1

    goto :goto_2a

    .line 830
    :cond_26
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->enableFlipOnAutoJoinForOobPseudonym()V

    const/4 p1, 0x0

    .line 833
    :goto_2a
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_30
    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_78

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionInfo;

    .line 834
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "may reset auto-join for current SIM: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 835
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 834
    const-string v3, "WifiCarrierInfoManager"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 836
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabledInResource(I)Z

    move-result v2

    if-nez v2, :cond_5e

    goto :goto_30

    .line 840
    :cond_5e
    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mOnImsiProtectedOrUserApprovedListeners:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_64
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_30

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiCarrierInfoManager$OnImsiProtectedOrUserApprovedListener;

    .line 842
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result v4

    .line 841
    invoke-interface {v3, v4, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager$OnImsiProtectedOrUserApprovedListener;->onImsiProtectedOrUserApprovalChanged(IZ)V

    goto :goto_64

    :cond_78
    :goto_78
    return-void
.end method

.method private updateSubIdsInNetworkFactoryFilters(Ljava/util/List;)V
    .registers 6

    if-eqz p1, :cond_64

    .line 514
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_64

    .line 517
    :cond_9
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 518
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_12
    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionInfo;

    .line 519
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_12

    .line 520
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 523
    :cond_31
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiNetworkFactory()Lcom/android/server/wifi/WifiNetworkFactory;

    move-result-object p1

    if-eqz p1, :cond_42

    .line 524
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiNetworkFactory()Lcom/android/server/wifi/WifiNetworkFactory;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->updateSubIdsInCapabilitiesFilter(Ljava/util/Set;)V

    .line 526
    :cond_42
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getUntrustedWifiNetworkFactory()Lcom/android/server/wifi/UntrustedWifiNetworkFactory;

    move-result-object p1

    if-eqz p1, :cond_53

    .line 527
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getUntrustedWifiNetworkFactory()Lcom/android/server/wifi/UntrustedWifiNetworkFactory;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;->updateSubIdsInCapabilitiesFilter(Ljava/util/Set;)V

    .line 529
    :cond_53
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getRestrictedWifiNetworkFactory()Lcom/android/server/wifi/RestrictedWifiNetworkFactory;

    move-result-object p1

    if-eqz p1, :cond_64

    .line 530
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getRestrictedWifiNetworkFactory()Lcom/android/server/wifi/RestrictedWifiNetworkFactory;

    move-result-object p0

    .line 531
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;->updateSubIdsInCapabilitiesFilter(Ljava/util/Set;)V

    :cond_64
    :goto_64
    return-void
.end method

.method private vlogd(Ljava/lang/String;)V
    .registers 3

    .line 1821
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mVerboseLogEnabled:Z

    if-nez p0, :cond_5

    return-void

    .line 1825
    :cond_5
    const-string p0, "WifiCarrierInfoManager"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public addImsiProtectedOrUserApprovedListener(Lcom/android/server/wifi/WifiCarrierInfoManager$OnImsiProtectedOrUserApprovedListener;)V
    .registers 2

    .line 1932
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mOnImsiProtectedOrUserApprovedListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addOnCarrierOffloadDisabledListener(Lcom/android/server/wifi/WifiCarrierInfoManager$OnCarrierOffloadDisabledListener;)V
    .registers 2

    .line 1940
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mOnCarrierOffloadDisabledListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public areMergedCarrierWifiNetworksAllowed(I)Z
    .registers 4

    .line 796
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 799
    :cond_8
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object p0

    if-nez p0, :cond_f

    return v1

    .line 804
    :cond_f
    const-string p1, "carrier_provisions_wifi_merged_networks_bool"

    invoke-virtual {p0, p1, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public clear()V
    .registers 4

    .line 2256
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierNetworkOffloadMapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2257
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mMergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1}, Landroid/util/SparseBooleanArray;->clear()V

    .line 2258
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUnmergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1}, Landroid/util/SparseBooleanArray;->clear()V

    .line 2259
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_68

    .line 2260
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsiPrivacyProtectionExemptionMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2261
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUserDataEnabled:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0}, Landroid/util/SparseBooleanArray;->clear()V

    .line 2262
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierPrivilegedPackagesBySimSlot:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 2263
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 2264
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUserDataEnabledListenerList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_29
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiCarrierInfoManager$UserDataEnabledChangedListener;

    .line 2265
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiCarrierInfoManager$UserDataEnabledChangedListener;->unregisterListener()V

    goto :goto_29

    .line 2267
    :cond_39
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUserDataEnabledListenerList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2269
    :cond_3e
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_61

    .line 2270
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierPrivilegeCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierPrivilegeCallback;

    .line 2271
    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v1}, Landroid/telephony/TelephonyManager;->unregisterCarrierPrivilegesCallback(Landroid/telephony/TelephonyManager$CarrierPrivilegesCallback;)V

    goto :goto_4a

    .line 2273
    :cond_5c
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierPrivilegeCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2275
    :cond_61
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->resetNotification()V

    .line 2276
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->saveToStore()V

    return-void

    :catchall_68
    move-exception p0

    .line 2259
    :try_start_69
    monitor-exit v0
    :try_end_6a
    .catchall {:try_start_69 .. :try_end_6a} :catchall_68

    throw p0
.end method

.method public clearImsiPrivacyExemptionForCarrier(I)V
    .registers 3

    .line 1955
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsiPrivacyProtectionExemptionMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1956
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->saveToStore()V

    return-void
.end method

.method public decoratePseudonymWith3GppRealm(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1629
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 1632
    :cond_8
    const-string v0, "@"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    return-object p2

    .line 1636
    :cond_11
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I

    move-result p1

    .line 1638
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getSimInfo(I)Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;

    move-result-object p1

    if-nez p1, :cond_1c

    return-object v1

    .line 1642
    :cond_1c
    iget-object v0, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->imsi:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->mccMnc:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->extractMccMnc(Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    if-nez p0, :cond_27

    return-object v1

    .line 1647
    :cond_27
    iget-object p1, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    iget-object p0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "wlan.mnc%s.mcc%s.3gppnetwork.org"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 1649
    const-string p1, "%s@%s"

    filled-new-array {p2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 1834
    const-string p1, "WifiCarrierInfoManager: "

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1835
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mImsiEncryptionInfoAvailable="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsiEncryptionInfoAvailable:Landroid/util/SparseBooleanArray;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1836
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mImsiPrivacyProtectionExemptionMap="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsiPrivacyProtectionExemptionMap:Ljava/util/Map;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1837
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mMergedCarrierNetworkOffloadMap<subId, enabled>="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mMergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1839
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mUnmergedCarrierNetworkOffloadMap<subId, enabled>="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUnmergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1841
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mSubIdToSimInfoSparseArray="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mSubIdToSimInfoSparseArray:Landroid/util/SparseArray;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1842
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mActiveSubInfos="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1843
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mCachedCarrierConfigPerSubId="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCachedCarrierConfigPerSubId:Landroid/util/SparseArray;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1844
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mCarrierAutoJoinResetCheckedForOobPseudonym="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mAutoJoinFlippedOnOobPseudonymEnabled:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1846
    const-string p1, "mCarrierPrivilegedPackagesBySimSlot=[ "

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 1847
    :goto_a3
    iget-object p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierPrivilegedPackagesBySimSlot:Landroid/util/SparseArray;

    invoke-virtual {p3}, Landroid/util/SparseArray;->size()I

    move-result p3

    if-ge p1, p3, :cond_b7

    .line 1848
    iget-object p3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierPrivilegedPackagesBySimSlot:Landroid/util/SparseArray;

    invoke-virtual {p3, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_a3

    .line 1850
    :cond_b7
    const-string p0, "]"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 712
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mVerboseLogEnabled:Z

    return-void
.end method

.method public get3GAuthResponse(Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthResponseData;
    .registers 14

    .line 1545
    const-string v0, "ik:"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1550
    iget-object v2, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;->data:[Ljava/lang/String;

    array-length v3, v2

    const-string v4, "malformed challenge"

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-string v7, "WifiCarrierInfoManager"

    const/4 v8, 0x0

    const/4 v9, 0x2

    if-ne v3, v9, :cond_29

    .line 1552
    :try_start_14
    aget-object v2, v2, v5

    invoke-static {v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->parseHex(Ljava/lang/String;)[B

    move-result-object v2
    :try_end_1a
    .catch Ljava/lang/NumberFormatException; {:try_start_14 .. :try_end_1a} :catch_23

    .line 1553
    :try_start_1a
    iget-object p1, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;->data:[Ljava/lang/String;

    aget-object p1, p1, v6

    invoke-static {p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->parseHex(Ljava/lang/String;)[B

    move-result-object p1
    :try_end_22
    .catch Ljava/lang/NumberFormatException; {:try_start_1a .. :try_end_22} :catch_24

    goto :goto_2e

    :catch_23
    move-object v2, v8

    .line 1555
    :catch_24
    invoke-static {v7, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object p1, v8

    goto :goto_2e

    .line 1558
    :cond_29
    invoke-static {v7, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object p1, v8

    move-object v2, p1

    :goto_2e
    if-eqz v2, :cond_63

    if-eqz p1, :cond_63

    .line 1563
    invoke-static {v2, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->concatHex([B[B)[B

    move-result-object p1

    invoke-static {p1, v9}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    .line 1564
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I

    move-result p2

    .line 1565
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v2

    if-nez v2, :cond_45

    return-object v8

    .line 1568
    :cond_45
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 1569
    invoke-virtual {p0, p2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p0

    const/16 p2, 0x81

    .line 1570
    invoke-virtual {p0, v9, p2, p1}, Landroid/telephony/TelephonyManager;->getIccAuthentication(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1572
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Raw Response - "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v7, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_65

    .line 1575
    :cond_63
    const-string p0, ""

    .line 1576
    :goto_65
    const-string p1, "UMTS-AUTH"

    if-eqz p0, :cond_143

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v2, 0x4

    if-le p2, v2, :cond_143

    .line 1577
    invoke-static {p0, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 1578
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v3, "Hex Response - "

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->makeHex([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v7, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1579
    aget-byte p2, p0, v5

    const/16 v3, -0x25

    .line 1580
    const-string v4, ":"

    if-ne p2, v3, :cond_ff

    .line 1581
    const-string p2, "successful 3G authentication "

    invoke-static {v7, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1583
    :try_start_96
    aget-byte p2, p0, v6

    .line 1584
    invoke-static {p0, v9, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->makeHex([BII)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v9, p2, 0x2

    .line 1585
    aget-byte v9, p0, v9

    add-int/lit8 v10, p2, 0x3

    .line 1586
    invoke-static {p0, v10, v9}, Lcom/android/server/wifi/WifiCarrierInfoManager;->makeHex([BII)Ljava/lang/String;

    move-result-object v10

    add-int/2addr p2, v9

    add-int/lit8 v9, p2, 0x3

    .line 1587
    aget-byte v9, p0, v9

    add-int/2addr p2, v2

    .line 1588
    invoke-static {p0, p2, v9}, Lcom/android/server/wifi/WifiCarrierInfoManager;->makeHex([BII)Ljava/lang/String;

    move-result-object p0

    .line 1589
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1590
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "ck:"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " res:"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ea
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_96 .. :try_end_ea} :catch_ec

    :goto_ea
    move v5, v6

    goto :goto_154

    :catch_ec
    move-exception p0

    .line 1593
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "ArrayIndexOutOfBoundsException in get3GAuthResponse: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_154

    :cond_ff
    const/16 v0, -0x24

    if-ne p2, v0, :cond_131

    .line 1596
    const-string p1, "synchronisation failure"

    invoke-static {v7, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1597
    aget-byte p1, p0, v6

    .line 1598
    invoke-static {p0, v9, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->makeHex([BII)Ljava/lang/String;

    move-result-object p0

    .line 1600
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1601
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "auts:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1603
    const-string p1, "UMTS-AUTS"

    goto :goto_ea

    .line 1604
    :cond_131
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "bad response - unknown tag = "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_154

    .line 1607
    :cond_143
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "bad response - "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_154
    if-eqz v5, :cond_169

    .line 1611
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1612
    const-string p2, "Supplicant Response -"

    invoke-virtual {p2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v7, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1613
    new-instance p2, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthResponseData;

    invoke-direct {p2, p1, p0}, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthResponseData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    :cond_169
    return-object v8
.end method

.method public getActiveSubscriptionIdInGroup(Landroid/os/ParcelUuid;)I
    .registers 6

    const/4 v0, -0x1

    if-nez p1, :cond_4

    return v0

    .line 2371
    :cond_4
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v1

    .line 2372
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getSubscriptionsInGroup(Landroid/os/ParcelUuid;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_10
    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 2373
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isSimReady(I)Z

    move-result v3

    if-eqz v3, :cond_10

    if-ne v2, v1, :cond_29

    return v2

    :cond_29
    move v0, v2

    goto :goto_10

    :cond_2b
    return v0
.end method

.method public getAnonymousIdentityWith3GppRealm(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;
    .registers 6

    .line 1084
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_9

    return-object v2

    .line 1088
    :cond_9
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getSimInfo(I)Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;

    move-result-object v1

    if-nez v1, :cond_10

    return-object v2

    .line 1092
    :cond_10
    iget-object v3, v1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->imsi:Ljava/lang/String;

    iget-object v1, v1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->mccMnc:Ljava/lang/String;

    invoke-direct {p0, v3, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->extractMccMnc(Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v1

    if-nez v1, :cond_1b

    return-object v2

    .line 1097
    :cond_1b
    iget-object v2, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "wlan.mnc%s.mcc%s.3gppnetwork.org"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1099
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1100
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isEapMethodPrefixEnabled(I)Z

    move-result p0

    if-eqz p0, :cond_4f

    .line 1102
    sget-object p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->EAP_METHOD_PREFIX:Ljava/util/HashMap;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 1103
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4f

    .line 1104
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1107
    :cond_4f
    const-string p0, "anonymous@"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I
    .registers 4

    const/4 v0, -0x1

    if-nez p1, :cond_b

    .line 932
    const-string p0, "WifiCarrierInfoManager"

    const-string p1, "getBestMatchSubscriptionId: Config must be NonNull!"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 935
    :cond_b
    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    if-eq v1, v0, :cond_10

    return v1

    .line 938
    :cond_10
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 939
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getActiveSubscriptionIdInGroup(Landroid/os/ParcelUuid;)I

    move-result p0

    return p0

    .line 941
    :cond_1f
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 942
    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getMatchingSubId(I)I

    move-result p0

    return p0

    .line 944
    :cond_2c
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionIdForEnterprise(Landroid/net/wifi/WifiConfiguration;)I

    move-result p0

    return p0
.end method

.method public getCarrierIdForPackageWithCarrierPrivileges(Ljava/lang/String;)I
    .registers 7

    .line 1872
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    const/4 v1, -0x1

    if-eqz v0, :cond_35

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_35

    .line 1876
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/SubscriptionInfo;

    .line 1877
    iget-object v3, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 1878
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v3

    .line 1879
    invoke-virtual {v3, p1}, Landroid/telephony/TelephonyManager;->checkCarrierPrivilegesForPackage(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_12

    .line 1881
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result p0

    return p0

    :cond_34
    return v1

    .line 1873
    :cond_35
    :goto_35
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mVerboseLogEnabled:Z

    if-eqz p0, :cond_40

    const-string p0, "WifiCarrierInfoManager"

    const-string p1, "No subs for carrier privilege check"

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_40
    return v1
.end method

.method public getCarrierNameForSubId(I)Ljava/lang/String;
    .registers 2

    .line 1893
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 1894
    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p0

    .line 1896
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getSimCarrierIdName()Ljava/lang/CharSequence;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    return-object p0

    .line 1900
    :cond_e
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentCarrierPrivilegedPackages()Ljava/util/Set;
    .registers 4

    .line 2387
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    .line 2388
    :goto_6
    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierPrivilegedPackagesBySimSlot:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 2389
    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierPrivilegedPackagesBySimSlot:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v0, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1c
    return-object v0
.end method

.method public getDefaultDataSimCarrierId()I
    .registers 2

    .line 1919
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v0

    .line 1920
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getSimInfo(I)Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;

    move-result-object p0

    if-nez p0, :cond_c

    const/4 p0, -0x1

    return p0

    .line 1924
    :cond_c
    iget p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->simCarrierId:I

    return p0
.end method

.method public getGsmSimAuthResponse([Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x2

    .line 1361
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getGsmAuthResponseWithLength([Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getGsmSimpleSimAuthResponse([Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x1

    .line 1379
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getGsmAuthResponseWithLength([Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getGsmSimpleSimNoLengthAuthResponse([Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;
    .registers 14

    .line 1457
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I

    move-result p2

    .line 1458
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    .line 1462
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1463
    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_14
    if-ge v4, v2, :cond_dc

    aget-object v5, p1, v4

    if-eqz v5, :cond_d8

    .line 1464
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_22

    goto/16 :goto_d8

    .line 1467
    :cond_22
    const-string v6, "RAND = "

    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "WifiCarrierInfoManager"

    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1471
    :try_start_2d
    invoke-static {v5}, Lcom/android/server/wifi/WifiCarrierInfoManager;->parseHexWithoutLength(Ljava/lang/String;)[B

    move-result-object v5
    :try_end_31
    .catch Ljava/lang/NumberFormatException; {:try_start_2d .. :try_end_31} :catch_d3

    const/4 v6, 0x2

    .line 1477
    invoke-static {v5, v6}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v5

    .line 1478
    iget-object v6, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v6, p2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v6

    const/16 v8, 0x80

    const/4 v9, 0x1

    .line 1479
    invoke-virtual {v6, v9, v8, v5}, Landroid/telephony/TelephonyManager;->getIccAuthentication(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1481
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "Raw Response - "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v5, :cond_c1

    .line 1483
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v8, 0x4

    if-gt v6, v8, :cond_5e

    goto :goto_c1

    .line 1488
    :cond_5e
    invoke-static {v5, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v6

    const/16 v9, 0xc

    .line 1489
    array-length v10, v6

    if-eq v9, v10, :cond_71

    .line 1490
    const-string p0, "malformed response - "

    invoke-virtual {p0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 1493
    :cond_71
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "Hex Response -"

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lcom/android/server/wifi/WifiCarrierInfoManager;->makeHex([B)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1494
    invoke-static {v6, v3, v8}, Lcom/android/server/wifi/WifiCarrierInfoManager;->makeHex([BII)Ljava/lang/String;

    move-result-object v5

    const/16 v9, 0x8

    .line 1495
    invoke-static {v6, v8, v9}, Lcom/android/server/wifi/WifiCarrierInfoManager;->makeHex([BII)Ljava/lang/String;

    move-result-object v6

    .line 1496
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, ":"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1497
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "kc:"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " sres:"

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d8

    .line 1484
    :cond_c1
    :goto_c1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "bad response - "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 1473
    :catch_d3
    const-string v5, "malformed challenge"

    invoke-static {v7, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d8
    :goto_d8
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_14

    .line 1500
    :cond_dc
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getMatchingImsiBySubId(I)Ljava/lang/String;
    .registers 5

    .line 1715
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isSimReady(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    :cond_8
    const/4 v0, -0x1

    if-eq p1, v0, :cond_4f

    .line 1719
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->requiresImsiEncryption(I)Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isImsiEncryptionInfoAvailable(I)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 1720
    const-string p1, "required IMSI encryption information is not available."

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    return-object v1

    .line 1723
    :cond_1d
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getSimInfo(I)Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;

    move-result-object p1

    if-nez p1, :cond_29

    .line 1725
    const-string p1, "no active SIM card to match the carrier ID."

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    return-object v1

    .line 1728
    :cond_29
    iget v0, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->simCarrierId:I

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 1729
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    iget v2, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->simCarrierId:I

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiPseudonymManager;->getValidPseudonymInfo(I)Ljava/util/Optional;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticBackport0;->m(Ljava/util/Optional;)Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 1730
    const-string v0, "valid pseudonym is not available."

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    .line 1732
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    iget p1, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->simCarrierId:I

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->retrievePseudonymOnFailureTimeoutExpired(I)V

    return-object v1

    .line 1737
    :cond_4c
    iget-object p0, p1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->imsi:Ljava/lang/String;

    return-object p0

    :cond_4f
    return-object v1
.end method

.method public getMatchingImsiCarrierId(Ljava/lang/String;)Landroid/util/Pair;
    .registers 11

    .line 1753
    invoke-static {p1}, Lcom/android/server/wifi/IMSIParameter;->build(Ljava/lang/String;)Lcom/android/server/wifi/IMSIParameter;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return-object v0

    .line 1757
    :cond_8
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    if-nez v1, :cond_d

    return-object v0

    .line 1760
    :cond_d
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v1

    .line 1770
    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v3, v0

    move-object v4, v3

    :cond_19
    :goto_19
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/telephony/SubscriptionInfo;

    .line 1771
    invoke-virtual {v5}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v6

    .line 1772
    invoke-virtual {p0, v6}, Lcom/android/server/wifi/WifiCarrierInfoManager;->requiresImsiEncryption(I)Z

    move-result v7

    if-eqz v7, :cond_3b

    invoke-virtual {p0, v6}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isImsiEncryptionInfoAvailable(I)Z

    move-result v7

    if-nez v7, :cond_3b

    .line 1773
    const-string v5, "required IMSI encryption information is not available."

    invoke-direct {p0, v5}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    goto :goto_19

    .line 1776
    :cond_3b
    invoke-virtual {v5}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result v7

    .line 1777
    invoke-virtual {p0, v7}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v8

    if-eqz v8, :cond_5c

    .line 1778
    iget-object v8, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-virtual {v8, v7}, Lcom/android/server/wifi/WifiPseudonymManager;->getValidPseudonymInfo(I)Ljava/util/Optional;

    move-result-object v8

    invoke-static {v8}, Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticBackport0;->m(Ljava/util/Optional;)Z

    move-result v8

    if-eqz v8, :cond_5c

    .line 1779
    const-string v5, "valid pseudonym is not available."

    invoke-direct {p0, v5}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    .line 1781
    iget-object v5, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-virtual {v5, v7}, Lcom/android/server/wifi/WifiPseudonymManager;->retrievePseudonymOnFailureTimeoutExpired(I)V

    goto :goto_19

    .line 1785
    :cond_5c
    invoke-virtual {p0, v6}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getSimInfo(I)Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;

    move-result-object v7

    if-nez v7, :cond_63

    goto :goto_19

    .line 1789
    :cond_63
    iget-object v8, v7, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->mccMnc:Ljava/lang/String;

    if-eqz v8, :cond_19

    invoke-virtual {p1, v8}, Lcom/android/server/wifi/IMSIParameter;->matchesMccMnc(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_19

    .line 1790
    iget-object v8, v7, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->imsi:Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_76

    goto :goto_19

    .line 1793
    :cond_76
    new-instance v4, Landroid/util/Pair;

    iget-object v8, v7, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->imsi:Ljava/lang/String;

    invoke-virtual {v5}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v4, v8, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    if-ne v6, v1, :cond_94

    .line 1796
    invoke-virtual {v7}, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->getCarrierType()I

    move-result v3

    if-nez v3, :cond_93

    .line 1797
    const-string p1, "MNO data is matched via IMSI."

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    return-object v4

    :cond_93
    move-object v3, v4

    .line 1801
    :cond_94
    invoke-virtual {v7}, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->getCarrierType()I

    move-result v5

    if-nez v5, :cond_19

    move-object v0, v4

    goto/16 :goto_19

    :cond_9d
    if-eqz v0, :cond_a5

    .line 1808
    const-string p1, "MNO sub is matched via IMSI."

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    return-object v0

    :cond_a5
    if-eqz v3, :cond_ad

    .line 1813
    const-string p1, "MVNO data sub is matched via IMSI."

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    return-object v3

    :cond_ad
    return-object v4
.end method

.method public getMatchingSubId(I)I
    .registers 7

    .line 955
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    const/4 v1, -0x1

    if-eqz v0, :cond_49

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_49

    .line 959
    :cond_c
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v0

    .line 961
    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_16
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_38

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/SubscriptionInfo;

    .line 962
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result v4

    if-ne v4, p1, :cond_16

    .line 963
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v4

    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v4

    if-eqz v4, :cond_16

    .line 964
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v1

    if-ne v1, v0, :cond_16

    .line 971
    :cond_38
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "matching subId is "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    :cond_49
    :goto_49
    return v1
.end method

.method public getSimIdentity(Landroid/net/wifi/WifiConfiguration;)Landroid/util/Pair;
    .registers 8

    .line 1022
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I

    move-result v0

    .line 1023
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_c

    return-object v2

    .line 1027
    :cond_c
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getSimInfo(I)Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;

    move-result-object v1

    if-nez v1, :cond_13

    return-object v2

    .line 1032
    :cond_13
    iget v3, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    invoke-virtual {p0, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v3

    const-string v4, ""

    if-eqz v3, :cond_3b

    .line 1033
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mWifiPseudonymManager:Lcom/android/server/wifi/WifiPseudonymManager;

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 1034
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->getValidPseudonymInfo(I)Ljava/util/Optional;

    move-result-object p0

    .line 1035
    invoke-static {p0}, Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticBackport0;->m(Ljava/util/Optional;)Z

    move-result p1

    if-eqz p1, :cond_2c

    return-object v2

    .line 1038
    :cond_2c
    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/entitlement/PseudonymInfo;

    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/PseudonymInfo;->getPseudonym()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 1041
    :cond_3b
    invoke-static {p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getSimMethodForConfig(Landroid/net/wifi/WifiConfiguration;)I

    move-result p1

    iget-object v3, v1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->imsi:Ljava/lang/String;

    iget-object v1, v1, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->mccMnc:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {p0, p1, v3, v1, v5}, Lcom/android/server/wifi/WifiCarrierInfoManager;->buildIdentity(ILjava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 1043
    const-string v1, "WifiCarrierInfoManager"

    if-nez p1, :cond_52

    .line 1044
    const-string p0, "Failed to build the identity"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 1048
    :cond_52
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->requiresImsiEncryption(I)Z

    move-result v3

    if-nez v3, :cond_5d

    .line 1049
    invoke-static {p1, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 1051
    :cond_5d
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v0}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p0

    const/4 v0, 0x2

    .line 1054
    :try_start_64
    invoke-virtual {p0, v0}, Landroid/telephony/TelephonyManager;->getCarrierInfoForImsiEncryption(I)Landroid/telephony/ImsiEncryptionInfo;

    move-result-object p0
    :try_end_68
    .catch Ljava/lang/RuntimeException; {:try_start_64 .. :try_end_68} :catch_80

    if-nez p0, :cond_6f

    .line 1062
    invoke-static {p1, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 1065
    :cond_6f
    invoke-static {p1, p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->buildEncryptedIdentity(Ljava/lang/String;Landroid/telephony/ImsiEncryptionInfo;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_7b

    .line 1070
    const-string p0, "failed to encrypt the identity"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 1073
    :cond_7b
    invoke-static {p1, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :catch_80
    move-exception p0

    .line 1057
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Failed to get imsi encryption info: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method

.method public getSimInfo(I)Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;
    .registers 7

    .line 2291
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mSubIdToSimInfoSparseArray:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;

    if-eqz v0, :cond_15

    .line 2293
    iget-object v1, v0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->mccMnc:Ljava/lang/String;

    if-eqz v1, :cond_15

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15

    return-object v0

    .line 2296
    :cond_15
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 2297
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimApplicationState()I

    move-result v1

    const/16 v2, 0xa

    const/4 v3, 0x0

    if-eq v1, v2, :cond_25

    return-object v3

    .line 2300
    :cond_25
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v1

    .line 2301
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v2

    if-eqz v1, :cond_49

    .line 2302
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_36

    goto :goto_49

    .line 2306
    :cond_36
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getCarrierIdFromSimMccMnc()I

    move-result v3

    .line 2307
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimCarrierId()I

    move-result v0

    .line 2308
    new-instance v4, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;

    invoke-direct {v4, v1, v2, v3, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    .line 2309
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mSubIdToSimInfoSparseArray:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-object v4

    .line 2303
    :cond_49
    :goto_49
    const-string p0, "WifiCarrierInfoManager"

    const-string p1, "Get invalid imsi when SIM is ready!"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3
.end method

.method public hasActiveSubInfo()Z
    .registers 1

    .line 2237
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    if-eqz p0, :cond_d

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p0, 0x1

    return p0

    :cond_d
    :goto_d
    const/4 p0, 0x0

    return p0
.end method

.method public hasUserApprovedImsiPrivacyExemptionForCarrier(I)Z
    .registers 3

    .line 1963
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsiPrivacyProtectionExemptionMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public isCarrierNetworkFromNonDefaultDataSim(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 5

    .line 1908
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_7

    return v2

    .line 1911
    :cond_7
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I

    move-result p0

    .line 1912
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result p1

    if-eq p0, p1, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    return v2
.end method

.method public isCarrierNetworkOffloadEnabled(IZ)Z
    .registers 5

    .line 2179
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierNetworkOffloadMapLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    if-eqz p2, :cond_1a

    .line 2181
    :try_start_6
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mMergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {p2, p1, v1}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 2182
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isMobileDataEnabled(I)Z

    move-result p0

    if-eqz p0, :cond_17

    goto :goto_18

    :catchall_15
    move-exception p0

    goto :goto_22

    :cond_17
    const/4 v1, 0x0

    :goto_18
    monitor-exit v0

    return v1

    .line 2184
    :cond_1a
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUnmergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2186
    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_6 .. :try_end_23} :catchall_15

    throw p0
.end method

.method public isImsiEncryptionInfoAvailable(I)Z
    .registers 2

    .line 920
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsiEncryptionInfoAvailable:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result p0

    return p0
.end method

.method public isMobileDataEnabled()Z
    .registers 4

    .line 2222
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 2225
    :cond_6
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/SubscriptionInfo;

    .line 2226
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isMobileDataEnabled(I)Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_22
    return v1
.end method

.method public isOobPseudonymFeatureEnabled(I)Z
    .registers 5

    .line 2398
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isOobPseudonymEnabled()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 2401
    :cond_a
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabledInResource(I)Z

    move-result v0

    .line 2402
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isOobPseudonymFeatureEnabled("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") = "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    return v0
.end method

.method public isSimReady(I)Z
    .registers 4

    .line 1002
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 1005
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    if-eqz v0, :cond_30

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_30

    .line 1008
    :cond_13
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getSimInfo(I)Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;

    move-result-object v0

    if-eqz v0, :cond_30

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    if-nez v0, :cond_20

    goto :goto_30

    .line 1011
    :cond_20
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0

    :cond_30
    :goto_30
    return v1
.end method

.method public isSubIdMatchingCarrierId(II)Z
    .registers 7

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-ne p1, v0, :cond_5

    return v1

    .line 2125
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v0, :cond_30

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_30

    .line 2128
    :cond_11
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionInfo;

    .line 2129
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v3

    if-ne v3, p1, :cond_17

    .line 2130
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result p0

    if-ne p0, p2, :cond_30

    return v1

    :cond_30
    :goto_30
    return v2
.end method

.method public isWifiCallingAvailable()Z
    .registers 8

    .line 2410
    const-string v0, "WifiCarrierInfoManager"

    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_89

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    goto/16 :goto_89

    .line 2413
    :cond_f
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsManager:Landroid/telephony/ims/ImsManager;

    if-nez v1, :cond_1f

    .line 2414
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    const-class v3, Landroid/telephony/ims/ImsManager;

    invoke-virtual {v1, v3}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/ims/ImsManager;

    iput-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsManager:Landroid/telephony/ims/ImsManager;

    .line 2416
    :cond_1f
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_25
    :goto_25
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_89

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/SubscriptionInfo;

    .line 2417
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v3

    .line 2419
    :try_start_35
    iget-object v4, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsManager:Landroid/telephony/ims/ImsManager;

    if-eqz v4, :cond_25

    .line 2420
    iget-object v4, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsMmTelManagerMap:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/ims/ImsMmTelManager;

    if-nez v4, :cond_59

    .line 2422
    iget-object v4, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsManager:Landroid/telephony/ims/ImsManager;

    invoke-virtual {v4, v3}, Landroid/telephony/ims/ImsManager;->getImsMmTelManager(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object v4

    .line 2423
    iget-object v5, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsMmTelManagerMap:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_59

    :catch_57
    move-exception v3

    goto :goto_77

    :cond_59
    :goto_59
    if-eqz v4, :cond_25

    const/4 v5, 0x1

    .line 2426
    invoke-virtual {v4, v5, v5}, Landroid/telephony/ims/ImsMmTelManager;->isAvailable(II)Z

    move-result v4

    if-eqz v4, :cond_25

    .line 2429
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "WifiCalling is available on subId "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_76
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_76} :catch_57

    return v5

    .line 2434
    :goto_77
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "RuntimeException while checking if wifi calling is available: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_25

    :cond_89
    :goto_89
    return v2
.end method

.method onUnlockedUserSwitching(I)V
    .registers 6

    .line 718
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 719
    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.permission.NETWORK_CARRIER_PROVISIONING"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x2000

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->getPackagesHoldingPermissions([Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    .line 723
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "switched to current unlocked user. notify apps with NETWORK_CARRIER_PROVISIONING permission for user - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    .line 726
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_27
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_47

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageInfo;

    .line 727
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.net.wifi.action.REFRESH_USER_PROVISIONING"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 728
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 729
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mContext:Landroid/net/wifi/WifiContext;

    sget-object v3, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v0, v2, v3, v1}, Landroid/net/wifi/WifiContext;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    goto :goto_27

    :cond_47
    return-void
.end method

.method public removeOnCarrierOffloadDisabledListener(Lcom/android/server/wifi/WifiCarrierInfoManager$OnCarrierOffloadDisabledListener;)V
    .registers 2

    .line 1948
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mOnCarrierOffloadDisabledListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public requiresImsiEncryption(I)Z
    .registers 3

    .line 903
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_f

    .line 905
    const-string p0, "WifiCarrierInfoManager"

    const-string v0, "requiresImsiEncryption is called when SIM is not ready!"

    invoke-static {p0, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return p1

    .line 908
    :cond_f
    const-string v0, "imsi_key_availability_int"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_1b

    const/4 p0, 0x1

    return p0

    :cond_1b
    return p1
.end method

.method public resetCarrierKeysForImsiEncryption(Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 1657
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I

    move-result p1

    .line 1658
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 1661
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p0

    .line 1662
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->resetCarrierKeysForImsiEncryption()V

    return-void
.end method

.method public resetNotification()V
    .registers 3

    .line 2280
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v1, 0x3f

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNotificationManager;->cancel(I)V

    const-wide/16 v0, 0x0

    .line 2281
    iput-wide v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mNotificationUpdateTime:J

    return-void
.end method

.method public sendImsiProtectionExemptionNotificationIfRequired(I)V
    .registers 6

    .line 2088
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getMatchingSubId(I)I

    move-result v0

    .line 2090
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUserDataLoaded:Z

    if-nez v1, :cond_9

    goto :goto_37

    .line 2093
    :cond_9
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v1

    if-nez v1, :cond_10

    goto :goto_37

    .line 2097
    :cond_10
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->requiresImsiEncryption(I)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_37

    .line 2100
    :cond_17
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_37

    .line 2103
    :cond_1e
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsiPrivacyProtectionExemptionMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    goto :goto_37

    .line 2106
    :cond_2b
    iget-wide v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mNotificationUpdateTime:J

    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_38

    :goto_37
    return-void

    .line 2109
    :cond_38
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Sending IMSI protection notification for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiCarrierInfoManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2110
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->sendImsiPrivacyNotification(I)V

    return-void
.end method

.method public setCarrierNetworkOffloadEnabled(IZZ)V
    .registers 6

    .line 2154
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mCarrierNetworkOffloadMapLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p2, :cond_d

    .line 2156
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mMergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p1, p3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    goto :goto_12

    :catchall_b
    move-exception p0

    goto :goto_1e

    .line 2158
    :cond_d
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mUnmergedCarrierNetworkOffloadMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p1, p3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 2160
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_5 .. :try_end_13} :catchall_b

    .line 2161
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager;ZIZ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 2160
    :goto_1e
    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_b

    throw p0
.end method

.method public setHasUserApprovedImsiPrivacyExemptionForCarrier(ZI)V
    .registers 6

    .line 1970
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mVerboseLogEnabled:Z

    if-eqz v0, :cond_21

    .line 1971
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Setting Imsi privacy exemption for carrier "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_13

    .line 1972
    const-string v1, " approved"

    goto :goto_15

    :cond_13
    const-string v1, " not approved"

    :goto_15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1971
    const-string v1, "WifiCarrierInfoManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1974
    :cond_21
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mImsiPrivacyProtectionExemptionMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p1, :cond_47

    .line 1978
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mOnImsiProtectedOrUserApprovedListeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_36
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_47

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiCarrierInfoManager$OnImsiProtectedOrUserApprovedListener;

    const/4 v1, 0x1

    .line 1979
    invoke-interface {v0, p2, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager$OnImsiProtectedOrUserApprovedListener;->onImsiProtectedOrUserApprovalChanged(IZ)V

    goto :goto_36

    .line 1982
    :cond_47
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->saveToStore()V

    return-void
.end method

.method public shouldDisableMacRandomization(Ljava/lang/String;II)Z
    .registers 6

    .line 764
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    const/4 v0, -0x1

    if-ne p2, v0, :cond_c

    return v1

    .line 771
    :cond_c
    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getCarrierConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object p0

    if-nez p0, :cond_13

    return v1

    .line 775
    :cond_13
    invoke-static {p1}, Landroid/net/wifi/WifiInfo;->sanitizeSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 776
    const-string p2, "wifi.suggestion_ssid_list_with_mac_randomization_disabled"

    invoke-virtual {p0, p2}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_20

    return v1

    .line 781
    :cond_20
    array-length p2, p0

    move p3, v1

    :goto_22
    if-ge p3, p2, :cond_31

    aget-object v0, p0, p3

    .line 782
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2e

    const/4 p0, 0x1

    return p0

    :cond_2e
    add-int/lit8 p3, p3, 0x1

    goto :goto_22

    :cond_31
    return v1
.end method

.method shouldFlipOnAutoJoinForOobPseudonym()Z
    .registers 2

    .line 2453
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isOobPseudonymEnabled()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mAutoJoinFlippedOnOobPseudonymEnabled:Z

    if-nez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public tryUpdateCarrierIdForPasspoint(Landroid/net/wifi/hotspot2/PasspointConfiguration;)Z
    .registers 7

    .line 1672
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCarrierId()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_9

    return v2

    .line 1676
    :cond_9
    invoke-virtual {p1}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->getCredential()Landroid/net/wifi/hotspot2/pps/Credential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential;->getSimCredential()Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;

    move-result-object v0

    if-nez v0, :cond_14

    return v2

    .line 1682
    :cond_14
    invoke-virtual {v0}, Landroid/net/wifi/hotspot2/pps/Credential$SimCredential;->getImsi()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/IMSIParameter;->build(Ljava/lang/String;)Lcom/android/server/wifi/IMSIParameter;

    move-result-object v0

    if-eqz v0, :cond_5f

    .line 1685
    invoke-virtual {v0}, Lcom/android/server/wifi/IMSIParameter;->isFullImsi()Z

    move-result v1

    if-nez v1, :cond_25

    goto :goto_5f

    .line 1689
    :cond_25
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    if-eqz v1, :cond_5e

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_30

    goto :goto_5e

    .line 1693
    :cond_30
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager;->mActiveSubInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_36
    :goto_36
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/SubscriptionInfo;

    .line 1694
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getSimInfo(I)Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;

    move-result-object v4

    if-nez v4, :cond_4d

    goto :goto_36

    .line 1698
    :cond_4d
    iget-object v4, v4, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->imsi:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/android/server/wifi/IMSIParameter;->matchesImsi(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_36

    .line 1699
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/net/wifi/hotspot2/PasspointConfiguration;->setCarrierId(I)V

    const/4 p0, 0x1

    return p0

    :cond_5e
    :goto_5e
    return v2

    .line 1686
    :cond_5f
    :goto_5f
    const-string p1, "IMSI is not available or not full"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->vlogd(Ljava/lang/String;)V

    return v2
.end method
