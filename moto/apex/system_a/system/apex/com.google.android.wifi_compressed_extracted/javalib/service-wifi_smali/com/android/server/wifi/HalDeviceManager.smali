.class public Lcom/android/server/wifi/HalDeviceManager;
.super Ljava/lang/Object;
.source "HalDeviceManager.java"


# static fields
.field public static final CHIP_CAPABILITY_ANY:Ljava/util/BitSet;

.field private static final CHIP_CAPABILITY_UNINITIALIZED:Ljava/util/BitSet;

.field public static final CONCURRENCY_TYPE_TO_CREATE_TYPE_MAP:Landroid/util/SparseIntArray;

.field private static final CREATE_TYPES_BY_PRIORITY:[I

.field public static final HAL_IFACE_MAP:Landroid/util/SparseIntArray;

.field private static final IFACE_TYPES_BY_PRIORITY:[I

.field public static final START_HAL_RETRY_TIMES:I = 0x3


# instance fields
.field private mCachedStaticChipInfos:[Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

.field private mCachedWifiChipInfos:[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

.field private final mClientModeManagers:Ljava/util/Map;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mDbg:Z

.field private final mEventHandler:Landroid/os/Handler;

.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private mIWifiDeathRecipient:Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient;

.field private final mInterfaceInfoCache:Ljava/util/Map;

.field private mIsConcurrencyComboLoadedFromDriver:Z

.field private mIsP2pConnected:Z

.field private final mLock:Ljava/lang/Object;

.field private final mManagerStatusListeners:Ljava/util/Set;

.field private final mRttControllerLifecycleCallbacks:Ljava/util/Set;

.field private final mSoftApManagers:Ljava/util/Map;

.field private final mSubsystemRestartListener:Ljava/util/Set;

.field private mWaitForDestroyedListeners:Z

.field private final mWifiEventCallback:Lcom/android/server/wifi/hal/WifiHal$Callback;

.field private mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private mWifiP2pIfaces:Ljava/util/HashMap;

.field private mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;


# direct methods
.method public static synthetic $r8$lambda$lpY2mFs71WW0E9sVy-AuBTA0mCg(Ljava/lang/Integer;)Ljava/util/List;
    .registers 1

    .line 2437
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEventHandler(Lcom/android/server/wifi/HalDeviceManager;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mEventHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/HalDeviceManager;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubsystemRestartListener(Lcom/android/server/wifi/HalDeviceManager;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mSubsystemRestartListener:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsP2pConnected(Lcom/android/server/wifi/HalDeviceManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/HalDeviceManager;->mIsP2pConnected:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mteardownInternal(Lcom/android/server/wifi/HalDeviceManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->teardownInternal()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetCREATE_TYPES_BY_PRIORITY()[I
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/HalDeviceManager;->CREATE_TYPES_BY_PRIORITY:[I

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetIFACE_TYPES_BY_PRIORITY()[I
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/HalDeviceManager;->IFACE_TYPES_BY_PRIORITY:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 87
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    sput-object v0, Lcom/android/server/wifi/HalDeviceManager;->CHIP_CAPABILITY_ANY:Ljava/util/BitSet;

    const-wide/16 v0, -0x1

    .line 89
    invoke-static {v0, v1}, Lcom/android/server/wifi/util/GeneralUtil;->longToBitset(J)Ljava/util/BitSet;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/HalDeviceManager;->CHIP_CAPABILITY_UNINITIALIZED:Ljava/util/BitSet;

    .line 137
    new-instance v0, Lcom/android/server/wifi/HalDeviceManager$1;

    invoke-direct {v0}, Lcom/android/server/wifi/HalDeviceManager$1;-><init>()V

    sput-object v0, Lcom/android/server/wifi/HalDeviceManager;->HAL_IFACE_MAP:Landroid/util/SparseIntArray;

    .line 145
    new-instance v0, Lcom/android/server/wifi/HalDeviceManager$2;

    invoke-direct {v0}, Lcom/android/server/wifi/HalDeviceManager$2;-><init>()V

    sput-object v0, Lcom/android/server/wifi/HalDeviceManager;->CONCURRENCY_TYPE_TO_CREATE_TYPE_MAP:Landroid/util/SparseIntArray;

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x3

    .line 1021
    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v4

    sput-object v4, Lcom/android/server/wifi/HalDeviceManager;->IFACE_TYPES_BY_PRIORITY:[I

    const/4 v4, 0x4

    .line 1024
    filled-new-array {v0, v2, v1, v3, v4}, [I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/HalDeviceManager;->CREATE_TYPES_BY_PRIORITY:[I

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiInjector;Landroid/os/Handler;)V
    .registers 7

    .line 156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 85
    iput-boolean v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mDbg:Z

    .line 111
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mClientModeManagers:Ljava/util/Map;

    .line 113
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mSoftApManagers:Ljava/util/Map;

    .line 114
    iput-boolean v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mIsP2pConnected:Z

    .line 1028
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    .line 1031
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiP2pIfaces:Ljava/util/HashMap;

    .line 1032
    new-instance v0, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;-><init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiEventCallback:Lcom/android/server/wifi/hal/WifiHal$Callback;

    .line 1033
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mManagerStatusListeners:Ljava/util/Set;

    .line 1034
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mRttControllerLifecycleCallbacks:Ljava/util/Set;

    .line 1036
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mSubsystemRestartListener:Ljava/util/Set;

    .line 1043
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mInterfaceInfoCache:Ljava/util/Map;

    .line 1166
    iput-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mCachedWifiChipInfos:[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    .line 1361
    iput-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mCachedStaticChipInfos:[Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    .line 157
    iput-object p1, p0, Lcom/android/server/wifi/HalDeviceManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 158
    iput-object p2, p0, Lcom/android/server/wifi/HalDeviceManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 159
    iput-object p3, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 160
    invoke-virtual {p3}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/DeviceConfigFacade;->getFeatureFlags()Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/HalDeviceManager;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 161
    iput-object p4, p0, Lcom/android/server/wifi/HalDeviceManager;->mEventHandler:Landroid/os/Handler;

    .line 162
    new-instance p2, Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient;

    invoke-direct {p2, p0, v1}, Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient;-><init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager-IA;)V

    iput-object p2, p0, Lcom/android/server/wifi/HalDeviceManager;->mIWifiDeathRecipient:Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient;

    .line 163
    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/HalDeviceManager;->getWifiHalMockable(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiInjector;)Lcom/android/server/wifi/hal/WifiHal;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

    .line 165
    new-instance p2, Landroid/content/IntentFilter;

    invoke-direct {p2}, Landroid/content/IntentFilter;-><init>()V

    .line 166
    const-string p3, "android.net.wifi.p2p.CONNECTION_STATE_CHANGE"

    invoke-virtual {p2, p3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 167
    new-instance p3, Lcom/android/server/wifi/HalDeviceManager$3;

    invoke-direct {p3, p0}, Lcom/android/server/wifi/HalDeviceManager$3;-><init>(Lcom/android/server/wifi/HalDeviceManager;)V

    .line 184
    invoke-virtual {p1, p3, p2, v1, p4}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method private allowedToDelete(ILcom/android/server/wifi/util/WorkSourceHelper;Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;)Z
    .registers 11

    .line 2198
    iget v0, p3, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->createType:I

    .line 2199
    iget-object v1, p3, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->requestorWsHelper:Lcom/android/server/wifi/util/WorkSourceHelper;

    .line 2201
    invoke-virtual {p2}, Lcom/android/server/wifi/util/WorkSourceHelper;->getRequestorWsPriority()I

    move-result v2

    .line 2203
    invoke-virtual {v1}, Lcom/android/server/wifi/util/WorkSourceHelper;->getRequestorWsPriority()I

    move-result v3

    .line 2204
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v4

    if-nez v4, :cond_17

    .line 2205
    invoke-static {p1, v0}, Lcom/android/server/wifi/HalDeviceManager;->allowedToDeleteForR(II)Z

    move-result p0

    return p0

    :cond_17
    const/4 v4, 0x1

    if-nez v0, :cond_56

    if-le v2, v4, :cond_56

    .line 2211
    iget-object v5, p0, Lcom/android/server/wifi/HalDeviceManager;->mClientModeManagers:Ljava/util/Map;

    iget-object v6, p3, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->name:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-eqz v5, :cond_56

    .line 2212
    invoke-virtual {v5}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result v5

    if-eqz v5, :cond_56

    .line 2213
    iget-boolean p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mDbg:Z

    if-eqz p0, :cond_55

    .line 2214
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Requested create type "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " from "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " can delete secondary internet STA from "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "HalDevMgr"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_55
    return v4

    :cond_56
    if-le v2, v4, :cond_5f

    .line 2225
    invoke-direct {p0, p3}, Lcom/android/server/wifi/HalDeviceManager;->isDisconnectedP2p(Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;)Z

    move-result v5

    if-eqz v5, :cond_5f

    return v4

    .line 2230
    :cond_5f
    iget-object v5, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v5}, Lcom/android/server/wifi/WifiInjector;->getInterfaceConflictManager()Lcom/android/server/wifi/InterfaceConflictManager;

    move-result-object v5

    invoke-virtual {v5, p1, p2, v0, v1}, Lcom/android/server/wifi/InterfaceConflictManager;->needsUserApprovalToDelete(ILcom/android/server/wifi/util/WorkSourceHelper;ILcom/android/server/wifi/util/WorkSourceHelper;)Z

    move-result p2

    if-eqz p2, :cond_6c

    return v4

    :cond_6c
    if-le v2, v3, :cond_6f

    return v4

    :cond_6f
    const/4 p2, 0x0

    if-ne v2, v3, :cond_9f

    if-ne p1, v0, :cond_75

    return p2

    :cond_75
    const/4 v1, 0x5

    if-ne v2, v1, :cond_9f

    const/4 v1, 0x3

    if-ne p1, v1, :cond_9e

    if-eq v0, v4, :cond_9d

    const/4 p1, 0x2

    if-ne v0, p1, :cond_81

    goto :goto_9d

    :cond_81
    if-nez v0, :cond_9e

    .line 2259
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->isD2dAllowedWhenInfraStaDisabled()Z

    move-result p1

    if-nez p1, :cond_9e

    .line 2260
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mClientModeManagers:Ljava/util/Map;

    iget-object p1, p3, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->name:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-eqz p0, :cond_9e

    .line 2262
    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    sget-object p1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne p0, p1, :cond_9e

    :cond_9d
    :goto_9d
    return p2

    :cond_9e
    return v4

    .line 2273
    :cond_9f
    invoke-direct {p0, p1, v2, v0, v3}, Lcom/android/server/wifi/HalDeviceManager;->allowedToDeleteForNoStaApConcurrencyLohs(IIII)Z

    move-result p0

    if-eqz p0, :cond_a6

    return v4

    :cond_a6
    return p2
.end method

.method private allowedToDeleteForNoStaApConcurrencyLohs(IIII)Z
    .registers 7

    const/4 v0, 0x1

    if-eq p1, v0, :cond_6

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1b

    :cond_6
    if-eqz p2, :cond_1b

    const/4 p1, 0x5

    if-eq p2, p1, :cond_1b

    if-nez p3, :cond_1b

    if-ne p4, p1, :cond_1b

    .line 2291
    new-instance p1, Lcom/android/server/wifi/HalDeviceManager$5;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/HalDeviceManager$5;-><init>(Lcom/android/server/wifi/HalDeviceManager;)V

    .line 2297
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z

    move-result p0

    if-nez p0, :cond_1b

    return v0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method private static allowedToDeleteForR(II)Z
    .registers 6

    .line 0
    const/4 v0, 0x0

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-ne p0, v2, :cond_d

    if-ne p1, v1, :cond_c

    return v3

    :cond_c
    return v0

    :cond_d
    if-ne p0, v1, :cond_13

    if-ne p1, v2, :cond_12

    return v3

    :cond_12
    return v0

    :cond_13
    return v3
.end method

.method protected static areChipCapabilitiesSupported(Ljava/util/BitSet;Ljava/util/BitSet;)Z
    .registers 4

    const/4 v0, 0x1

    if-eqz p1, :cond_23

    .line 1715
    sget-object v1, Lcom/android/server/wifi/HalDeviceManager;->CHIP_CAPABILITY_ANY:Ljava/util/BitSet;

    .line 1716
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_23

    .line 1720
    :cond_c
    sget-object v1, Lcom/android/server/wifi/HalDeviceManager;->CHIP_CAPABILITY_UNINITIALIZED:Ljava/util/BitSet;

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    return v0

    .line 1726
    :cond_15
    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/BitSet;

    .line 1727
    invoke-virtual {v0, p0}, Ljava/util/BitSet;->and(Ljava/util/BitSet;)V

    .line 1728
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_23
    :goto_23
    return v0
.end method

.method private canCreateTypeComboSupportRequest(Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;I[IILandroid/os/WorkSource;)Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;
    .registers 16

    .line 2018
    aget v0, p3, p4

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    const/4 v0, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x3

    if-eq p4, v3, :cond_d

    if-ne p4, v0, :cond_28

    .line 2024
    :cond_d
    aget v4, p3, v3

    if-lez v4, :cond_28

    aget v4, p3, v0

    if-lez v4, :cond_28

    .line 2028
    invoke-direct {p0, p5}, Lcom/android/server/wifi/HalDeviceManager;->isRequestorAllowedToUseP2pNanConcurrency(Landroid/os/WorkSource;)Z

    move-result v4

    if-nez v4, :cond_28

    .line 2029
    invoke-virtual {p3}, [I->clone()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [I

    if-ne p4, v3, :cond_26

    .line 2031
    aput v2, p3, v0

    goto :goto_28

    .line 2033
    :cond_26
    aput v2, p3, v3

    .line 2039
    :cond_28
    :goto_28
    invoke-direct {p0, p3, p4, p5}, Lcom/android/server/wifi/HalDeviceManager;->removeApNanConcurrencyIfNotAllowed([IILandroid/os/WorkSource;)[I

    move-result-object p3

    .line 2042
    new-instance v0, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;-><init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager-IA;)V

    .line 2043
    iput-object p1, v0, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    .line 2044
    iput p2, v0, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipModeId:I

    .line 2046
    iget-boolean v3, p1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeIdValid:Z

    if-eqz v3, :cond_59

    iget v3, p1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeId:I

    if-eq v3, p2, :cond_59

    .line 2052
    sget-object p2, Lcom/android/server/wifi/HalDeviceManager;->CREATE_TYPES_BY_PRIORITY:[I

    array-length p3, p2

    :goto_40
    if-ge v2, p3, :cond_9d

    aget v7, p2, v2

    .line 2053
    iget-object v3, p1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->ifaces:[[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    aget-object v8, v3, v7

    .line 2054
    array-length v4, v8

    move-object v3, p0

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v3 .. v8}, Lcom/android/server/wifi/HalDeviceManager;->selectInterfacesToDelete(IILandroid/os/WorkSource;I[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;)Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_53

    return-object v1

    :cond_53
    add-int/lit8 v2, v2, 0x1

    move-object p0, v3

    move p4, v5

    move-object p5, v6

    goto :goto_40

    :cond_59
    move-object v3, p0

    move v5, p4

    move-object v6, p5

    .line 2069
    sget-object p0, Lcom/android/server/wifi/HalDeviceManager;->CREATE_TYPES_BY_PRIORITY:[I

    array-length p2, p0

    :goto_5f
    if-ge v2, p2, :cond_9d

    aget v7, p0, v2

    .line 2070
    iget-object p4, p1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->ifaces:[[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    aget-object v8, p4, v7

    .line 2071
    array-length p5, v8

    aget v4, p3, v7

    sub-int/2addr p5, v4

    if-ne v7, v5, :cond_6f

    add-int/lit8 p5, p5, 0x1

    :cond_6f
    move v4, p5

    if-lez v4, :cond_9a

    const/4 p5, 0x2

    if-ne v7, p5, :cond_8e

    const/4 p5, 0x1

    .line 2079
    aget v9, p3, p5

    aget-object p4, p4, p5

    array-length p4, p4

    sub-int/2addr v9, p4

    if-ne v5, p5, :cond_80

    add-int/lit8 v9, v9, -0x1

    :cond_80
    if-lt v9, v4, :cond_8e

    .line 2086
    invoke-direct {v3, v4, v8}, Lcom/android/server/wifi/HalDeviceManager;->selectBridgedApInterfacesToDowngrade(I[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;)Ljava/util/List;

    move-result-object p4

    if-eqz p4, :cond_8e

    .line 2089
    iget-object p5, v0, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->interfacesToBeDowngraded:Ljava/util/List;

    invoke-interface {p5, p4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_9a

    .line 2100
    :cond_8e
    invoke-direct/range {v3 .. v8}, Lcom/android/server/wifi/HalDeviceManager;->selectInterfacesToDelete(IILandroid/os/WorkSource;I[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;)Ljava/util/List;

    move-result-object p4

    if-nez p4, :cond_95

    return-object v1

    .line 2108
    :cond_95
    iget-object p5, v0, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->interfacesToBeRemovedFirst:Ljava/util/List;

    invoke-interface {p5, p4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_9a
    :goto_9a
    add-int/lit8 v2, v2, 0x1

    goto :goto_5f

    :cond_9d
    return-object v0
.end method

.method private canCreateTypeComboSupportRequestedCreateTypeCombo([I[I)Z
    .registers 8

    .line 2521
    sget-object p0, Lcom/android/server/wifi/HalDeviceManager;->CREATE_TYPES_BY_PRIORITY:[I

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    if-ge v2, v0, :cond_13

    aget v3, p0, v2

    .line 2522
    aget v4, p1, v3

    aget v3, p2, v3

    if-ge v4, v3, :cond_10

    return v1

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_13
    const/4 p0, 0x1

    return p0
.end method

.method private compareIfaceCreationData(Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;)Z
    .registers 11

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    :cond_4
    const/4 v0, 0x1

    if-nez p2, :cond_8

    return v0

    .line 2134
    :cond_8
    sget-object v1, Lcom/android/server/wifi/HalDeviceManager;->CREATE_TYPES_BY_PRIORITY:[I

    array-length v2, v1

    new-array v2, v2, [I

    .line 2135
    iget-object v3, p1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-boolean v4, v3, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeIdValid:Z

    if-eqz v4, :cond_2b

    iget v3, v3, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeId:I

    iget v4, p1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipModeId:I

    if-eq v3, v4, :cond_2b

    .line 2137
    array-length v3, v1

    move v4, p0

    :goto_1b
    if-ge v4, v3, :cond_45

    aget v5, v1, v4

    .line 2138
    iget-object v6, p1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-object v6, v6, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->ifaces:[[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    aget-object v6, v6, v5

    array-length v6, v6

    aput v6, v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    .line 2141
    :cond_2b
    iget-object v1, p1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->interfacesToBeRemovedFirst:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_31
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_45

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    .line 2142
    iget v3, v3, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->createType:I

    aget v4, v2, v3

    add-int/2addr v4, v0

    aput v4, v2, v3

    goto :goto_31

    .line 2145
    :cond_45
    sget-object v1, Lcom/android/server/wifi/HalDeviceManager;->CREATE_TYPES_BY_PRIORITY:[I

    array-length v3, v1

    new-array v3, v3, [I

    .line 2146
    iget-object v4, p2, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-boolean v5, v4, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeIdValid:Z

    if-eqz v5, :cond_68

    iget v4, v4, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeId:I

    iget v5, p2, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipModeId:I

    if-eq v4, v5, :cond_68

    .line 2148
    array-length v4, v1

    move v5, p0

    :goto_58
    if-ge v5, v4, :cond_82

    aget v6, v1, v5

    .line 2149
    iget-object v7, p2, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-object v7, v7, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->ifaces:[[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    aget-object v7, v7, v6

    array-length v7, v7

    aput v7, v3, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_58

    .line 2152
    :cond_68
    iget-object v1, p2, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->interfacesToBeRemovedFirst:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_82

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    .line 2153
    iget v4, v4, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->createType:I

    aget v5, v3, v4

    add-int/2addr v5, v0

    aput v5, v3, v4

    goto :goto_6e

    .line 2157
    :cond_82
    sget-object v1, Lcom/android/server/wifi/HalDeviceManager;->CREATE_TYPES_BY_PRIORITY:[I

    array-length v4, v1

    move v5, p0

    :goto_86
    if-ge v5, v4, :cond_97

    aget v6, v1, v5

    .line 2158
    aget v7, v2, v6

    aget v6, v3, v6

    if-eq v7, v6, :cond_94

    if-ge v7, v6, :cond_93

    return v0

    :cond_93
    return p0

    :cond_94
    add-int/lit8 v5, v5, 0x1

    goto :goto_86

    .line 2169
    :cond_97
    iget-object p1, p1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->interfacesToBeDowngraded:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    .line 2170
    iget-object p2, p2, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->interfacesToBeDowngraded:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-eq p1, p2, :cond_a8

    if-ge p1, p2, :cond_a8

    return v0

    :cond_a8
    return p0
.end method

.method private convertWifiChipInfoToStaticChipInfos([Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;)[Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;
    .registers 6

    .line 1408
    array-length p0, p1

    new-array p0, p0, [Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    const/4 v0, 0x0

    .line 1409
    :goto_4
    array-length v1, p1

    if-ge v0, v1, :cond_17

    .line 1410
    aget-object v1, p1, v0

    .line 1411
    new-instance v2, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    iget v3, v1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chipId:I

    iget-object v1, v1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->availableModes:Ljava/util/ArrayList;

    invoke-direct {v2, v3, v1}, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;-><init>(ILjava/util/ArrayList;)V

    aput-object v2, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_17
    return-object p0
.end method

.method private createIface(ILjava/util/BitSet;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Ljava/util/List;ZZ)Lcom/android/server/wifi/hal/WifiHal$WifiInterface;
    .registers 20

    .line 1672
    iget-boolean v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mDbg:Z

    if-eqz v1, :cond_2a

    .line 1673
    const-string v1, "HalDevMgr"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "createIface: createIfaceType="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", requiredChipCapabilities="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", requestorWs="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, p5

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2c

    :cond_2a
    move-object/from16 v6, p5

    :goto_2c
    const/4 v1, 0x0

    if-eqz p3, :cond_4a

    if-nez p4, :cond_4a

    .line 1678
    const-string v0, "HalDevMgr"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "createIface: createIfaceType="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "with NonNull destroyedListener but Null handler"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_4a
    if-nez p2, :cond_54

    .line 1683
    const-string v0, "HalDevMgr"

    const-string v2, "createIface received null required chip capabilities"

    invoke-static {v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 1687
    :cond_54
    iget-object v10, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v10

    const/4 v4, 0x0

    .line 1688
    :try_start_58
    invoke-direct {p0, v4}, Lcom/android/server/wifi/HalDeviceManager;->getAllChipInfo(Z)[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    move-result-object v4

    if-nez v4, :cond_6f

    .line 1690
    const-string v2, "HalDevMgr"

    const-string v3, "createIface: no chip info found"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1691
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->stopWifi()V

    .line 1693
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->registerWifiHalEventCallback()Z

    .line 1694
    monitor-exit v10

    return-object v1

    :catchall_6d
    move-exception v0

    goto :goto_96

    .line 1697
    :cond_6f
    invoke-direct {p0, v4}, Lcom/android/server/wifi/HalDeviceManager;->validateInterfaceCacheAndRetrieveRequestorWs([Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;)Z

    move-result v5

    if-nez v5, :cond_84

    .line 1698
    const-string v2, "HalDevMgr"

    const-string v3, "createIface: local cache is invalid!"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1699
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->stopWifi()V

    .line 1701
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->registerWifiHalEventCallback()Z

    .line 1702
    monitor-exit v10

    return-object v1

    :cond_84
    move-object v0, p0

    move v2, p1

    move-object v3, p2

    move-object v5, p4

    move-object/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object v1, v4

    move-object v4, p3

    .line 1705
    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/HalDeviceManager;->createIfaceIfPossible([Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;ILjava/util/BitSet;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Ljava/util/List;ZZ)Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    move-result-object v0

    monitor-exit v10

    return-object v0

    .line 1709
    :goto_96
    monitor-exit v10
    :try_end_97
    .catchall {:try_start_58 .. :try_end_97} :catchall_6d

    throw v0
.end method

.method private createIfaceIfPossible([Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;ILjava/util/BitSet;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Ljava/util/List;ZZ)Lcom/android/server/wifi/hal/WifiHal$WifiInterface;
    .registers 21

    move-object/from16 v1, p6

    .line 1820
    const-string v2, "createIfaceIfPossible: added cacheEntry="

    sget-object v3, Lcom/android/server/wifi/HalDeviceManager;->HAL_IFACE_MAP:Landroid/util/SparseIntArray;

    invoke-virtual {v3, p2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v3

    if-eqz p7, :cond_31

    .line 1829
    invoke-interface/range {p7 .. p7}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_31

    .line 1830
    const-string v4, "HalDevMgr"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Request includes vendor data. ifaceType="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", vendorDataSize="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1831
    invoke-interface/range {p7 .. p7}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1830
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1833
    :cond_31
    iget-object v4, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 1834
    :try_start_34
    invoke-direct {p0, p1, p2, p3, v1}, Lcom/android/server/wifi/HalDeviceManager;->getBestIfaceCreationProposal([Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;ILjava/util/BitSet;Landroid/os/WorkSource;)Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;

    move-result-object v6

    const/4 p1, 0x0

    if-eqz v6, :cond_bc

    move-object v5, p0

    move v7, p2

    move-object/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    .line 1838
    invoke-direct/range {v5 .. v10}, Lcom/android/server/wifi/HalDeviceManager;->executeChipReconfiguration(Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;ILjava/util/List;ZZ)Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    move-result-object p3

    if-nez p3, :cond_5d

    .line 1842
    const-string p3, "HalDevMgr"

    const-string v0, "Teardown Wifi internal state"

    invoke-static {p3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1843
    iget-object p3, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

    invoke-virtual {p3}, Lcom/android/server/wifi/hal/WifiHal;->invalidate()V

    .line 1844
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->teardownInternal()V

    goto :goto_bc

    :catchall_59
    move-exception v0

    move-object p0, v0

    goto/16 :goto_d9

    .line 1846
    :cond_5d
    new-instance p2, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;

    invoke-direct {p2, p0, p1}, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;-><init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager-IA;)V

    .line 1848
    iget-object p1, v6, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-object v6, p1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chip:Lcom/android/server/wifi/hal/WifiChip;

    iput-object v6, p2, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->chip:Lcom/android/server/wifi/hal/WifiChip;

    .line 1849
    iget p1, p1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chipId:I

    iput p1, p2, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->chipId:I

    .line 1850
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/HalDeviceManager;->getName(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->name:Ljava/lang/String;

    .line 1851
    iput v3, p2, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->type:I

    .line 1852
    iget-object p1, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/WifiInjector;->makeWsHelper(Landroid/os/WorkSource;)Lcom/android/server/wifi/util/WorkSourceHelper;

    move-result-object p1

    iput-object p1, p2, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->requestorWsHelper:Lcom/android/server/wifi/util/WorkSourceHelper;

    if-eqz p4, :cond_8c

    .line 1854
    iget-object p1, p2, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->destroyedListeners:Ljava/util/Set;

    new-instance v1, Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListenerProxy;

    iget-object v3, p2, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->name:Ljava/lang/String;

    move-object/from16 v6, p5

    invoke-direct {v1, p0, v3, p4, v6}, Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListenerProxy;-><init>(Lcom/android/server/wifi/HalDeviceManager;Ljava/lang/String;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;)V

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1858
    :cond_8c
    iget-object p1, p0, Lcom/android/server/wifi/HalDeviceManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iput-wide v0, p2, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->creationTime:J

    .line 1860
    iget-boolean p1, p0, Lcom/android/server/wifi/HalDeviceManager;->mDbg:Z

    if-eqz p1, :cond_a9

    const-string p1, "HalDevMgr"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1861
    :cond_a9
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mInterfaceInfoCache:Ljava/util/Map;

    iget-object p1, p2, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->name:Ljava/lang/String;

    iget v0, p2, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->type:I

    .line 1862
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    .line 1861
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1863
    monitor-exit v4

    return-object p3

    .line 1866
    :cond_bc
    :goto_bc
    monitor-exit v4
    :try_end_bd
    .catchall {:try_start_34 .. :try_end_bd} :catchall_59

    .line 1868
    const-string p0, "HalDevMgr"

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "createIfaceIfPossible: Failed to create iface for ifaceType="

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", requestorWs="

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1

    .line 1866
    :goto_d9
    :try_start_d9
    monitor-exit v4
    :try_end_da
    .catchall {:try_start_d9 .. :try_end_da} :catchall_59

    throw p0
.end method

.method private createRttControllerIfPossible()Lcom/android/server/wifi/hal/WifiRttController;
    .registers 8

    .line 2914
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2915
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->isWifiStarted()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_15

    .line 2916
    const-string p0, "HalDevMgr"

    const-string v1, "createRttControllerIfPossible: Wifi is not started"

    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2917
    monitor-exit v0

    return-object v2

    :catchall_13
    move-exception p0

    goto :goto_52

    :cond_15
    const/4 v1, 0x0

    .line 2920
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HalDeviceManager;->getAllChipInfo(Z)[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    move-result-object v3

    if-nez v3, :cond_25

    .line 2922
    const-string p0, "HalDevMgr"

    const-string v1, "createRttControllerIfPossible: no chip info found - most likely chip not up yet"

    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2924
    monitor-exit v0

    return-object v2

    .line 2927
    :cond_25
    array-length v4, v3

    :goto_26
    if-ge v1, v4, :cond_49

    aget-object v5, v3, v1

    .line 2928
    iget-boolean v6, v5, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeIdValid:Z

    if-nez v6, :cond_2f

    goto :goto_46

    .line 2936
    :cond_2f
    iget-object v5, v5, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chip:Lcom/android/server/wifi/hal/WifiChip;

    invoke-virtual {v5}, Lcom/android/server/wifi/hal/WifiChip;->createRttController()Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object v5

    if-eqz v5, :cond_46

    .line 2938
    invoke-virtual {v5}, Lcom/android/server/wifi/hal/WifiRttController;->setup()Z

    move-result v1

    if-nez v1, :cond_3f

    .line 2939
    monitor-exit v0

    return-object v2

    .line 2941
    :cond_3f
    iget-boolean p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mDbg:Z

    invoke-virtual {v5, p0}, Lcom/android/server/wifi/hal/WifiRttController;->enableVerboseLogging(Z)V

    .line 2942
    monitor-exit v0

    return-object v5

    :cond_46
    :goto_46
    add-int/lit8 v1, v1, 0x1

    goto :goto_26

    .line 2945
    :cond_49
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_3 .. :try_end_4a} :catchall_13

    .line 2947
    const-string p0, "HalDevMgr"

    const-string v0, "createRttControllerIfPossible: not available from any of the chips"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 2945
    :goto_52
    :try_start_52
    monitor-exit v0
    :try_end_53
    .catchall {:try_start_52 .. :try_end_53} :catchall_13

    throw p0
.end method

.method private dispatchAllDestroyedListeners()V
    .registers 6

    .line 2740
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2741
    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2742
    :try_start_8
    iget-object v2, p0, Lcom/android/server/wifi/HalDeviceManager;->mInterfaceInfoCache:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;

    .line 2743
    iget-object v4, v3, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->destroyedListeners:Ljava/util/Set;

    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2744
    iget-object v3, v3, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->destroyedListeners:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->clear()V

    goto :goto_12

    :catchall_29
    move-exception p0

    goto :goto_45

    .line 2746
    :cond_2b
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mInterfaceInfoCache:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 2747
    monitor-exit v1
    :try_end_31
    .catchall {:try_start_8 .. :try_end_31} :catchall_29

    .line 2749
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v1, 0x0

    :goto_36
    if-ge v1, p0, :cond_44

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListenerProxy;

    .line 2750
    invoke-virtual {v2}, Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListenerProxy;->action()V

    goto :goto_36

    :cond_44
    return-void

    .line 2747
    :goto_45
    :try_start_45
    monitor-exit v1
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_29

    throw p0
.end method

.method private dispatchDestroyedListeners(Ljava/lang/String;I)V
    .registers 5

    .line 2722
    const-string v0, "dispatchDestroyedListeners: no cache entry for iface(name)="

    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2723
    :try_start_5
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mInterfaceInfoCache:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;

    if-nez p0, :cond_2c

    .line 2725
    const-string p0, "HalDevMgr"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2726
    monitor-exit v1

    return-void

    :catchall_2a
    move-exception p0

    goto :goto_4d

    .line 2728
    :cond_2c
    new-instance p1, Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->destroyedListeners:Ljava/util/Set;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2729
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->destroyedListeners:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 2730
    monitor-exit v1
    :try_end_39
    .catchall {:try_start_5 .. :try_end_39} :catchall_2a

    .line 2731
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 p2, 0x0

    :goto_3e
    if-ge p2, p0, :cond_4c

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 p2, p2, 0x1

    check-cast v0, Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListenerProxy;

    .line 2732
    invoke-virtual {v0}, Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListenerProxy;->action()V

    goto :goto_3e

    :cond_4c
    return-void

    .line 2730
    :goto_4d
    :try_start_4d
    monitor-exit v1
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_2a

    throw p0
.end method

.method private dispatchRttControllerLifecycleOnDestroyed()V
    .registers 2

    .line 2871
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mRttControllerLifecycleCallbacks:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;

    .line 2872
    invoke-virtual {v0}, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;->onRttControllerDestroyed()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private dispatchRttControllerLifecycleOnNew()V
    .registers 4

    .line 2865
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mRttControllerLifecycleCallbacks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;

    .line 2866
    iget-object v2, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;->onNewRttController(Lcom/android/server/wifi/hal/WifiRttController;)V

    goto :goto_6

    :cond_18
    return-void
.end method

.method private downgradeBridgedApIface(Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;)Z
    .registers 5

    .line 2755
    iget-object v0, p1, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/HalDeviceManager;->getName(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 2759
    :cond_a
    iget-object v2, p0, Lcom/android/server/wifi/HalDeviceManager;->mSoftApManagers:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/SoftApManager;

    if-nez v2, :cond_20

    .line 2761
    const-string p0, "Could not find SoftApManager for bridged AP iface "

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "HalDevMgr"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 2764
    :cond_20
    iget-object p1, p1, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->getChip(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Lcom/android/server/wifi/hal/WifiChip;

    move-result-object p0

    if-nez p0, :cond_29

    return v1

    .line 2769
    :cond_29
    invoke-virtual {v2}, Lcom/android/server/wifi/SoftApManager;->getBridgedApDowngradeIfaceInstanceForRemoval()Ljava/lang/String;

    move-result-object p1

    .line 2770
    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiChip;->removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private executeChipReconfiguration(Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;ILjava/util/List;ZZ)Lcom/android/server/wifi/hal/WifiHal$WifiInterface;
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    .line 2542
    const-string v4, "currentModeId="

    const-string v5, "isModeConfigNeeded="

    iget-boolean v6, v0, Lcom/android/server/wifi/HalDeviceManager;->mDbg:Z

    if-eqz v6, :cond_2b

    .line 2543
    const-string v6, "HalDevMgr"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "executeChipReconfiguration: ifaceCreationData="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", createIfaceType="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2546
    :cond_2b
    iget-object v6, v0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 2548
    :try_start_2e
    iget-object v7, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-boolean v8, v7, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeIdValid:Z

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v8, :cond_42

    iget v7, v7, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeId:I

    iget v8, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipModeId:I

    if-eq v7, v8, :cond_3d

    goto :goto_42

    :cond_3d
    move v7, v9

    goto :goto_43

    :catchall_3f
    move-exception v0

    goto/16 :goto_1a7

    :cond_42
    :goto_42
    move v7, v10

    .line 2550
    :goto_43
    iget-boolean v8, v0, Lcom/android/server/wifi/HalDeviceManager;->mDbg:Z

    if-eqz v8, :cond_58

    const-string v8, "HalDevMgr"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2551
    :cond_58
    const-string v5, "HalDevMgr"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget v4, v4, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeId:I

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", requestModeId="

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipModeId:I

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", currentModeIdValid="

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-boolean v4, v4, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeIdValid:Z

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v7, :cond_dd

    .line 2561
    iget-object v7, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-object v7, v7, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->ifaces:[[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    array-length v8, v7

    move v11, v9

    :goto_8d
    if-ge v11, v8, :cond_a2

    aget-object v12, v7, v11

    .line 2562
    array-length v13, v12

    move v14, v9

    :goto_93
    if-ge v14, v13, :cond_9f

    aget-object v15, v12, v14

    .line 2563
    iget-object v15, v15, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    invoke-direct {v0, v15, v9}, Lcom/android/server/wifi/HalDeviceManager;->removeIfaceInternal(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;Z)Z

    add-int/lit8 v14, v14, 0x1

    goto :goto_93

    :cond_9f
    add-int/lit8 v11, v11, 0x1

    goto :goto_8d

    .line 2569
    :cond_a2
    iget-object v7, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-object v7, v7, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chip:Lcom/android/server/wifi/hal/WifiChip;

    iget v8, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipModeId:I

    .line 2570
    invoke-virtual {v7, v8}, Lcom/android/server/wifi/hal/WifiChip;->configureChip(I)Z

    move-result v7

    .line 2571
    iget-boolean v8, v0, Lcom/android/server/wifi/HalDeviceManager;->mIsConcurrencyComboLoadedFromDriver:Z

    if-nez v8, :cond_d2

    .line 2572
    invoke-direct {v0, v10}, Lcom/android/server/wifi/HalDeviceManager;->getAllChipInfo(Z)[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    move-result-object v8

    if-eqz v8, :cond_cb

    .line 2575
    invoke-direct {v0, v8}, Lcom/android/server/wifi/HalDeviceManager;->convertWifiChipInfoToStaticChipInfos([Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;)[Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    move-result-object v8

    iput-object v8, v0, Lcom/android/server/wifi/HalDeviceManager;->mCachedStaticChipInfos:[Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    .line 2576
    invoke-direct {v0, v8}, Lcom/android/server/wifi/HalDeviceManager;->saveStaticChipInfoToStore([Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;)V

    if-eqz v7, :cond_d2

    .line 2579
    const-string v8, "HalDevMgr"

    const-string v9, "Chip info loaded successfully from the HAL"

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2580
    iput-boolean v10, v0, Lcom/android/server/wifi/HalDeviceManager;->mIsConcurrencyComboLoadedFromDriver:Z

    goto :goto_d2

    .line 2583
    :cond_cb
    const-string v8, "HalDevMgr"

    const-string v9, "Could not get current chip info."

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d2
    :goto_d2
    if-nez v7, :cond_129

    .line 2587
    const-string v0, "HalDevMgr"

    const-string v1, "executeChipReconfiguration: configureChip error"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2588
    monitor-exit v6

    return-object v5

    .line 2592
    :cond_dd
    iget-object v7, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->interfacesToBeRemovedFirst:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_e3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    .line 2593
    iget-object v8, v8, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    invoke-direct {v0, v8, v9}, Lcom/android/server/wifi/HalDeviceManager;->removeIfaceInternal(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;Z)Z

    goto :goto_e3

    .line 2597
    :cond_f5
    iget-object v7, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->interfacesToBeDowngraded:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_fb
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_129

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    .line 2598
    iget v9, v8, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->createType:I

    if-ne v9, v4, :cond_fb

    .line 2599
    invoke-direct {v0, v8}, Lcom/android/server/wifi/HalDeviceManager;->downgradeBridgedApIface(Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;)Z

    move-result v9

    if-nez v9, :cond_fb

    .line 2600
    const-string v0, "HalDevMgr"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "executeChipReconfiguration: failed to downgrade bridged AP: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2602
    monitor-exit v6

    return-object v5

    :cond_129
    const/4 v7, 0x4

    if-eqz p5, :cond_14e

    if-ne v2, v7, :cond_136

    .line 2612
    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface;

    const-string v3, "aware0"

    invoke-direct {v1, v3}, Lcom/android/server/wifi/hal/WifiNanIface;-><init>(Ljava/lang/String;)V

    goto :goto_188

    .line 2614
    :cond_136
    const-string v1, "HalDevMgr"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "executeChipReconfiguration: can\'t skip HAL creation oninterface type:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_14c
    move-object v1, v5

    goto :goto_188

    :cond_14e
    if-eqz v2, :cond_180

    if-eq v2, v10, :cond_177

    if-eq v2, v4, :cond_16c

    const/4 v3, 0x3

    if-eq v2, v3, :cond_163

    if-eq v2, v7, :cond_15a

    goto :goto_14c

    .line 2626
    :cond_15a
    iget-object v1, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-object v1, v1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chip:Lcom/android/server/wifi/hal/WifiChip;

    invoke-virtual {v1}, Lcom/android/server/wifi/hal/WifiChip;->createNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object v1

    goto :goto_188

    .line 2625
    :cond_163
    iget-object v1, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-object v1, v1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chip:Lcom/android/server/wifi/hal/WifiChip;

    invoke-virtual {v1}, Lcom/android/server/wifi/hal/WifiChip;->createP2pIface()Lcom/android/server/wifi/hal/WifiP2pIface;

    move-result-object v1

    goto :goto_188

    .line 2621
    :cond_16c
    iget-object v1, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-object v1, v1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chip:Lcom/android/server/wifi/hal/WifiChip;

    move/from16 v4, p4

    invoke-virtual {v1, v3, v4}, Lcom/android/server/wifi/hal/WifiChip;->createBridgedApIface(Ljava/util/List;Z)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object v1

    goto :goto_188

    .line 2623
    :cond_177
    iget-object v1, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-object v1, v1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chip:Lcom/android/server/wifi/hal/WifiChip;

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/hal/WifiChip;->createApIface(Ljava/util/List;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object v1

    goto :goto_188

    .line 2619
    :cond_180
    iget-object v1, v1, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-object v1, v1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chip:Lcom/android/server/wifi/hal/WifiChip;

    invoke-virtual {v1}, Lcom/android/server/wifi/hal/WifiChip;->createStaIface()Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object v1

    .line 2631
    :goto_188
    invoke-direct {v0}, Lcom/android/server/wifi/HalDeviceManager;->updateRttControllerWhenInterfaceChanges()V

    if-nez v1, :cond_1a5

    .line 2634
    const-string v0, "HalDevMgr"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "executeChipReconfiguration: failed to create interface createIfaceType="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2636
    monitor-exit v6

    return-object v5

    .line 2639
    :cond_1a5
    monitor-exit v6

    return-object v1

    .line 2640
    :goto_1a7
    monitor-exit v6
    :try_end_1a8
    .catchall {:try_start_2e .. :try_end_1a8} :catchall_3f

    throw v0
.end method

.method private expandCreateTypeCombo(Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;)[[I
    .registers 14

    .line 1886
    iget-object p0, p1, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;->limits:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x1

    move v1, v0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_23

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;

    .line 1887
    :goto_15
    iget v4, v2, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    if-ge v3, v4, :cond_8

    .line 1888
    iget-object v4, v2, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    mul-int/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 1892
    :cond_23
    sget-object p0, Lcom/android/server/wifi/HalDeviceManager;->CREATE_TYPES_BY_PRIORITY:[I

    array-length p0, p0

    const/4 v2, 0x2

    new-array v2, v2, [I

    aput p0, v2, v0

    aput v1, v2, v3

    sget-object p0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {p0, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[I

    .line 1896
    iget-object p1, p1, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;->limits:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v2, v1

    :cond_3c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;

    move v5, v3

    .line 1897
    :goto_49
    iget v6, v4, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    if-ge v5, v6, :cond_3c

    .line 1898
    iget-object v6, v4, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    div-int/2addr v2, v6

    move v6, v3

    :goto_55
    if-ge v6, v1, :cond_7a

    .line 1900
    aget-object v7, p0, v6

    sget-object v8, Lcom/android/server/wifi/HalDeviceManager;->CONCURRENCY_TYPE_TO_CREATE_TYPE_MAP:Landroid/util/SparseIntArray;

    iget-object v9, v4, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/List;

    div-int v10, v6, v2

    .line 1901
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v11

    rem-int/2addr v10, v11

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 1900
    invoke-virtual {v8, v9}, Landroid/util/SparseIntArray;->get(I)I

    move-result v8

    aget v9, v7, v8

    add-int/2addr v9, v0

    aput v9, v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_55

    :cond_7a
    add-int/lit8 v5, v5, 0x1

    goto :goto_49

    :cond_7d
    return-object p0
.end method

.method private getAllChipInfo(Z)[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;
    .registers 29

    move-object/from16 v0, p0

    .line 1193
    iget-object v1, v0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1194
    :try_start_5
    invoke-direct {v0}, Lcom/android/server/wifi/HalDeviceManager;->isWifiStarted()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_11

    .line 1195
    monitor-exit v1

    return-object v3

    :catchall_e
    move-exception v0

    goto/16 :goto_251

    .line 1199
    :cond_11
    iget-object v2, v0, Lcom/android/server/wifi/HalDeviceManager;->mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

    invoke-virtual {v2}, Lcom/android/server/wifi/hal/WifiHal;->getChipIds()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_1b

    .line 1201
    monitor-exit v1

    return-object v3

    .line 1205
    :cond_1b
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_2a

    .line 1206
    const-string v0, "HalDevMgr"

    const-string v2, "Should have at least 1 chip!"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1207
    monitor-exit v1

    return-object v3

    .line 1210
    :cond_2a
    new-instance v4, Landroid/util/SparseArray;

    invoke-direct {v4}, Landroid/util/SparseArray;-><init>()V

    .line 1211
    invoke-direct {v0}, Lcom/android/server/wifi/HalDeviceManager;->getStaticChipInfos()[Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    move-result-object v5

    array-length v6, v5

    const/4 v8, 0x0

    :goto_35
    if-ge v8, v6, :cond_43

    aget-object v9, v5, v8

    .line 1212
    invoke-virtual {v9}, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;->getChipId()I

    move-result v10

    invoke-virtual {v4, v10, v9}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_35

    .line 1216
    :cond_43
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    .line 1218
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v6, 0x0

    :goto_4e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_24d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    .line 1219
    iget-object v9, v0, Lcom/android/server/wifi/HalDeviceManager;->mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-virtual {v9, v10}, Lcom/android/server/wifi/hal/WifiHal;->getChip(I)Lcom/android/server/wifi/hal/WifiChip;

    move-result-object v9

    if-nez v9, :cond_68

    .line 1221
    monitor-exit v1

    return-object v3

    .line 1224
    :cond_68
    invoke-virtual {v9}, Lcom/android/server/wifi/hal/WifiChip;->getMode()Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object v10

    .line 1225
    invoke-virtual {v10}, Lcom/android/server/wifi/hal/WifiChip$Response;->getStatusCode()I

    move-result v11

    if-eqz v11, :cond_7b

    .line 1226
    invoke-virtual {v10}, Lcom/android/server/wifi/hal/WifiChip$Response;->getStatusCode()I

    move-result v11

    const/4 v12, 0x5

    if-eq v11, v12, :cond_7b

    .line 1227
    monitor-exit v1

    return-object v3

    .line 1230
    :cond_7b
    invoke-direct {v0, v9}, Lcom/android/server/wifi/HalDeviceManager;->getChipCapabilities(Lcom/android/server/wifi/hal/WifiChip;)Ljava/util/BitSet;

    move-result-object v11

    .line 1232
    invoke-virtual {v9}, Lcom/android/server/wifi/hal/WifiChip;->getStaIfaceNames()Ljava/util/List;

    move-result-object v12

    if-nez v12, :cond_87

    .line 1234
    monitor-exit v1

    return-object v3

    .line 1238
    :cond_87
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v13

    new-array v13, v13, [Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    .line 1239
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const/4 v14, 0x0

    :goto_92
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_bc

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 1240
    invoke-virtual {v9, v15}, Lcom/android/server/wifi/hal/WifiChip;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object v7

    if-nez v7, :cond_a6

    .line 1242
    monitor-exit v1

    return-object v3

    :cond_a6
    move-object/from16 v17, v2

    .line 1244
    new-instance v2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    invoke-direct {v2, v0, v3}, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;-><init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager-IA;)V

    .line 1245
    iput-object v15, v2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->name:Ljava/lang/String;

    .line 1246
    iput-object v7, v2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    const/4 v7, 0x0

    .line 1247
    iput v7, v2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->createType:I

    add-int/lit8 v7, v14, 0x1

    .line 1248
    aput-object v2, v13, v14

    move v14, v7

    move-object/from16 v2, v17

    goto :goto_92

    :cond_bc
    move-object/from16 v17, v2

    .line 1252
    invoke-virtual {v9}, Lcom/android/server/wifi/hal/WifiChip;->getApIfaceNames()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_c6

    .line 1254
    monitor-exit v1

    return-object v3

    .line 1257
    :cond_c6
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    new-array v12, v7, [Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    .line 1258
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v14, 0x0

    :goto_d1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    move-object/from16 v18, v3

    if-eqz v15, :cond_104

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 1259
    invoke-virtual {v9, v15}, Lcom/android/server/wifi/hal/WifiChip;->getApIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object v3

    if-nez v3, :cond_e7

    .line 1261
    monitor-exit v1

    return-object v18

    :cond_e7
    move-object/from16 v20, v2

    .line 1263
    new-instance v2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    move-object/from16 v21, v5

    move-object/from16 v5, v18

    invoke-direct {v2, v0, v5}, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;-><init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager-IA;)V

    .line 1264
    iput-object v15, v2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->name:Ljava/lang/String;

    .line 1265
    iput-object v3, v2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    const/4 v3, 0x1

    .line 1266
    iput v3, v2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->createType:I

    add-int/lit8 v3, v14, 0x1

    .line 1267
    aput-object v2, v12, v14

    move v14, v3

    move-object/from16 v2, v20

    move-object/from16 v5, v21

    const/4 v3, 0x0

    goto :goto_d1

    :cond_104
    move-object/from16 v21, v5

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_108
    const/4 v5, 0x2

    if-ge v2, v7, :cond_12a

    .line 1271
    aget-object v14, v12, v2

    .line 1272
    iget-object v15, v14, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    check-cast v15, Lcom/android/server/wifi/hal/WifiApIface;

    .line 1273
    invoke-virtual {v15}, Lcom/android/server/wifi/hal/WifiApIface;->getBridgedInstances()Ljava/util/List;

    move-result-object v15

    if-eqz v15, :cond_125

    .line 1276
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    move/from16 v20, v2

    const/4 v2, 0x1

    if-le v15, v2, :cond_127

    .line 1277
    iput v5, v14, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->createType:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_127

    :cond_125
    move/from16 v20, v2

    :cond_127
    :goto_127
    add-int/lit8 v2, v20, 0x1

    goto :goto_108

    :cond_12a
    sub-int v2, v7, v3

    .line 1282
    new-array v2, v2, [Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    .line 1283
    new-array v3, v3, [Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v20, 0x0

    :goto_134
    if-ge v14, v7, :cond_155

    .line 1286
    aget-object v5, v12, v14

    move-object/from16 v23, v2

    .line 1287
    iget v2, v5, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->createType:I

    move-object/from16 v24, v3

    const/4 v3, 0x2

    if-ne v2, v3, :cond_148

    add-int/lit8 v2, v20, 0x1

    .line 1288
    aput-object v5, v24, v20

    move/from16 v20, v2

    goto :goto_14d

    :cond_148
    add-int/lit8 v2, v15, 0x1

    .line 1290
    aput-object v5, v23, v15

    move v15, v2

    :goto_14d
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, v23

    move-object/from16 v3, v24

    const/4 v5, 0x2

    goto :goto_134

    :cond_155
    move-object/from16 v23, v2

    move-object/from16 v24, v3

    .line 1295
    invoke-virtual {v9}, Lcom/android/server/wifi/hal/WifiChip;->getP2pIfaceNames()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_163

    .line 1297
    monitor-exit v1

    const/16 v18, 0x0

    return-object v18

    .line 1300
    :cond_163
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    .line 1301
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v7, 0x0

    :goto_16e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_196

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1302
    invoke-virtual {v9, v5}, Lcom/android/server/wifi/hal/WifiChip;->getP2pIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;

    move-result-object v14

    if-nez v14, :cond_183

    .line 1304
    monitor-exit v1

    const/4 v15, 0x0

    return-object v15

    :cond_183
    const/4 v15, 0x0

    .line 1306
    new-instance v12, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    invoke-direct {v12, v0, v15}, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;-><init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager-IA;)V

    .line 1307
    iput-object v5, v12, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->name:Ljava/lang/String;

    .line 1308
    iput-object v14, v12, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    const/4 v5, 0x3

    .line 1309
    iput v5, v12, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->createType:I

    add-int/lit8 v5, v7, 0x1

    .line 1310
    aput-object v12, v3, v7

    move v7, v5

    goto :goto_16e

    .line 1314
    :cond_196
    invoke-virtual {v9}, Lcom/android/server/wifi/hal/WifiChip;->getNanIfaceNames()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_1a0

    .line 1316
    monitor-exit v1

    const/16 v18, 0x0

    return-object v18

    .line 1319
    :cond_1a0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    .line 1320
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v7, 0x0

    :goto_1ab
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1d8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 1321
    invoke-virtual {v9, v12}, Lcom/android/server/wifi/hal/WifiChip;->getNanIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object v15

    if-nez v15, :cond_1c1

    .line 1323
    monitor-exit v1

    const/16 v18, 0x0

    return-object v18

    :cond_1c1
    move-object/from16 v26, v2

    const/4 v14, 0x0

    .line 1325
    new-instance v2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    invoke-direct {v2, v0, v14}, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;-><init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager-IA;)V

    .line 1326
    iput-object v12, v2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->name:Ljava/lang/String;

    .line 1327
    iput-object v15, v2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    const/4 v12, 0x4

    .line 1328
    iput v12, v2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->createType:I

    add-int/lit8 v12, v7, 0x1

    .line 1329
    aput-object v2, v5, v7

    move v7, v12

    move-object/from16 v2, v26

    goto :goto_1ab

    .line 1332
    :cond_1d8
    new-instance v2, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    const/4 v14, 0x0

    invoke-direct {v2, v0, v14}, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;-><init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager-IA;)V

    add-int/lit8 v7, v6, 0x1

    .line 1333
    aput-object v2, v21, v6

    .line 1335
    iput-object v9, v2, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chip:Lcom/android/server/wifi/hal/WifiChip;

    .line 1336
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iput v6, v2, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chipId:I

    .line 1337
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    if-nez p1, :cond_202

    if-nez v6, :cond_1f9

    goto :goto_202

    .line 1345
    :cond_1f9
    invoke-virtual {v6}, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;->getAvailableModes()Ljava/util/ArrayList;

    move-result-object v6

    iput-object v6, v2, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->availableModes:Ljava/util/ArrayList;

    const/16 v18, 0x0

    goto :goto_215

    .line 1339
    :cond_202
    :goto_202
    invoke-virtual {v9}, Lcom/android/server/wifi/hal/WifiChip;->getAvailableModes()Ljava/util/List;

    move-result-object v6

    if-nez v6, :cond_20c

    .line 1341
    monitor-exit v1

    const/16 v18, 0x0

    return-object v18

    :cond_20c
    const/16 v18, 0x0

    .line 1343
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v8, v2, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->availableModes:Ljava/util/ArrayList;

    .line 1348
    :goto_215
    invoke-virtual {v10}, Lcom/android/server/wifi/hal/WifiChip$Response;->getStatusCode()I

    move-result v6

    if-nez v6, :cond_21d

    const/4 v6, 0x1

    goto :goto_21e

    :cond_21d
    const/4 v6, 0x0

    :goto_21e
    iput-boolean v6, v2, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeIdValid:Z

    .line 1349
    invoke-virtual {v10}, Lcom/android/server/wifi/hal/WifiChip$Response;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iput v6, v2, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeId:I

    .line 1350
    iput-object v11, v2, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chipCapabilities:Ljava/util/BitSet;

    .line 1351
    iget-object v2, v2, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->ifaces:[[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    const/16 v16, 0x0

    aput-object v13, v2, v16

    const/16 v19, 0x1

    .line 1352
    aput-object v23, v2, v19

    const/16 v22, 0x2

    .line 1353
    aput-object v24, v2, v22

    const/16 v20, 0x3

    .line 1354
    aput-object v3, v2, v20

    const/16 v25, 0x4

    .line 1355
    aput-object v5, v2, v25

    move v6, v7

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v5, v21

    goto/16 :goto_4e

    :cond_24d
    move-object/from16 v21, v5

    .line 1357
    monitor-exit v1

    return-object v21

    .line 1358
    :goto_251
    monitor-exit v1
    :try_end_252
    .catchall {:try_start_5 .. :try_end_252} :catchall_e

    throw v0
.end method

.method private getAllChipInfoCached()[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;
    .registers 2

    .line 1177
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mCachedWifiChipInfos:[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    if-nez v0, :cond_b

    const/4 v0, 0x0

    .line 1178
    invoke-direct {p0, v0}, Lcom/android/server/wifi/HalDeviceManager;->getAllChipInfo(Z)[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mCachedWifiChipInfos:[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    .line 1180
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mCachedWifiChipInfos:[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    return-object p0
.end method

.method private getBestIfaceCreationProposal([Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;ILjava/util/BitSet;Landroid/os/WorkSource;)Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    .line 1734
    sget-object v1, Lcom/android/server/wifi/HalDeviceManager;->HAL_IFACE_MAP:Landroid/util/SparseIntArray;

    move/from16 v4, p2

    invoke-virtual {v1, v4}, Landroid/util/SparseIntArray;->get(I)I

    .line 1742
    iget-object v7, v0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v7

    .line 1744
    :try_start_e
    array-length v8, v6

    const/4 v1, 0x0

    const/4 v10, 0x0

    :goto_11
    if-ge v10, v8, :cond_90

    move-object v2, v1

    aget-object v1, v6, v10

    .line 1745
    iget-object v3, v1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chipCapabilities:Ljava/util/BitSet;

    move-object/from16 v11, p3

    invoke-static {v3, v11}, Lcom/android/server/wifi/HalDeviceManager;->areChipCapabilitiesSupported(Ljava/util/BitSet;Ljava/util/BitSet;)Z

    move-result v3

    if-nez v3, :cond_25

    move-object v1, v2

    :goto_21
    move/from16 v17, v8

    goto/16 :goto_89

    .line 1750
    :cond_25
    iget-object v3, v1, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->availableModes:Ljava/util/ArrayList;

    .line 1751
    invoke-direct {v0, v3}, Lcom/android/server/wifi/HalDeviceManager;->getExpandedCreateTypeCombosPerChipModeId(Ljava/util/ArrayList;)Landroid/util/SparseArray;

    move-result-object v12

    const/4 v13, 0x0

    .line 1752
    :goto_2c
    invoke-virtual {v12}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v13, v3, :cond_86

    move-object v3, v2

    .line 1753
    invoke-virtual {v12, v13}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 1755
    invoke-virtual {v12, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_41
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7e

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v15, v5

    check-cast v15, [[I

    .line 1756
    array-length v5, v15

    const/4 v9, 0x0

    :goto_50
    if-ge v9, v5, :cond_76

    move-object/from16 v16, v3

    aget-object v3, v15, v9

    move/from16 v17, v8

    move-object/from16 v8, v16

    move/from16 v16, v5

    move-object/from16 v5, p4

    .line 1757
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/HalDeviceManager;->canCreateTypeComboSupportRequest(Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;I[IILandroid/os/WorkSource;)Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;

    move-result-object v3

    .line 1760
    invoke-direct {v0, v3, v8}, Lcom/android/server/wifi/HalDeviceManager;->compareIfaceCreationData(Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;)Z

    move-result v4

    if-eqz v4, :cond_69

    goto :goto_6a

    :cond_69
    move-object v3, v8

    :goto_6a
    add-int/lit8 v9, v9, 0x1

    move/from16 v4, p2

    move/from16 v5, v16

    move/from16 v8, v17

    goto :goto_50

    :catchall_73
    move-exception v0

    goto/16 :goto_103

    :cond_76
    move/from16 v17, v8

    move-object v8, v3

    move/from16 v4, p2

    move/from16 v8, v17

    goto :goto_41

    :cond_7e
    move/from16 v17, v8

    add-int/lit8 v13, v13, 0x1

    move/from16 v4, p2

    move-object v2, v3

    goto :goto_2c

    :cond_86
    move-object v3, v2

    move-object v1, v3

    goto :goto_21

    :goto_89
    add-int/lit8 v10, v10, 0x1

    move/from16 v4, p2

    move/from16 v8, v17

    goto :goto_11

    :cond_90
    move-object v2, v1

    if-nez v2, :cond_101

    .line 1770
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1771
    array-length v1, v6

    const/4 v3, 0x0

    :goto_9a
    if-ge v3, v1, :cond_df

    aget-object v4, v6, v3

    .line 1772
    sget-object v5, Lcom/android/server/wifi/HalDeviceManager;->CREATE_TYPES_BY_PRIORITY:[I

    array-length v8, v5

    const/4 v9, 0x0

    :goto_a2
    if-ge v9, v8, :cond_dc

    aget v10, v5, v9

    .line 1773
    iget-object v11, v4, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->ifaces:[[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    aget-object v10, v11, v10

    .line 1774
    array-length v11, v10

    const/4 v12, 0x0

    :goto_ac
    if-ge v12, v11, :cond_d9

    aget-object v13, v10, v12

    if-eqz v13, :cond_d6

    .line 1776
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "name="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v13, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->name:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " type="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v13, v13, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->createType:I

    .line 1780
    invoke-static {v13}, Lcom/android/server/wifi/HalDeviceManager;->getIfaceTypeToString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 1776
    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d6
    add-int/lit8 v12, v12, 0x1

    goto :goto_ac

    :cond_d9
    add-int/lit8 v9, v9, 0x1

    goto :goto_a2

    :cond_dc
    add-int/lit8 v3, v3, 0x1

    goto :goto_9a

    .line 1785
    :cond_df
    const-string v1, "HalDevMgr"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "bestIfaceCreationProposal is null, requestIface="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1789
    invoke-static/range {p2 .. p2}, Lcom/android/server/wifi/HalDeviceManager;->getIfaceTypeToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", existingIface="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1785
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1793
    :cond_101
    monitor-exit v7

    return-object v2

    .line 1794
    :goto_103
    monitor-exit v7
    :try_end_104
    .catchall {:try_start_e .. :try_end_104} :catchall_73

    throw v0
.end method

.method private getCachedSupportedBandCombinations(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/util/Set;
    .registers 5

    .line 526
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->getChipInfo(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 529
    :cond_8
    iget-object v2, v0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->bandCombinations:Ljava/util/Set;

    if-nez v2, :cond_48

    .line 530
    iget-object v2, v0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->radioCombinations:Ljava/util/List;

    if-nez v2, :cond_1d

    .line 531
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->getChip(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Lcom/android/server/wifi/hal/WifiChip;

    move-result-object p1

    if-nez p1, :cond_17

    return-object v1

    .line 533
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->getChipSupportedRadioCombinations(Lcom/android/server/wifi/hal/WifiChip;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->radioCombinations:Ljava/util/List;

    .line 535
    :cond_1d
    iget-object p1, v0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->radioCombinations:Ljava/util/List;

    invoke-static {p1}, Lcom/android/server/wifi/HalDeviceManager;->getChipSupportedBandCombinations(Ljava/util/List;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, v0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->bandCombinations:Ljava/util/Set;

    .line 536
    iget-boolean p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mDbg:Z

    if-eqz p0, :cond_48

    .line 537
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "radioCombinations="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, v0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->radioCombinations:Ljava/util/List;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " bandCombinations="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->bandCombinations:Ljava/util/Set;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "HalDevMgr"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 541
    :cond_48
    iget-object p0, v0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->bandCombinations:Ljava/util/Set;

    return-object p0
.end method

.method private getChipCapabilities(Lcom/android/server/wifi/hal/WifiChip;)Ljava/util/BitSet;
    .registers 2

    if-nez p1, :cond_8

    .line 2993
    new-instance p0, Ljava/util/BitSet;

    invoke-direct {p0}, Ljava/util/BitSet;-><init>()V

    return-object p0

    .line 2995
    :cond_8
    invoke-virtual {p1}, Lcom/android/server/wifi/hal/WifiChip;->getCapabilitiesBeforeIfacesExist()Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    .line 2996
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->getStatusCode()I

    move-result p1

    if-nez p1, :cond_19

    .line 2997
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/BitSet;

    return-object p0

    .line 2998
    :cond_19
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->getStatusCode()I

    move-result p0

    const/16 p1, 0xa

    if-eq p0, p1, :cond_24

    .line 3001
    sget-object p0, Lcom/android/server/wifi/HalDeviceManager;->CHIP_CAPABILITY_UNINITIALIZED:Ljava/util/BitSet;

    return-object p0

    .line 3003
    :cond_24
    new-instance p0, Ljava/util/BitSet;

    invoke-direct {p0}, Ljava/util/BitSet;-><init>()V

    return-object p0
.end method

.method private getChipInfo(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;
    .registers 9

    .line 497
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 498
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->getInterfaceCacheEntry(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_e

    .line 499
    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception p0

    goto :goto_29

    .line 501
    :cond_e
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->getAllChipInfoCached()[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    move-result-object p0

    if-nez p0, :cond_16

    .line 502
    monitor-exit v0

    return-object v1

    .line 504
    :cond_16
    array-length v2, p0

    const/4 v3, 0x0

    :goto_18
    if-ge v3, v2, :cond_27

    aget-object v4, p0, v3

    .line 505
    iget v5, v4, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chipId:I

    iget v6, p1, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->chipId:I

    if-ne v5, v6, :cond_24

    .line 506
    monitor-exit v0

    return-object v4

    :cond_24
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    .line 509
    :cond_27
    monitor-exit v0

    return-object v1

    .line 510
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_c

    throw p0
.end method

.method private static getChipSupportedBandCombinations(Ljava/util/List;)Ljava/util/Set;
    .registers 5

    .line 2970
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    if-nez p0, :cond_8

    goto :goto_44

    .line 2973
    :cond_8
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/hal/WifiChip$WifiRadioCombination;

    .line 2975
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2976
    iget-object v1, v1, Lcom/android/server/wifi/hal/WifiChip$WifiRadioCombination;->radioConfigurations:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;

    .line 2977
    iget v3, v3, Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;->bandInfo:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_23

    .line 2980
    :cond_39
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 2981
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_44
    :goto_44
    return-object v0
.end method

.method private getChipSupportedRadioCombinations(Lcom/android/server/wifi/hal/WifiChip;)Ljava/util/List;
    .registers 2

    .line 3017
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter p0

    if-nez p1, :cond_a

    const/4 p1, 0x0

    .line 3018
    :try_start_6
    monitor-exit p0

    return-object p1

    :catchall_8
    move-exception p1

    goto :goto_10

    .line 3019
    :cond_a
    invoke-virtual {p1}, Lcom/android/server/wifi/hal/WifiChip;->getSupportedRadioCombinations()Ljava/util/List;

    move-result-object p1

    monitor-exit p0

    return-object p1

    .line 3020
    :goto_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_8

    throw p1
.end method

.method private getExpandedCreateTypeCombosPerChipModeId(Ljava/util/ArrayList;)Landroid/util/SparseArray;
    .registers 9

    .line 1803
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 1804
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_39

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/android/server/wifi/hal/WifiChip$ChipMode;

    .line 1805
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1807
    iget-object v5, v3, Lcom/android/server/wifi/hal/WifiChip$ChipMode;->availableCombinations:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_33

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;

    .line 1808
    invoke-direct {p0, v6}, Lcom/android/server/wifi/HalDeviceManager;->expandCreateTypeCombo(Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;)[[I

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    .line 1810
    :cond_33
    iget v3, v3, Lcom/android/server/wifi/hal/WifiChip$ChipMode;->id:I

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_a

    :cond_39
    return-object v0
.end method

.method private static getIfaceTypeToString(I)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_29

    const/4 v0, 0x1

    if-eq p0, v0, :cond_26

    const/4 v0, 0x2

    if-eq p0, v0, :cond_23

    const/4 v0, 0x3

    if-eq p0, v0, :cond_20

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1d

    .line 1133
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UNKNOWN "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1131
    :cond_1d
    const-string p0, "NAN"

    return-object p0

    .line 1129
    :cond_20
    const-string p0, "P2P"

    return-object p0

    .line 1127
    :cond_23
    const-string p0, "AP_BRIDGE"

    return-object p0

    .line 1125
    :cond_26
    const-string p0, "AP"

    return-object p0

    .line 1123
    :cond_29
    const-string p0, "STA"

    return-object p0
.end method

.method private getIfacesToDestroyForRequest(IZLjava/util/BitSet;Landroid/os/WorkSource;)Ljava/util/List;
    .registers 11

    .line 893
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 894
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/hal/WifiHal;->isInitializationComplete()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_18

    .line 895
    const-string p0, "HalDevMgr"

    const-string p1, "getIfacesToDestroyForRequest: Wifi Hal is not available"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 896
    monitor-exit v0

    return-object v2

    :catchall_15
    move-exception p0

    goto/16 :goto_99

    :cond_18
    const/4 v1, 0x0

    .line 898
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HalDeviceManager;->getAllChipInfo(Z)[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    move-result-object v3

    if-nez v3, :cond_2b

    .line 900
    const-string p1, "HalDevMgr"

    const-string p2, "getIfacesToDestroyForRequest: no chip info found"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 901
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->stopWifi()V

    .line 902
    monitor-exit v0

    return-object v2

    .line 905
    :cond_2b
    invoke-direct {p0, v3}, Lcom/android/server/wifi/HalDeviceManager;->validateInterfaceCacheAndRetrieveRequestorWs([Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;)Z

    move-result v4

    if-nez v4, :cond_3d

    .line 906
    const-string p1, "HalDevMgr"

    const-string p2, "getIfacesToDestroyForRequest: local cache is invalid!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 907
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->stopWifi()V

    .line 908
    monitor-exit v0

    return-object v2

    :cond_3d
    if-nez p2, :cond_53

    .line 912
    array-length p2, v3

    move v4, v1

    :goto_41
    if-ge v4, p2, :cond_53

    aget-object v5, v3, v4

    .line 913
    iget-object v5, v5, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->ifaces:[[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    aget-object v5, v5, p1

    array-length v5, v5

    if-eqz v5, :cond_50

    .line 914
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    monitor-exit v0

    return-object p0

    :cond_50
    add-int/lit8 v4, v4, 0x1

    goto :goto_41

    .line 919
    :cond_53
    invoke-direct {p0, v3, p1, p3, p4}, Lcom/android/server/wifi/HalDeviceManager;->getBestIfaceCreationProposal([Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;ILjava/util/BitSet;Landroid/os/WorkSource;)Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;

    move-result-object p0

    .line 921
    monitor-exit v0
    :try_end_58
    .catchall {:try_start_3 .. :try_end_58} :catchall_15

    if-nez p0, :cond_5b

    return-object v2

    .line 927
    :cond_5b
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 928
    iget-object p2, p0, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-boolean p3, p2, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeIdValid:Z

    if-eqz p3, :cond_6f

    iget p2, p2, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->currentModeId:I

    iget p3, p0, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipModeId:I

    if-eq p2, p3, :cond_6d

    goto :goto_6f

    :cond_6d
    move p2, v1

    goto :goto_70

    :cond_6f
    :goto_6f
    const/4 p2, 0x1

    :goto_70
    if-nez p2, :cond_7d

    .line 930
    iget-object p3, p0, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->interfacesToBeRemovedFirst:Ljava/util/List;

    if-eqz p3, :cond_92

    .line 931
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_7d

    goto :goto_92

    :cond_7d
    if-eqz p2, :cond_93

    .line 942
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->chipInfo:Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->ifaces:[[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    array-length p2, p0

    :goto_84
    if-ge v1, p2, :cond_92

    aget-object p3, p0, v1

    .line 943
    invoke-static {p3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p1, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_84

    :cond_92
    :goto_92
    return-object p1

    .line 946
    :cond_93
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$IfaceCreationData;->interfacesToBeRemovedFirst:Ljava/util/List;

    invoke-interface {p1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p1

    .line 921
    :goto_99
    :try_start_99
    monitor-exit v0
    :try_end_9a
    .catchall {:try_start_99 .. :try_end_9a} :catchall_15

    throw p0
.end method

.method private getInterfaceCacheEntry(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;
    .registers 5

    .line 467
    const-string v0, "getInterfaceCacheEntry: no entry for iface(name)="

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->getName(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/lang/String;

    move-result-object v1

    .line 468
    invoke-static {p1}, Lcom/android/server/wifi/HalDeviceManager;->getType(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)I

    move-result p1

    .line 471
    iget-object v2, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 472
    :try_start_d
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mInterfaceInfoCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;

    if-nez p0, :cond_35

    .line 474
    const-string p0, "HalDevMgr"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 475
    monitor-exit v2

    return-object p0

    :catchall_33
    move-exception p0

    goto :goto_37

    .line 478
    :cond_35
    monitor-exit v2

    return-object p0

    .line 479
    :goto_37
    monitor-exit v2
    :try_end_38
    .catchall {:try_start_d .. :try_end_38} :catchall_33

    throw p0
.end method

.method private getStaticChipInfos()[Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;
    .registers 2

    .line 1366
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mCachedStaticChipInfos:[Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    if-nez v0, :cond_a

    .line 1367
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->loadStaticChipInfoFromStore()[Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mCachedStaticChipInfos:[Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    .line 1369
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mCachedStaticChipInfos:[Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    return-object p0
.end method

.method private getSupportedIfaceTypesInternal(Lcom/android/server/wifi/hal/WifiChip;)Ljava/util/Set;
    .registers 16

    .line 1633
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1635
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->getAllChipInfoCached()[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    move-result-object p0

    if-nez p0, :cond_13

    .line 1637
    const-string p0, "HalDevMgr"

    const-string p1, "getSupportedIfaceTypesInternal: no chip info found"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_13
    const/4 v1, 0x0

    if-eqz p1, :cond_1f

    .line 1643
    invoke-virtual {p1}, Lcom/android/server/wifi/hal/WifiChip;->getId()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_20

    goto/16 :goto_8f

    :cond_1f
    move v2, v1

    .line 1649
    :cond_20
    array-length v3, p0

    move v4, v1

    :goto_22
    if-ge v4, v3, :cond_8f

    aget-object v5, p0, v4

    if-eqz p1, :cond_2d

    .line 1650
    iget v6, v5, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chipId:I

    if-eq v6, v2, :cond_2d

    goto :goto_8c

    .line 1654
    :cond_2d
    iget-object v5, v5, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->availableModes:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    move v7, v1

    :cond_34
    if-ge v7, v6, :cond_8c

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Lcom/android/server/wifi/hal/WifiChip$ChipMode;

    .line 1655
    iget-object v8, v8, Lcom/android/server/wifi/hal/WifiChip$ChipMode;->availableCombinations:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_44
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_34

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;

    .line 1656
    iget-object v9, v9, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;->limits:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_56
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_44

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;

    .line 1657
    iget-object v10, v10, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_68
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_56

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 1658
    sget-object v12, Lcom/android/server/wifi/HalDeviceManager;->HAL_IFACE_MAP:Landroid/util/SparseIntArray;

    sget-object v13, Lcom/android/server/wifi/HalDeviceManager;->CONCURRENCY_TYPE_TO_CREATE_TYPE_MAP:Landroid/util/SparseIntArray;

    .line 1659
    invoke-virtual {v13, v11}, Landroid/util/SparseIntArray;->get(I)I

    move-result v11

    .line 1658
    invoke-virtual {v12, v11}, Landroid/util/SparseIntArray;->get(I)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v0, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_68

    :cond_8c
    :goto_8c
    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    :cond_8f
    :goto_8f
    return-object v0
.end method

.method protected static getType(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)I
    .registers 2

    .line 2956
    instance-of v0, p0, Lcom/android/server/wifi/hal/WifiStaIface;

    if-eqz v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 2958
    :cond_6
    instance-of v0, p0, Lcom/android/server/wifi/hal/WifiApIface;

    if-eqz v0, :cond_c

    const/4 p0, 0x1

    return p0

    .line 2960
    :cond_c
    instance-of v0, p0, Lcom/android/server/wifi/hal/WifiP2pIface;

    if-eqz v0, :cond_12

    const/4 p0, 0x2

    return p0

    .line 2962
    :cond_12
    instance-of p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;

    if-eqz p0, :cond_18

    const/4 p0, 0x3

    return p0

    :cond_18
    const/4 p0, -0x1

    return p0
.end method

.method private initializeInternal()V
    .registers 2

    .line 1117
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mIWifiDeathRecipient:Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/hal/WifiHal;->initialize(Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;)V

    return-void
.end method

.method private isD2dAllowedWhenInfraStaDisabled()Z
    .registers 3

    .line 2181
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->D2D_ALLOWED_WHEN_INFRA_STA_DISABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 2182
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiGlobals()Lcom/android/server/wifi/WifiGlobals;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->isD2dSupportedWhenInfraStaDisabled()Z

    move-result p0

    if-eqz p0, :cond_22

    const/4 p0, 0x1

    return p0

    :cond_22
    const/4 p0, 0x0

    return p0
.end method

.method private isDisconnectedP2p(Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;)Z
    .registers 9

    .line 2343
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x7f050000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 2345
    iget v1, p1, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->createType:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_58

    iget-boolean v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mIsP2pConnected:Z

    if-nez v1, :cond_58

    if-ltz v0, :cond_58

    .line 2348
    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mInterfaceInfoCache:Ljava/util/Map;

    iget-object v2, p1, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    .line 2349
    invoke-static {p1}, Lcom/android/server/wifi/HalDeviceManager;->getType(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    .line 2348
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;

    if-eqz p1, :cond_58

    .line 2350
    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iget-wide v3, p1, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->creationTime:J

    int-to-long v5, v0

    add-long/2addr v3, v5

    cmp-long v0, v1, v3

    if-ltz v0, :cond_58

    .line 2352
    iget-boolean p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mDbg:Z

    if-eqz p0, :cond_56

    .line 2353
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Allowed to delete disconnected P2P iface: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "HalDevMgr"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_56
    const/4 p0, 0x1

    return p0

    :cond_58
    const/4 p0, 0x0

    return p0
.end method

.method private isRequestorAllowedToUseApNanConcurrency(Landroid/os/WorkSource;)Z
    .registers 6

    .line 1947
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f01001a

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    if-eqz p0, :cond_2f

    .line 1949
    array-length v1, p0

    if-nez v1, :cond_14

    goto :goto_2f

    .line 1953
    :cond_14
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x0

    move v2, v1

    .line 1954
    :goto_1a
    invoke-virtual {p1}, Landroid/os/WorkSource;->size()I

    move-result v3

    if-ge v2, v3, :cond_2e

    .line 1955
    invoke-virtual {p1, v2}, Landroid/os/WorkSource;->getPackageName(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    return v0

    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_2e
    return v1

    :cond_2f
    :goto_2f
    return v0
.end method

.method private isRequestorAllowedToUseP2pNanConcurrency(Landroid/os/WorkSource;)Z
    .registers 6

    .line 1931
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f010015

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    if-eqz p0, :cond_2f

    .line 1933
    array-length v1, p0

    if-nez v1, :cond_14

    goto :goto_2f

    .line 1937
    :cond_14
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x0

    move v2, v1

    .line 1938
    :goto_1a
    invoke-virtual {p1}, Landroid/os/WorkSource;->size()I

    move-result v3

    if-ge v2, v3, :cond_2e

    .line 1939
    invoke-virtual {p1, v2}, Landroid/os/WorkSource;->getPackageName(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    return v0

    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_2e
    return v1

    :cond_2f
    :goto_2f
    return v0
.end method

.method private isWifiStarted()Z
    .registers 2

    .line 1509
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1510
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiHal;->isStarted()Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_b
    move-exception p0

    .line 1511
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method private loadStaticChipInfoFromStore()[Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;
    .registers 5

    const/4 v0, 0x0

    .line 1386
    new-array v1, v0, [Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    .line 1387
    iget-object v2, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v2

    sget-object v3, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_STATIC_CHIP_INFO:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1388
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_18

    return-object v1

    .line 1392
    :cond_18
    :try_start_18
    new-instance v1, Lorg/json/JSONArray;

    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 1393
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object p0

    invoke-virtual {p0, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1394
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p0

    new-array p0, p0, [Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    move v2, v0

    .line 1395
    :goto_30
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_45

    .line 1396
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/wifi/HalDeviceManagerUtil;->jsonToStaticChipInfo(Lorg/json/JSONObject;)Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    move-result-object v3

    aput-object v3, p0, v2
    :try_end_40
    .catch Lorg/json/JSONException; {:try_start_18 .. :try_end_40} :catch_43

    add-int/lit8 v2, v2, 0x1

    goto :goto_30

    :catch_43
    move-exception p0

    goto :goto_46

    :cond_45
    return-object p0

    .line 1399
    :goto_46
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to load static chip info from store: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "HalDevMgr"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1400
    new-array p0, v0, [Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    return-object p0
.end method

.method private managerStatusListenerDispatch()V
    .registers 3

    .line 1613
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1614
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mManagerStatusListeners:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/HalDeviceManager$ManagerStatusListenerProxy;

    .line 1615
    invoke-virtual {v1}, Lcom/android/server/wifi/HalDeviceManager$ManagerStatusListenerProxy;->action()V

    goto :goto_9

    :catchall_19
    move-exception p0

    goto :goto_1d

    .line 1617
    :cond_1b
    monitor-exit v0

    return-void

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_19

    throw p0
.end method

.method private registerWifiHalEventCallback()Z
    .registers 2

    .line 1163
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiEventCallback:Lcom/android/server/wifi/hal/WifiHal$Callback;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/hal/WifiHal;->registerEventCallback(Lcom/android/server/wifi/hal/WifiHal$Callback;)Z

    move-result p0

    return p0
.end method

.method private removeApNanConcurrencyIfNotAllowed([IILandroid/os/WorkSource;)[I
    .registers 6

    .line 1971
    invoke-direct {p0, p3}, Lcom/android/server/wifi/HalDeviceManager;->isRequestorAllowedToUseApNanConcurrency(Landroid/os/WorkSource;)Z

    move-result p0

    if-eqz p0, :cond_7

    return-object p1

    .line 1975
    :cond_7
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    const/4 p1, 0x4

    const/4 p3, 0x1

    const/4 v0, 0x0

    if-eq p2, p3, :cond_1d

    const/4 v1, 0x2

    if-eq p2, v1, :cond_1d

    if-eq p2, p1, :cond_18

    return-object p0

    .line 1982
    :cond_18
    aput v0, p0, p3

    .line 1983
    aput v0, p0, v1

    return-object p0

    .line 1979
    :cond_1d
    aput v0, p0, p1

    return-object p0
.end method

.method private removeIfaceInternal(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;Z)Z
    .registers 11

    .line 2653
    const-string v0, "removeIfaceInternal: invalid type="

    const-string v1, "removeIfaceInternal: null IWifiChip -- iface(name)="

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->getName(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/lang/String;

    move-result-object v2

    .line 2654
    invoke-static {p1}, Lcom/android/server/wifi/HalDeviceManager;->getType(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)I

    move-result v3

    .line 2655
    iget-boolean v4, p0, Lcom/android/server/wifi/HalDeviceManager;->mDbg:Z

    if-eqz v4, :cond_2b

    const-string v4, "HalDevMgr"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "removeIfaceInternal: iface(name)="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", type="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2b
    const/4 v4, -0x1

    const/4 v5, 0x0

    if-ne v3, v4, :cond_43

    .line 2658
    const-string p0, "HalDevMgr"

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "removeIfaceInternal: can\'t get type -- iface(name)="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v5

    .line 2663
    :cond_43
    iget-object v4, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 2664
    :try_start_46
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->getChip(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Lcom/android/server/wifi/hal/WifiChip;

    move-result-object v6

    if-nez v6, :cond_62

    .line 2666
    const-string p0, "HalDevMgr"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2667
    monitor-exit v4

    return v5

    :catchall_5f
    move-exception p0

    goto/16 :goto_d3

    :cond_62
    if-nez v2, :cond_6d

    .line 2671
    const-string p0, "HalDevMgr"

    const-string p1, "removeIfaceInternal: can\'t get name"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2672
    monitor-exit v4

    return v5

    :cond_6d
    const/4 v1, 0x1

    if-eqz v3, :cond_a2

    if-eq v3, v1, :cond_9d

    const/4 v7, 0x2

    if-eq v3, v7, :cond_98

    const/4 v7, 0x3

    if-eq v3, v7, :cond_8b

    .line 2694
    const-string p0, "HalDevMgr"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 2695
    monitor-exit v4

    return v5

    .line 2687
    :cond_8b
    invoke-interface {p1}, Lcom/android/server/wifi/hal/WifiHal$WifiInterface;->isSupplicantManaged()Z

    move-result p1

    if-eqz p1, :cond_93

    move p1, v1

    goto :goto_ab

    .line 2690
    :cond_93
    invoke-virtual {v6, v2}, Lcom/android/server/wifi/hal/WifiChip;->removeNanIface(Ljava/lang/String;)Z

    move-result p1

    goto :goto_ab

    .line 2684
    :cond_98
    invoke-virtual {v6, v2}, Lcom/android/server/wifi/hal/WifiChip;->removeP2pIface(Ljava/lang/String;)Z

    move-result p1

    goto :goto_ab

    .line 2681
    :cond_9d
    invoke-virtual {v6, v2}, Lcom/android/server/wifi/hal/WifiChip;->removeApIface(Ljava/lang/String;)Z

    move-result p1

    goto :goto_ab

    .line 2677
    :cond_a2
    iget-object p1, p0, Lcom/android/server/wifi/HalDeviceManager;->mClientModeManagers:Ljava/util/Map;

    invoke-interface {p1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2678
    invoke-virtual {v6, v2}, Lcom/android/server/wifi/hal/WifiChip;->removeStaIface(Ljava/lang/String;)Z

    move-result p1

    .line 2697
    :goto_ab
    monitor-exit v4
    :try_end_ac
    .catchall {:try_start_46 .. :try_end_ac} :catchall_5f

    .line 2700
    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/HalDeviceManager;->dispatchDestroyedListeners(Ljava/lang/String;I)V

    if-eqz p2, :cond_b4

    .line 2703
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->updateRttControllerWhenInterfaceChanges()V

    :cond_b4
    if-eqz p1, :cond_b7

    return v1

    .line 2709
    :cond_b7
    const-string p0, "HalDevMgr"

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "IWifiChip.removeXxxIface failed, name="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", type="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v5

    .line 2697
    :goto_d3
    :try_start_d3
    monitor-exit v4
    :try_end_d4
    .catchall {:try_start_d3 .. :try_end_d4} :catchall_5f

    throw p0
.end method

.method private saveStaticChipInfoToStore([Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;)V
    .registers 6

    .line 1374
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 1375
    array-length v1, p1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_15

    aget-object v3, p1, v2

    .line 1376
    invoke-static {v3}, Lcom/android/server/wifi/HalDeviceManagerUtil;->staticChipInfoToJson(Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 1378
    :cond_15
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object p0

    sget-object p1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_STATIC_CHIP_INFO:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 1379
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1378
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V
    :try_end_24
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_24} :catch_25

    return-void

    :catch_25
    move-exception p0

    .line 1381
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "JSONException while converting StaticChipInfo to JSON: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "HalDevMgr"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private selectBridgedApInterfacesToDowngrade(I[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;)Ljava/util/List;
    .registers 9

    .line 2479
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2480
    array-length v1, p2

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_48

    aget-object v3, p2, v2

    .line 2481
    iget-object v4, v3, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    invoke-virtual {p0, v4}, Lcom/android/server/wifi/HalDeviceManager;->getName(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_14

    goto :goto_45

    .line 2485
    :cond_14
    iget-object v5, p0, Lcom/android/server/wifi/HalDeviceManager;->mSoftApManagers:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/SoftApManager;

    if-nez v4, :cond_34

    .line 2487
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "selectBridgedApInterfacesToDowngrade: Could not find SoftApManager for iface: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v3, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "HalDevMgr"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_45

    .line 2492
    :cond_34
    invoke-virtual {v4}, Lcom/android/server/wifi/SoftApManager;->getBridgedApDowngradeIfaceInstanceForRemoval()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_3b

    goto :goto_45

    .line 2496
    :cond_3b
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2497
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v3, p1, :cond_45

    goto :goto_48

    :cond_45
    :goto_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 2501
    :cond_48
    :goto_48
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    if-ge p0, p1, :cond_50

    const/4 p0, 0x0

    return-object p0

    :cond_50
    return-object v0
.end method

.method private selectInterfacesToDelete(IILandroid/os/WorkSource;I[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;)Ljava/util/List;
    .registers 12

    .line 2406
    iget-object p4, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p4, p3}, Lcom/android/server/wifi/WifiInjector;->makeWsHelper(Landroid/os/WorkSource;)Lcom/android/server/wifi/util/WorkSourceHelper;

    move-result-object p3

    .line 2410
    new-instance p4, Ljava/util/HashMap;

    invoke-direct {p4}, Ljava/util/HashMap;-><init>()V

    .line 2412
    array-length v0, p5

    add-int/lit8 v0, v0, -0x1

    :goto_e
    if-ltz v0, :cond_7e

    .line 2413
    aget-object v1, p5, v0

    .line 2415
    iget-object v2, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2416
    :try_start_15
    iget-object v3, p0, Lcom/android/server/wifi/HalDeviceManager;->mInterfaceInfoCache:Ljava/util/Map;

    iget-object v4, v1, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->name:Ljava/lang/String;

    iget-object v5, v1, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    invoke-static {v5}, Lcom/android/server/wifi/HalDeviceManager;->getType(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;

    .line 2417
    monitor-exit v2
    :try_end_2e
    .catchall {:try_start_15 .. :try_end_2e} :catchall_7b

    if-nez v3, :cond_57

    .line 2419
    const-string p0, "HalDevMgr"

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "selectInterfacesToDelete: can\'t find cache entry with name="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, v1, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->name:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2443
    const-string p0, "HalDevMgr"

    const-string p2, "selectInterfacesToDelete: falling back to arbitrary selection"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2444
    invoke-static {p5, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    goto :goto_b0

    .line 2424
    :cond_57
    invoke-virtual {p3}, Lcom/android/server/wifi/util/WorkSourceHelper;->getRequestorWsPriority()I

    .line 2425
    iget-object v2, v3, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->requestorWsHelper:Lcom/android/server/wifi/util/WorkSourceHelper;

    invoke-virtual {v2}, Lcom/android/server/wifi/util/WorkSourceHelper;->getRequestorWsPriority()I

    move-result v2

    .line 2426
    invoke-direct {p0, p2, p3, v1}, Lcom/android/server/wifi/HalDeviceManager;->allowedToDelete(ILcom/android/server/wifi/util/WorkSourceHelper;Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;)Z

    move-result v3

    if-eqz v3, :cond_78

    .line 2437
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lcom/android/server/wifi/HalDeviceManager$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/android/server/wifi/HalDeviceManager$$ExternalSyntheticLambda0;-><init>()V

    .line 2436
    invoke-interface {p4, v2, v3}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 2437
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_78
    add-int/lit8 v0, v0, -0x1

    goto :goto_e

    :catchall_7b
    move-exception p0

    .line 2417
    :try_start_7c
    monitor-exit v2
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_7b

    throw p0

    .line 2447
    :cond_7e
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 p2, 0x0

    move p3, p2

    move p5, p3

    :goto_86
    const/4 v0, 0x5

    if-gt p3, v0, :cond_b0

    .line 2451
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p4, v0, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sub-int v1, p1, p5

    .line 2454
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    .line 2453
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 2456
    invoke-interface {v0, p2, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    .line 2455
    invoke-interface {p0, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/2addr p5, v1

    if-ne p5, p1, :cond_ad

    goto :goto_b0

    :cond_ad
    add-int/lit8 p3, p3, 0x1

    goto :goto_86

    .line 2464
    :cond_b0
    :goto_b0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p2

    if-ge p2, p1, :cond_b7

    const/4 p0, 0x0

    :cond_b7
    return-object p0
.end method

.method private startWifi()Z
    .registers 7

    .line 1516
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->initializeInternal()V

    .line 1517
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    move v2, v1

    :goto_8
    const/4 v3, 0x3

    if-gt v2, v3, :cond_70

    .line 1520
    :try_start_b
    iget-object v3, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

    invoke-virtual {v3}, Lcom/android/server/wifi/hal/WifiHal;->start()I

    move-result v3

    if-nez v3, :cond_46

    .line 1522
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->managerStatusListenerDispatch()V

    if-eqz v2, :cond_36

    .line 1524
    const-string v3, "HalDevMgr"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "start IWifi succeeded after trying "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " times"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_36

    :catchall_34
    move-exception p0

    goto :goto_8d

    .line 1527
    :cond_36
    :goto_36
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HalDeviceManager;->getAllChipInfo(Z)[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    move-result-object p0

    if-nez p0, :cond_43

    .line 1529
    const-string p0, "HalDevMgr"

    const-string v1, "Started wifi but could not get current chip info."

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1531
    :cond_43
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :cond_46
    const/4 v4, 0x5

    if-ne v3, v4, :cond_58

    .line 1535
    const-string v3, "HalDevMgr"

    const-string v4, "Cannot start wifi because unavailable. Retrying..."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_50
    .catchall {:try_start_b .. :try_end_50} :catchall_34

    const-wide/16 v3, 0x14

    .line 1537
    :try_start_52
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_55
    .catch Ljava/lang/InterruptedException; {:try_start_52 .. :try_end_55} :catch_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_34

    :catch_55
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 1545
    :cond_58
    :try_start_58
    const-string p0, "HalDevMgr"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot start IWifi. Status: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1546
    monitor-exit v0

    return v1

    .line 1549
    :cond_70
    const-string p0, "HalDevMgr"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot start IWifi after trying "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " times"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1550
    monitor-exit v0

    return v1

    .line 1551
    :goto_8d
    monitor-exit v0
    :try_end_8e
    .catchall {:try_start_58 .. :try_end_8e} :catchall_34

    throw p0
.end method

.method private stopWifi()V
    .registers 4

    .line 1556
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1557
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/hal/WifiHal;->isInitializationComplete()Z

    move-result v1

    if-nez v1, :cond_16

    .line 1558
    const-string p0, "HalDevMgr"

    const-string v1, "stopWifi was called, but Wifi Hal is not initialized"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1559
    monitor-exit v0

    return-void

    :catchall_14
    move-exception p0

    goto :goto_2a

    .line 1561
    :cond_16
    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/hal/WifiHal;->stop()Z

    move-result v1

    if-nez v1, :cond_25

    .line 1562
    const-string v1, "HalDevMgr"

    const-string v2, "Cannot stop IWifi"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1565
    :cond_25
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->teardownInternal()V

    .line 1566
    monitor-exit v0

    return-void

    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_14

    throw p0
.end method

.method private teardownInternal()V
    .registers 2

    .line 1138
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->managerStatusListenerDispatch()V

    .line 1139
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->dispatchAllDestroyedListeners()V

    const/4 v0, 0x0

    .line 1141
    iput-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    .line 1142
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->dispatchRttControllerLifecycleOnDestroyed()V

    .line 1143
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mRttControllerLifecycleCallbacks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 1144
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiP2pIfaces:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method private updateRttControllerWhenInterfaceChanges()V
    .registers 4

    .line 2882
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2883
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    if-eqz v1, :cond_1d

    invoke-virtual {v1}, Lcom/android/server/wifi/hal/WifiRttController;->validate()Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 2884
    iget-boolean p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mDbg:Z

    if-eqz p0, :cond_1b

    .line 2885
    const-string p0, "HalDevMgr"

    const-string v1, "Current RttController is valid, Don\'t try to create a new one"

    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1b

    :catchall_19
    move-exception p0

    goto :goto_4b

    .line 2887
    :cond_1b
    :goto_1b
    monitor-exit v0

    return-void

    .line 2889
    :cond_1d
    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    if-eqz v1, :cond_23

    const/4 v1, 0x1

    goto :goto_24

    :cond_23
    const/4 v1, 0x0

    :goto_24
    const/4 v2, 0x0

    .line 2890
    iput-object v2, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    .line 2891
    iget-object v2, p0, Lcom/android/server/wifi/HalDeviceManager;->mRttControllerLifecycleCallbacks:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    if-nez v2, :cond_38

    .line 2892
    const-string p0, "HalDevMgr"

    const-string v1, "updateRttController: no one is interested in RTT controllers"

    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2893
    monitor-exit v0

    return-void

    .line 2896
    :cond_38
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->createRttControllerIfPossible()Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object v2

    if-nez v2, :cond_44

    if-eqz v1, :cond_49

    .line 2899
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->dispatchRttControllerLifecycleOnDestroyed()V

    goto :goto_49

    .line 2902
    :cond_44
    iput-object v2, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    .line 2903
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->dispatchRttControllerLifecycleOnNew()V

    .line 2905
    :cond_49
    :goto_49
    monitor-exit v0

    return-void

    :goto_4b
    monitor-exit v0
    :try_end_4c
    .catchall {:try_start_3 .. :try_end_4c} :catchall_19

    throw p0
.end method

.method private validateInterfaceCacheAndRetrieveRequestorWs([Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;)Z
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1432
    iget-object v2, v0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1434
    :try_start_7
    iget-object v3, v0, Lcom/android/server/wifi/HalDeviceManager;->mInterfaceInfoCache:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_11
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v6, 0x0

    if-eqz v4, :cond_c3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;

    .line 1437
    array-length v7, v1

    move v8, v6

    :goto_20
    if-ge v8, v7, :cond_31

    aget-object v9, v1, v8

    .line 1438
    iget v10, v9, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->chipId:I

    iget v11, v4, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->chipId:I

    if-ne v10, v11, :cond_2b

    goto :goto_32

    :cond_2b
    add-int/lit8 v8, v8, 0x1

    goto :goto_20

    :catchall_2e
    move-exception v0

    goto/16 :goto_157

    :cond_31
    const/4 v9, 0x0

    :goto_32
    if-nez v9, :cond_4c

    .line 1444
    const-string v0, "HalDevMgr"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "validateInterfaceCache: no chip found for "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1445
    monitor-exit v2

    return v6

    .line 1451
    :cond_4c
    sget-object v7, Lcom/android/server/wifi/HalDeviceManager;->CREATE_TYPES_BY_PRIORITY:[I

    array-length v8, v7

    move v10, v6

    move v11, v10

    :goto_51
    if-ge v10, v8, :cond_a7

    aget v12, v7, v10

    .line 1452
    sget-object v13, Lcom/android/server/wifi/HalDeviceManager;->HAL_IFACE_MAP:Landroid/util/SparseIntArray;

    invoke-virtual {v13, v12}, Landroid/util/SparseIntArray;->get(I)I

    move-result v13

    iget v14, v4, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->type:I

    if-eq v13, v14, :cond_64

    :cond_5f
    move/from16 v17, v6

    const/16 v16, 0x1

    goto :goto_a2

    .line 1455
    :cond_64
    iget-object v13, v9, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->ifaces:[[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    aget-object v12, v13, v12

    if-nez v12, :cond_82

    .line 1457
    const-string v0, "HalDevMgr"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "validateInterfaceCache: invalid type on entry "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1458
    monitor-exit v2

    return v6

    .line 1460
    :cond_82
    array-length v13, v12

    move v14, v6

    :goto_84
    if-ge v14, v13, :cond_5f

    aget-object v15, v12, v14

    const/16 v16, 0x1

    .line 1461
    iget-object v5, v15, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->name:Ljava/lang/String;

    move/from16 v17, v6

    iget-object v6, v4, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9d

    .line 1462
    iget-object v5, v4, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->requestorWsHelper:Lcom/android/server/wifi/util/WorkSourceHelper;

    iput-object v5, v15, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->requestorWsHelper:Lcom/android/server/wifi/util/WorkSourceHelper;

    move/from16 v11, v16

    goto :goto_a2

    :cond_9d
    add-int/lit8 v14, v14, 0x1

    move/from16 v6, v17

    goto :goto_84

    :goto_a2
    add-int/lit8 v10, v10, 0x1

    move/from16 v6, v17

    goto :goto_51

    :cond_a7
    move/from16 v17, v6

    if-nez v11, :cond_11

    .line 1469
    const-string v0, "HalDevMgr"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "validateInterfaceCache: no interface found for "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1470
    monitor-exit v2

    return v17

    :cond_c3
    move/from16 v17, v6

    const/16 v16, 0x1

    .line 1476
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1477
    array-length v4, v1

    move/from16 v5, v17

    :goto_cf
    if-ge v5, v4, :cond_111

    aget-object v6, v1, v5

    .line 1478
    sget-object v7, Lcom/android/server/wifi/HalDeviceManager;->CREATE_TYPES_BY_PRIORITY:[I

    array-length v8, v7

    move/from16 v9, v17

    :goto_d8
    if-ge v9, v8, :cond_10e

    aget v10, v7, v9

    .line 1479
    iget-object v11, v6, Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;->ifaces:[[Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    aget-object v11, v11, v10

    if-nez v11, :cond_fa

    .line 1482
    const-string v0, "HalDevMgr"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "validateInterfaceCache: no iface info list for type "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1484
    monitor-exit v2

    return v17

    .line 1486
    :cond_fa
    array-length v10, v11

    move/from16 v12, v17

    :goto_fd
    if-ge v12, v10, :cond_10b

    aget-object v13, v11, v12

    .line 1487
    iget-object v14, v13, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->requestorWsHelper:Lcom/android/server/wifi/util/WorkSourceHelper;

    if-nez v14, :cond_108

    .line 1488
    invoke-interface {v3, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_108
    add-int/lit8 v12, v12, 0x1

    goto :goto_fd

    :cond_10b
    add-int/lit8 v9, v9, 0x1

    goto :goto_d8

    :cond_10e
    add-int/lit8 v5, v5, 0x1

    goto :goto_cf

    .line 1493
    :cond_111
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_155

    .line 1494
    const-string v1, "HalDevMgr"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "validateInterfaceCache: no interface cache entries found for ifaceInfos: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1496
    iget-object v1, v0, Lcom/android/server/wifi/HalDeviceManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->getWifiDiagnostics()Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object v1

    const-string v4, "Wi-Fi HalDeviceManager bugreport"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "No iface cache entries found for iface infos: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ". Current mInterfaceInfoCache: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/android/server/wifi/HalDeviceManager;->mInterfaceInfoCache:Ljava/util/Map;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v4, v0}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    .line 1500
    monitor-exit v2

    return v17

    .line 1502
    :cond_155
    monitor-exit v2

    return v16

    :goto_157
    monitor-exit v2
    :try_end_158
    .catchall {:try_start_7 .. :try_end_158} :catchall_2e

    throw v0
.end method


# virtual methods
.method public canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z
    .registers 14

    .line 796
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 797
    :try_start_3
    sget-object v1, Lcom/android/server/wifi/HalDeviceManager;->CREATE_TYPES_BY_PRIORITY:[I

    array-length v2, v1

    new-array v2, v2, [I

    .line 798
    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    :goto_b
    if-ge v5, v3, :cond_24

    aget v6, v1, v5

    .line 799
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p1, v6, v7}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aput v7, v2, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    :catchall_22
    move-exception p0

    goto :goto_71

    .line 801
    :cond_24
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->getStaticChipInfos()[Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    move-result-object p1

    array-length v1, p1

    move v3, v4

    :goto_2a
    if-ge v3, v1, :cond_6f

    aget-object v5, p1, v3

    .line 804
    invoke-virtual {v5}, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;->getAvailableModes()Ljava/util/ArrayList;

    move-result-object v5

    .line 803
    invoke-direct {p0, v5}, Lcom/android/server/wifi/HalDeviceManager;->getExpandedCreateTypeCombosPerChipModeId(Ljava/util/ArrayList;)Landroid/util/SparseArray;

    move-result-object v5

    move v6, v4

    .line 805
    :goto_37
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v7

    if-ge v6, v7, :cond_6c

    .line 806
    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v7

    .line 808
    invoke-virtual {v5, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_4b
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_69

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [[I

    .line 809
    array-length v9, v8

    move v10, v4

    :goto_59
    if-ge v10, v9, :cond_4b

    aget-object v11, v8, v10

    .line 810
    invoke-direct {p0, v11, v2}, Lcom/android/server/wifi/HalDeviceManager;->canCreateTypeComboSupportRequestedCreateTypeCombo([I[I)Z

    move-result v11

    if-eqz v11, :cond_66

    const/4 p0, 0x1

    .line 816
    monitor-exit v0

    return p0

    :cond_66
    add-int/lit8 v10, v10, 0x1

    goto :goto_59

    :cond_69
    add-int/lit8 v6, v6, 0x1

    goto :goto_37

    :cond_6c
    add-int/lit8 v3, v3, 0x1

    goto :goto_2a

    .line 825
    :cond_6f
    monitor-exit v0

    return v4

    .line 826
    :goto_71
    monitor-exit v0
    :try_end_72
    .catchall {:try_start_3 .. :try_end_72} :catchall_22

    throw p0
.end method

.method public createApIface(Ljava/util/BitSet;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;ZLcom/android/server/wifi/SoftApManager;Ljava/util/List;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 18

    move-object/from16 v0, p6

    if-nez v0, :cond_d

    .line 387
    const-string p0, "HalDevMgr"

    const-string p1, "Cannot create AP Iface with null SoftApManager"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    :cond_d
    if-eqz p5, :cond_12

    const/4 p5, 0x2

    :goto_10
    move v2, p5

    goto :goto_14

    :cond_12
    const/4 p5, 0x1

    goto :goto_10

    .line 392
    :goto_14
    invoke-virtual {v0}, Lcom/android/server/wifi/SoftApManager;->isUsingMlo()Z

    move-result v8

    const/4 v9, 0x0

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v7, p7

    .line 390
    invoke-direct/range {v1 .. v9}, Lcom/android/server/wifi/HalDeviceManager;->createIface(ILjava/util/BitSet;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Ljava/util/List;ZZ)Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/hal/WifiApIface;

    if-eqz p1, :cond_31

    .line 394
    iget-object p2, p0, Lcom/android/server/wifi/HalDeviceManager;->mSoftApManagers:Ljava/util/Map;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->getName(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_31
    return-object p1
.end method

.method public createNanIface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Z)Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 14

    .line 438
    sget-object v2, Lcom/android/server/wifi/HalDeviceManager;->CHIP_CAPABILITY_ANY:Ljava/util/BitSet;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v1, 0x4

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v8, p4

    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/HalDeviceManager;->createIface(ILjava/util/BitSet;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Ljava/util/List;ZZ)Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiNanIface;

    return-object p0
.end method

.method public createP2pIface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;)Ljava/lang/String;
    .registers 5

    .line 427
    sget-object v0, Lcom/android/server/wifi/HalDeviceManager;->CHIP_CAPABILITY_ANY:Ljava/util/BitSet;

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/android/server/wifi/HalDeviceManager;->createP2pIface(Ljava/util/BitSet;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected createP2pIface(Ljava/util/BitSet;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;)Ljava/lang/String;
    .registers 14

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v1, 0x3

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 407
    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/HalDeviceManager;->createIface(ILjava/util/BitSet;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Ljava/util/List;ZZ)Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiP2pIface;

    const/4 p1, 0x0

    if-nez p0, :cond_13

    return-object p1

    .line 413
    :cond_13
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/HalDeviceManager;->getName(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/lang/String;

    move-result-object p2

    .line 414
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_21

    .line 415
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/HalDeviceManager;->removeIface(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z

    return-object p1

    .line 418
    :cond_21
    iget-object p1, v0, Lcom/android/server/wifi/HalDeviceManager;->mWifiP2pIfaces:Ljava/util/HashMap;

    invoke-virtual {p1, p2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method

.method public createStaIface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 11

    .line 374
    sget-object v1, Lcom/android/server/wifi/HalDeviceManager;->CHIP_CAPABILITY_ANY:Ljava/util/BitSet;

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/HalDeviceManager;->createStaIface(Ljava/util/BitSet;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    return-object p0
.end method

.method protected createStaIface(Ljava/util/BitSet;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 15

    if-nez p5, :cond_b

    .line 342
    const-string p0, "HalDevMgr"

    const-string p1, "Cannot create STA Iface with null ConcreteClientModeManager"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    :cond_b
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v1, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 345
    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/HalDeviceManager;->createIface(ILjava/util/BitSet;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Ljava/util/List;ZZ)Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiStaIface;

    if-eqz p0, :cond_25

    .line 349
    iget-object p1, v0, Lcom/android/server/wifi/HalDeviceManager;->mClientModeManagers:Ljava/util/Map;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/HalDeviceManager;->getName(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-object p0
.end method

.method public creatingIfaceWillDeletePrivilegedIface(ILandroid/os/WorkSource;)Z
    .registers 7

    .line 1000
    sget-object v0, Lcom/android/server/wifi/HalDeviceManager;->CHIP_CAPABILITY_ANY:Ljava/util/BitSet;

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1, v0, p2}, Lcom/android/server/wifi/HalDeviceManager;->getIfacesToDestroyForRequest(IZLjava/util/BitSet;Landroid/os/WorkSource;)Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_b

    return p2

    .line 1005
    :cond_b
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    .line 1006
    iget-object v2, v0, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->requestorWsHelper:Lcom/android/server/wifi/util/WorkSourceHelper;

    invoke-virtual {v2}, Lcom/android/server/wifi/util/WorkSourceHelper;->getRequestorWsPriority()I

    move-result v2

    const/4 v3, 0x5

    if-ne v2, v3, :cond_f

    .line 1007
    invoke-direct {p0, v0}, Lcom/android/server/wifi/HalDeviceManager;->isDisconnectedP2p(Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;)Z

    move-result v0

    if-nez v0, :cond_f

    return v1

    :cond_2b
    return p2
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 3035
    const-string p1, "  mInterfaceInfoCache: "

    const-string p3, "  mManagerStatusListeners: "

    const-string v0, "Dump of HalDeviceManager:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3036
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3037
    :try_start_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/HalDeviceManager;->mManagerStatusListeners:Ljava/util/Set;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3038
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/android/server/wifi/HalDeviceManager;->mInterfaceInfoCache:Ljava/util/Map;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3039
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_c .. :try_end_2f} :catchall_4a

    .line 3040
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mDebugChipsInfo: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 p3, 0x0

    invoke-direct {p0, p3}, Lcom/android/server/wifi/HalDeviceManager;->getAllChipInfo(Z)[Lcom/android/server/wifi/HalDeviceManager$WifiChipInfo;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    :catchall_4a
    move-exception p0

    .line 3039
    :try_start_4b
    monitor-exit v0
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_4a

    throw p0
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 205
    iput-boolean p1, p0, Lcom/android/server/wifi/HalDeviceManager;->mDbg:Z

    return-void
.end method

.method public getChip(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Lcom/android/server/wifi/hal/WifiChip;
    .registers 3

    .line 490
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 491
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->getInterfaceCacheEntry(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;

    move-result-object p0

    if-nez p0, :cond_b

    const/4 p0, 0x0

    goto :goto_d

    .line 492
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->chip:Lcom/android/server/wifi/hal/WifiChip;

    :goto_d
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    .line 493
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public getName(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/lang/String;
    .registers 2

    if-nez p1, :cond_5

    .line 720
    const-string p0, "<null>"

    return-object p0

    .line 722
    :cond_5
    invoke-interface {p1}, Lcom/android/server/wifi/hal/WifiHal$WifiInterface;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedBandCombinations(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/util/Set;
    .registers 3

    .line 517
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 518
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->getCachedSupportedBandCombinations(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/util/Set;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 519
    monitor-exit v0

    return-object p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 520
    :cond_e
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 521
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public getSupportedIfaceTypes()Ljava/util/Set;
    .registers 2

    const/4 v0, 0x0

    .line 303
    invoke-direct {p0, v0}, Lcom/android/server/wifi/HalDeviceManager;->getSupportedIfaceTypesInternal(Lcom/android/server/wifi/hal/WifiChip;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method protected getWifiHalMockable(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiInjector;)Lcom/android/server/wifi/hal/WifiHal;
    .registers 3

    .line 191
    new-instance p0, Lcom/android/server/wifi/hal/WifiHal;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getSsidTranslator()Lcom/android/server/wifi/SsidTranslator;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiHal;-><init>(Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V

    return-object p0
.end method

.method public handleBootCompleted()V
    .registers 3

    .line 3027
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020079

    .line 3028
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWaitForDestroyedListeners:Z

    return-void
.end method

.method public initialize()V
    .registers 1

    .line 220
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->initializeInternal()V

    .line 221
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->registerWifiHalEventCallback()Z

    return-void
.end method

.method public is24g5gDbsSupported(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z
    .registers 4

    const/4 v0, 0x1

    .line 565
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 564
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/HalDeviceManager;->isBandCombinationSupported(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method public is5g6gDbsSupported(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z
    .registers 4

    const/4 v0, 0x2

    .line 585
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v1, 0x8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 584
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/HalDeviceManager;->isBandCombinationSupported(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method public is5g6gDbsSupportedOnP2pIface(Ljava/lang/String;)Z
    .registers 3

    .line 592
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiP2pIfaces:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/hal/WifiP2pIface;

    if-nez p1, :cond_c

    const/4 p0, 0x0

    return p0

    .line 594
    :cond_c
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->is5g6gDbsSupported(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z

    move-result p0

    return p0
.end method

.method public isBandCombinationSupported(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;Ljava/util/List;)Z
    .registers 4

    .line 549
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 550
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->getCachedSupportedBandCombinations(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/util/Set;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 551
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_24

    .line 553
    :cond_e
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/Stream;->sorted()Ljava/util/stream/Stream;

    move-result-object p1

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 554
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_c

    throw p0
.end method

.method public isConcurrencyComboLoadedFromDriver()Z
    .registers 1

    .line 198
    iget-boolean p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mIsConcurrencyComboLoadedFromDriver:Z

    return p0
.end method

.method public isItPossibleToCreateIface(ILandroid/os/WorkSource;)Z
    .registers 4

    .line 860
    sget-object v0, Lcom/android/server/wifi/HalDeviceManager;->CHIP_CAPABILITY_ANY:Ljava/util/BitSet;

    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/wifi/HalDeviceManager;->isItPossibleToCreateIface(ILjava/util/BitSet;Landroid/os/WorkSource;)Z

    move-result p0

    return p0
.end method

.method protected isItPossibleToCreateIface(ILjava/util/BitSet;Landroid/os/WorkSource;)Z
    .registers 5

    const/4 v0, 0x1

    .line 846
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/server/wifi/HalDeviceManager;->getIfacesToDestroyForRequest(IZLjava/util/BitSet;Landroid/os/WorkSource;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_8

    return v0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public isReady()Z
    .registers 1

    .line 259
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiHal;->isInitializationComplete()Z

    move-result p0

    return p0
.end method

.method public isStarted()Z
    .registers 1

    .line 266
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->isWifiStarted()Z

    move-result p0

    return p0
.end method

.method public isSupported()Z
    .registers 1

    .line 250
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiHal;->isSupported()Z

    move-result p0

    return p0
.end method

.method public registerRttControllerLifecycleCallback(Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;Landroid/os/Handler;)V
    .registers 6

    .line 690
    const-string v0, "registerRttControllerLifecycleCallback: registering an existing callback="

    if-eqz p1, :cond_41

    if-nez p2, :cond_7

    goto :goto_41

    .line 696
    :cond_7
    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 697
    :try_start_a
    new-instance v2, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;

    invoke-direct {v2, p0, p1, p2}, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;-><init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;Landroid/os/Handler;)V

    .line 699
    iget-object p2, p0, Lcom/android/server/wifi/HalDeviceManager;->mRttControllerLifecycleCallbacks:Ljava/util/Set;

    invoke-interface {p2, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2c

    .line 700
    const-string p0, "HalDevMgr"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 703
    monitor-exit v1

    return-void

    :catchall_2a
    move-exception p0

    goto :goto_3f

    .line 706
    :cond_2c
    iget-object p1, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    if-nez p1, :cond_36

    .line 707
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->createRttControllerIfPossible()Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    .line 709
    :cond_36
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    if-eqz p0, :cond_3d

    .line 710
    invoke-virtual {v2, p0}, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;->onNewRttController(Lcom/android/server/wifi/hal/WifiRttController;)V

    .line 712
    :cond_3d
    monitor-exit v1

    return-void

    :goto_3f
    monitor-exit v1
    :try_end_40
    .catchall {:try_start_a .. :try_end_40} :catchall_2a

    throw p0

    .line 691
    :cond_41
    :goto_41
    const-string p0, "HalDevMgr"

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "registerRttControllerLifecycleCallback with nulls!? callback="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", handler="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public registerStatusListener(Lcom/android/server/wifi/HalDeviceManager$ManagerStatusListener;Landroid/os/Handler;)V
    .registers 6

    .line 239
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 240
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mManagerStatusListeners:Ljava/util/Set;

    new-instance v2, Lcom/android/server/wifi/HalDeviceManager$ManagerStatusListenerProxy;

    invoke-direct {v2, p0, p1, p2}, Lcom/android/server/wifi/HalDeviceManager$ManagerStatusListenerProxy;-><init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager$ManagerStatusListener;Landroid/os/Handler;)V

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1a

    .line 241
    const-string p0, "HalDevMgr"

    const-string p1, "registerStatusListener: duplicate registration ignored"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1a

    :catchall_18
    move-exception p0

    goto :goto_1c

    .line 243
    :cond_1a
    :goto_1a
    monitor-exit v0

    return-void

    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_18

    throw p0
.end method

.method public registerSubsystemRestartListener(Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListener;Landroid/os/Handler;)V
    .registers 6

    .line 659
    const-string v0, "HalDevMgr"

    if-nez p1, :cond_16

    .line 660
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "registerSubsystemRestartListener with nulls!? listener="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 663
    :cond_16
    iget-object v1, p0, Lcom/android/server/wifi/HalDeviceManager;->mSubsystemRestartListener:Ljava/util/Set;

    new-instance v2, Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListenerProxy;

    invoke-direct {v2, p0, p1, p2}, Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListenerProxy;-><init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListener;Landroid/os/Handler;)V

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_28

    .line 664
    const-string p0, "registerSubsystemRestartListener: duplicate registration ignored"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_28
    return-void
.end method

.method public removeIface(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z
    .registers 3

    const/4 v0, 0x1

    .line 448
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/HalDeviceManager;->removeIfaceInternal(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;Z)Z

    move-result p0

    return p0
.end method

.method public removeP2pIface(Ljava/lang/String;)Z
    .registers 4

    .line 456
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiP2pIfaces:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hal/WifiP2pIface;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 458
    :cond_c
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/HalDeviceManager;->removeIface(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z

    move-result v0

    if-nez v0, :cond_26

    .line 459
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unable to remove p2p iface "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "HalDevMgr"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 462
    :cond_26
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiP2pIfaces:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method public replaceRequestorWs(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;Landroid/os/WorkSource;)Z
    .registers 7

    .line 612
    const-string v0, "replaceRequestorWs: no entry for iface(name)="

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->getName(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/lang/String;

    move-result-object v1

    .line 613
    invoke-static {p1}, Lcom/android/server/wifi/HalDeviceManager;->getType(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)I

    move-result p1

    .line 619
    iget-object v2, p0, Lcom/android/server/wifi/HalDeviceManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 620
    :try_start_d
    iget-object v3, p0, Lcom/android/server/wifi/HalDeviceManager;->mInterfaceInfoCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;

    if-nez p1, :cond_35

    .line 622
    const-string p0, "HalDevMgr"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 623
    monitor-exit v2

    return p0

    :catchall_33
    move-exception p0

    goto :goto_40

    .line 625
    :cond_35
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiInjector;->makeWsHelper(Landroid/os/WorkSource;)Lcom/android/server/wifi/util/WorkSourceHelper;

    move-result-object p0

    iput-object p0, p1, Lcom/android/server/wifi/HalDeviceManager$InterfaceCacheEntry;->requestorWsHelper:Lcom/android/server/wifi/util/WorkSourceHelper;

    const/4 p0, 0x1

    .line 626
    monitor-exit v2

    return p0

    .line 627
    :goto_40
    monitor-exit v2
    :try_end_41
    .catchall {:try_start_d .. :try_end_41} :catchall_33

    throw p0
.end method

.method public replaceRequestorWsForNanIface(Lcom/android/server/wifi/hal/WifiNanIface;Landroid/os/WorkSource;)Z
    .registers 3

    .line 645
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/HalDeviceManager;->replaceRequestorWs(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;Landroid/os/WorkSource;)Z

    move-result p0

    return p0
.end method

.method public replaceRequestorWsForP2pIface(Ljava/lang/String;Landroid/os/WorkSource;)Z
    .registers 4

    .line 635
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiP2pIfaces:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/hal/WifiP2pIface;

    if-nez p1, :cond_c

    const/4 p0, 0x0

    return p0

    .line 637
    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/HalDeviceManager;->replaceRequestorWs(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;Landroid/os/WorkSource;)Z

    move-result p0

    return p0
.end method

.method public reportImpactToCreateIface(IZLandroid/os/WorkSource;)Ljava/util/List;
    .registers 6

    .line 974
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->isWifiStarted()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_16

    .line 975
    new-instance p2, Lcom/android/server/wifi/HalDeviceManager$4;

    invoke-direct {p2, p0, p1}, Lcom/android/server/wifi/HalDeviceManager$4;-><init>(Lcom/android/server/wifi/HalDeviceManager;I)V

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/HalDeviceManager;->canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z

    move-result p0

    if-eqz p0, :cond_15

    .line 978
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    :cond_15
    return-object v1

    .line 982
    :cond_16
    sget-object v0, Lcom/android/server/wifi/HalDeviceManager;->CHIP_CAPABILITY_ANY:Ljava/util/BitSet;

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/server/wifi/HalDeviceManager;->getIfacesToDestroyForRequest(IZLjava/util/BitSet;Landroid/os/WorkSource;)Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_1f

    return-object v1

    .line 987
    :cond_1f
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 988
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_28
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_49

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;

    .line 989
    new-instance p3, Landroid/util/Pair;

    iget v0, p2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->createType:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p2, p2, Lcom/android/server/wifi/HalDeviceManager$WifiIfaceInfo;->requestorWsHelper:Lcom/android/server/wifi/util/WorkSourceHelper;

    invoke-virtual {p2}, Lcom/android/server/wifi/util/WorkSourceHelper;->getWorkSource()Landroid/os/WorkSource;

    move-result-object p2

    invoke-direct {p3, v0, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_28

    :cond_49
    return-object p1
.end method

.method public start()Z
    .registers 1

    .line 275
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->startWifi()Z

    move-result p0

    return p0
.end method

.method public stop()V
    .registers 1

    .line 282
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager;->stopWifi()V

    .line 283
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager;->mWifiHal:Lcom/android/server/wifi/hal/WifiHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiHal;->invalidate()V

    return-void
.end method
