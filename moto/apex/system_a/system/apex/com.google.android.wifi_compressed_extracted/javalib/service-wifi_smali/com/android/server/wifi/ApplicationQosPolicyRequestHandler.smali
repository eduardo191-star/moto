.class public Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;
.super Ljava/lang/Object;
.source "ApplicationQosPolicyRequestHandler.java"


# static fields
.field protected static final CALLBACK_TIMEOUT_MILLIS:I = 0x5dc

.field private static final MAX_POLICIES_PER_TRANSACTION:I


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mApCallback:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;

.field private mApplicationBinderToUidMap:Ljava/util/Map;

.field private final mApplicationDeathRecipient:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;

.field private mApplicationUidToBinderMap:Ljava/util/Map;

.field private final mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private mPendingCallbacks:Ljava/util/Map;

.field private mPerIfaceRequestQueue:Ljava/util/Map;

.field private final mPolicyTrackingTable:Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;


# direct methods
.method public static synthetic $r8$lambda$-J9zDDntls5_7ez9-e7s29nc0H8(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->lambda$processRemoveRequest$2(Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Rj8CT-T9LZva8xv3hN3D81AvbBg(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->lambda$processAddRequest$1(Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mz0qM3dZJNs7hSFnkGdMfR3EBl0(Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;)Z
    .registers 1

    .line 282
    iget p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;->statusCode:I

    if-nez p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmApplicationBinderToUidMap(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApplicationBinderToUidMap:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmApplicationUidToBinderMap(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApplicationUidToBinderMap:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingCallbacks(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPendingCallbacks:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mprocessNextRequestIfPossible(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processNextRequestIfPossible(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 59
    invoke-static {}, Landroid/net/wifi/WifiManager;->getMaxNumberOfPoliciesPerQosRequest()I

    move-result v0

    sput v0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->MAX_POLICIES_PER_TRANSACTION:I

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiNative;Landroid/os/HandlerThread;Landroid/content/Context;)V
    .registers 6

    .line 252
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 253
    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 254
    iput-object p2, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 255
    new-instance p1, Landroid/os/Handler;

    invoke-virtual {p3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p1, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mHandler:Landroid/os/Handler;

    .line 256
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPerIfaceRequestQueue:Ljava/util/Map;

    .line 257
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPendingCallbacks:Ljava/util/Map;

    .line 258
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApplicationBinderToUidMap:Ljava/util/Map;

    .line 259
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApplicationUidToBinderMap:Ljava/util/Map;

    .line 260
    new-instance p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;

    const/4 p3, 0x0

    invoke-direct {p1, p0, p3}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;-><init>(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApCallback:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;

    .line 261
    new-instance v0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;

    invoke-direct {v0, p0, p3}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;-><init>(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApplicationDeathRecipient:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;

    .line 262
    iput-object p4, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mContext:Landroid/content/Context;

    const/4 p3, 0x0

    .line 263
    iput-boolean p3, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mVerboseLoggingEnabled:Z

    .line 264
    new-instance p3, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;

    const/16 p4, -0x80

    const/16 v0, 0x7f

    invoke-direct {p3, p4, v0}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;-><init>(II)V

    iput-object p3, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPolicyTrackingTable:Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;

    .line 266
    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiNative;->registerQosScsResponseCallback(Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;)V

    return-void
.end method

.method private checkForStalledCallback(Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;)V
    .registers 5

    .line 482
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPendingCallbacks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;

    if-ne v0, p2, :cond_25

    .line 484
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Callback timed out. Expected params "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "ApplicationQosPolicyRequestHandler"

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 485
    iget-object p2, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPendingCallbacks:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 486
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processNextRequestIfPossible(Ljava/lang/String;)V

    :cond_25
    return-void
.end method

.method private filterPoliciesByStatusList(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 5

    .line 520
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    .line 521
    :goto_6
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_24

    .line 522
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_21

    .line 523
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/QosPolicyParams;

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_24
    return-object p0
.end method

.method private generateStatusList(II)Ljava/util/List;
    .registers 5

    .line 507
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_6
    if-ge v0, p1, :cond_12

    .line 509
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_12
    return-object p0
.end method

.method private getPoliciesAwaitingCallback(Ljava/util/List;)Ljava/util/List;
    .registers 5

    .line 628
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 629
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;

    .line 630
    iget v2, v1, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;->statusCode:I

    if-nez v2, :cond_9

    .line 631
    iget v1, v1, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;->policyId:I

    int-to-byte v1, v1

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 635
    :cond_24
    iget-boolean p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_42

    .line 636
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " policies were sent to the AP and are awaiting callback"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ApplicationQosPolicyRequestHandler"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_42
    return-object v0
.end method

.method private static halToWifiManagerSyncStatus(I)I
    .registers 2

    .line 0
    if-eqz p0, :cond_b

    const/4 v0, 0x1

    if-eq p0, v0, :cond_a

    const/4 v0, 0x3

    if-eq p0, v0, :cond_a

    const/4 p0, 0x4

    return p0

    :cond_a
    return v0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method private handleHalPolicyAddError(Ljava/util/List;Ljava/util/List;I)Ljava/util/List;
    .registers 7

    .line 664
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 665
    :goto_6
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_35

    .line 666
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_19

    goto :goto_32

    :cond_19
    const/4 v2, 0x4

    .line 671
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 672
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/QosPolicyParams;

    invoke-virtual {v2}, Landroid/net/wifi/QosPolicyParams;->getPolicyId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_32
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 676
    :cond_35
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPolicyTrackingTable:Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;

    invoke-virtual {p0, v0, p3}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->removePolicies(Ljava/util/List;I)V

    return-object p1
.end method

.method private isEnabledInOverlay()Z
    .registers 2

    .line 290
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f020015

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method private isSupportedInHal()Z
    .registers 2

    .line 295
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiNative;->isSupplicantAidlServiceVersionAtLeast(I)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$processAddRequest$1(Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;)V
    .registers 3

    .line 592
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->checkForStalledCallback(Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;)V

    return-void
.end method

.method private synthetic lambda$processRemoveRequest$2(Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;)V
    .registers 3

    .line 616
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->checkForStalledCallback(Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;)V

    return-void
.end method

.method private logMetricsForRequestedPolicies(Ljava/util/List;I)V
    .registers 28

    move-object/from16 v0, p1

    if-eqz v0, :cond_119

    .line 755
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto/16 :goto_119

    :cond_c
    const/4 v1, 0x0

    .line 759
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/QosPolicyParams;

    invoke-virtual {v2}, Landroid/net/wifi/QosPolicyParams;->getDirection()I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_21

    if-eq v2, v4, :cond_1f

    move v8, v1

    goto :goto_22

    :cond_1f
    move v8, v4

    goto :goto_22

    :cond_21
    move v8, v3

    .line 779
    :goto_22
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v9, v1

    move v10, v9

    move v11, v10

    move v12, v11

    move v13, v12

    move v14, v13

    move v15, v14

    move/from16 v16, v15

    move/from16 v17, v16

    move/from16 v18, v17

    move/from16 v19, v18

    move/from16 v20, v19

    move/from16 v21, v20

    move/from16 v22, v21

    move/from16 v23, v22

    move/from16 v24, v23

    :cond_3f
    :goto_3f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_10e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/QosPolicyParams;

    if-nez v9, :cond_54

    .line 780
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getSourceAddress()Ljava/net/InetAddress;

    move-result-object v5

    if-eqz v5, :cond_54

    move v9, v4

    :cond_54
    if-nez v10, :cond_5d

    .line 783
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getDestinationAddress()Ljava/net/InetAddress;

    move-result-object v5

    if-eqz v5, :cond_5d

    move v10, v4

    :cond_5d
    const/4 v5, -0x1

    if-nez v11, :cond_67

    .line 786
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getSourcePort()I

    move-result v6

    if-eq v6, v5, :cond_67

    move v11, v4

    :cond_67
    if-nez v12, :cond_70

    .line 790
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getDestinationPort()I

    move-result v6

    if-eq v6, v5, :cond_70

    move v12, v4

    :cond_70
    if-nez v13, :cond_79

    .line 793
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getDestinationPortRange()[I

    move-result-object v6

    if-eqz v6, :cond_79

    move v13, v4

    :cond_79
    if-nez v14, :cond_82

    .line 796
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getProtocol()I

    move-result v6

    if-eq v6, v5, :cond_82

    move v14, v4

    :cond_82
    if-nez v15, :cond_8b

    .line 799
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getIpVersion()I

    move-result v6

    if-eq v6, v5, :cond_8b

    move v15, v4

    :cond_8b
    if-nez v16, :cond_95

    .line 802
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getFlowLabel()[B

    move-result-object v6

    if-eqz v6, :cond_95

    move/from16 v16, v4

    :cond_95
    if-nez v17, :cond_9f

    .line 805
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getDscp()I

    move-result v6

    if-eq v6, v5, :cond_9f

    move/from16 v17, v4

    .line 810
    :cond_9f
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v5

    if-eqz v5, :cond_3f

    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getQosCharacteristics()Landroid/net/wifi/QosCharacteristics;

    move-result-object v5

    if-eqz v5, :cond_3f

    if-nez v19, :cond_b9

    .line 812
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getQosCharacteristics()Landroid/net/wifi/QosCharacteristics;

    move-result-object v5

    .line 813
    invoke-virtual {v5, v4}, Landroid/net/wifi/QosCharacteristics;->containsOptionalField(I)Z

    move-result v5

    if-eqz v5, :cond_b9

    move/from16 v19, v4

    :cond_b9
    if-nez v20, :cond_c7

    .line 816
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getQosCharacteristics()Landroid/net/wifi/QosCharacteristics;

    move-result-object v5

    .line 817
    invoke-virtual {v5, v3}, Landroid/net/wifi/QosCharacteristics;->containsOptionalField(I)Z

    move-result v5

    if-eqz v5, :cond_c7

    move/from16 v20, v4

    :cond_c7
    if-nez v21, :cond_d6

    .line 820
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getQosCharacteristics()Landroid/net/wifi/QosCharacteristics;

    move-result-object v5

    const/4 v6, 0x4

    .line 821
    invoke-virtual {v5, v6}, Landroid/net/wifi/QosCharacteristics;->containsOptionalField(I)Z

    move-result v5

    if-eqz v5, :cond_d6

    move/from16 v21, v4

    :cond_d6
    if-nez v22, :cond_e6

    .line 824
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getQosCharacteristics()Landroid/net/wifi/QosCharacteristics;

    move-result-object v5

    const/16 v6, 0x8

    .line 825
    invoke-virtual {v5, v6}, Landroid/net/wifi/QosCharacteristics;->containsOptionalField(I)Z

    move-result v5

    if-eqz v5, :cond_e6

    move/from16 v22, v4

    :cond_e6
    if-nez v23, :cond_f6

    .line 828
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getQosCharacteristics()Landroid/net/wifi/QosCharacteristics;

    move-result-object v5

    const/16 v6, 0x10

    .line 829
    invoke-virtual {v5, v6}, Landroid/net/wifi/QosCharacteristics;->containsOptionalField(I)Z

    move-result v5

    if-eqz v5, :cond_f6

    move/from16 v23, v4

    :cond_f6
    if-nez v24, :cond_10a

    .line 832
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getQosCharacteristics()Landroid/net/wifi/QosCharacteristics;

    move-result-object v1

    const/16 v5, 0x20

    .line 833
    invoke-virtual {v1, v5}, Landroid/net/wifi/QosCharacteristics;->containsOptionalField(I)Z

    move-result v1

    if-eqz v1, :cond_10a

    move/from16 v18, v4

    move/from16 v24, v18

    goto/16 :goto_3f

    :cond_10a
    move/from16 v18, v4

    goto/16 :goto_3f

    :cond_10e
    const/16 v5, 0x486

    .line 839
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    move/from16 v7, p2

    .line 838
    invoke-static/range {v5 .. v24}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIIIZZZZZZZZZZZZZZZZ)V

    :cond_119
    :goto_119
    return-void
.end method

.method private processAddRequest(Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;)V
    .registers 9

    .line 530
    iget-boolean v0, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->processedOnAnyIface:Z

    const/4 v1, 0x1

    .line 531
    iput-boolean v1, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->processedOnAnyIface:Z

    .line 532
    iget-boolean v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mVerboseLoggingEnabled:Z

    const-string v2, "ApplicationQosPolicyRequestHandler"

    if-eqz v1, :cond_2a

    .line 533
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Processing add request on iface="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", size="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->policiesToAdd:Ljava/util/List;

    .line 534
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 533
    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 538
    :cond_2a
    iget-object v1, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->binder:Landroid/os/IBinder;

    if-eqz v1, :cond_49

    invoke-interface {v1}, Landroid/os/IBinder;->pingBinder()Z

    move-result v1

    if-nez v1, :cond_49

    .line 539
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Requesting application died before processing. request="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 540
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processNextRequestIfPossible(Ljava/lang/String;)V

    return-void

    .line 545
    :cond_49
    new-instance v1, Ljava/util/ArrayList;

    iget-object v3, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->initialStatusList:Ljava/util/List;

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 546
    iget-object v3, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->policiesToAdd:Ljava/util/List;

    iget-object v4, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->initialStatusList:Ljava/util/List;

    invoke-direct {p0, v3, v4}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->filterPoliciesByStatusList(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    if-eqz v0, :cond_65

    .line 551
    iget v4, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->requesterUid:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_65

    .line 552
    iget-object v5, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPolicyTrackingTable:Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;

    invoke-virtual {v5, v3, v4}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->filterUntrackedPolicies(Ljava/util/List;I)Ljava/util/List;

    move-result-object v3

    .line 556
    :cond_65
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_74

    .line 557
    const-string p2, "All policies were removed during filtering"

    invoke-static {v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 558
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processNextRequestIfPossible(Ljava/lang/String;)V

    return-void

    .line 562
    :cond_74
    iget-object v2, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 563
    invoke-virtual {v2, p1, v3}, Lcom/android/server/wifi/WifiNative;->addQosPolicyRequestForScs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_8f

    if-nez v0, :cond_8b

    .line 566
    iget-object v0, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->policiesToAdd:Ljava/util/List;

    iget v2, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->requesterUid:I

    invoke-direct {p0, v1, v0, v2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->handleHalPolicyAddError(Ljava/util/List;Ljava/util/List;I)Ljava/util/List;

    move-result-object v0

    .line 568
    iget-object p2, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->callback:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;->sendResult(Ljava/util/List;)V

    .line 570
    :cond_8b
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processNextRequestIfPossible(Ljava/lang/String;)V

    return-void

    :cond_8f
    if-nez v0, :cond_a5

    .line 577
    iget-object v0, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->policiesToAdd:Ljava/util/List;

    iget v3, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->requesterUid:I

    invoke-virtual {p0, v1, v2, v0, v3}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processSynchronousHalResponse(Ljava/util/List;Ljava/util/List;Ljava/util/List;I)Ljava/util/List;

    move-result-object v0

    .line 579
    iget-object v1, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->callback:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;->sendResult(Ljava/util/List;)V

    .line 582
    iget v0, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->requesterUid:I

    iget-object p2, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->binder:Landroid/os/IBinder;

    invoke-direct {p0, v0, p2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->registerDeathHandlerIfNeeded(ILandroid/os/IBinder;)V

    .line 586
    :cond_a5
    invoke-direct {p0, v2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->getPoliciesAwaitingCallback(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    .line 587
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b3

    .line 588
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processNextRequestIfPossible(Ljava/lang/String;)V

    return-void

    .line 590
    :cond_b3
    new-instance v0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;

    invoke-direct {v0, p2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;-><init>(Ljava/util/List;)V

    .line 591
    iget-object p2, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPendingCallbacks:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 592
    iget-object p2, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;)V

    const-wide/16 p0, 0x5dc

    invoke-virtual {p2, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private processNextRequestIfPossible(Ljava/lang/String;)V
    .registers 5

    .line 464
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPendingCallbacks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_40

    .line 467
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPerIfaceRequestQueue:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_40

    .line 472
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPerIfaceRequestQueue:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;

    .line 473
    iget-object v2, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPerIfaceRequestQueue:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 474
    iget v1, v0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->requestType:I

    if-nez v1, :cond_3a

    .line 475
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processAddRequest(Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;)V

    return-void

    :cond_3a
    const/4 v2, 0x1

    if-ne v1, v2, :cond_40

    .line 477
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processRemoveRequest(Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;)V

    :cond_40
    :goto_40
    return-void
.end method

.method private processNextRequestOnAllIfacesIfPossible()V
    .registers 3

    .line 458
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPerIfaceRequestQueue:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 459
    invoke-direct {p0, v1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processNextRequestIfPossible(Ljava/lang/String;)V

    goto :goto_a

    :cond_1a
    return-void
.end method

.method private processRemoveRequest(Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;)V
    .registers 5

    .line 598
    iget-boolean v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_25

    .line 599
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Processing remove request on iface="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->policyIdsToRemove:Ljava/util/List;

    .line 600
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 599
    const-string v1, "ApplicationQosPolicyRequestHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    :cond_25
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p2, p2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->virtualPolicyIdsToRemove:Ljava/util/List;

    .line 603
    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/WifiNative;->removeQosPolicyForScs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    if-nez p2, :cond_33

    .line 605
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processNextRequestIfPossible(Ljava/lang/String;)V

    return-void

    .line 610
    :cond_33
    invoke-direct {p0, p2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->getPoliciesAwaitingCallback(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    .line 611
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_41

    .line 612
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processNextRequestIfPossible(Ljava/lang/String;)V

    return-void

    .line 614
    :cond_41
    new-instance v0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;

    invoke-direct {v0, p2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;-><init>(Ljava/util/List;)V

    .line 615
    iget-object p2, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPendingCallbacks:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 616
    iget-object p2, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;)V

    const-wide/16 p0, 0x5dc

    invoke-virtual {p2, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private queueRequestOnAllIfaces(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;)V
    .registers 7

    .line 404
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 405
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getInternetConnectivityClientModeManagers()Ljava/util/List;

    move-result-object v0

    .line 406
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_19

    .line 408
    iget-object p0, p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->callback:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;

    iget-object p1, p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->policiesToAdd:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;->sendResult(II)V

    return-void

    .line 414
    :cond_19
    iget v1, p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->requestType:I

    if-nez v1, :cond_3c

    .line 415
    iget-object v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPolicyTrackingTable:Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;

    iget-object v2, p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->policiesToAdd:Ljava/util/List;

    iget v3, p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->requesterUid:I

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->addPolicies(Ljava/util/List;I)Ljava/util/List;

    move-result-object v1

    .line 417
    iget-object v2, p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->policiesToAdd:Ljava/util/List;

    .line 418
    invoke-direct {p0, v2, v1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->filterPoliciesByStatusList(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 419
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_39

    .line 422
    iget-object p0, p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->callback:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationCallback;->sendResult(Ljava/util/List;)V

    return-void

    .line 425
    :cond_39
    iput-object v1, p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->initialStatusList:Ljava/util/List;

    goto :goto_82

    :cond_3c
    const/4 v2, 0x1

    if-ne v1, v2, :cond_82

    .line 427
    iget-object v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPolicyTrackingTable:Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;

    iget-object v2, p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->policyIdsToRemove:Ljava/util/List;

    iget v3, p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->requesterUid:I

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->translatePolicyIds(Ljava/util/List;I)Ljava/util/List;

    move-result-object v1

    .line 429
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_50

    goto :goto_9a

    .line 433
    :cond_50
    iget-object v2, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPolicyTrackingTable:Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;

    iget-object v3, p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->policyIdsToRemove:Ljava/util/List;

    iget v4, p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->requesterUid:I

    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->removePolicies(Ljava/util/List;I)V

    .line 435
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 436
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_62
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-byte v3, v3

    .line 437
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_62

    .line 439
    :cond_7b
    iput-object v2, p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->virtualPolicyIdsToRemove:Ljava/util/List;

    .line 442
    iget v1, p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->requesterUid:I

    invoke-direct {p0, v1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->unregisterDeathHandlerIfNeeded(I)V

    .line 445
    :cond_82
    :goto_82
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_86
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ClientModeManager;

    .line 446
    invoke-interface {v1}, Lcom/android/server/wifi/ActiveModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->queueRequestOnIface(Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;)V

    goto :goto_86

    :cond_9a
    :goto_9a
    return-void
.end method

.method private queueRequestOnIface(Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;)V
    .registers 5

    .line 451
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPerIfaceRequestQueue:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 452
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPerIfaceRequestQueue:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 454
    :cond_12
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPerIfaceRequestQueue:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private registerDeathHandlerIfNeeded(ILandroid/os/IBinder;)V
    .registers 5

    .line 718
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApplicationUidToBinderMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_15

    .line 721
    :cond_d
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPolicyTrackingTable:Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->tableContainsUid(I)Z

    move-result v0

    if-nez v0, :cond_16

    :goto_15
    return-void

    .line 727
    :cond_16
    :try_start_16
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApplicationDeathRecipient:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;

    const/4 v1, 0x0

    invoke-interface {p2, v0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 728
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApplicationBinderToUidMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 729
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApplicationUidToBinderMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 731
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Exception occurred while linking to death: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ApplicationQosPolicyRequestHandler"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private unregisterDeathHandlerIfNeeded(I)V
    .registers 5

    .line 740
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApplicationUidToBinderMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_15

    .line 743
    :cond_d
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPolicyTrackingTable:Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->tableContainsUid(I)Z

    move-result v0

    if-eqz v0, :cond_16

    :goto_15
    return-void

    .line 748
    :cond_16
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApplicationUidToBinderMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 749
    iget-object v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApplicationDeathRecipient:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApplicationDeathRecipient;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 750
    iget-object v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApplicationBinderToUidMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 751
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mApplicationUidToBinderMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method protected divideRequestIntoBatches(Ljava/util/List;)Ljava/util/List;
    .registers 6

    .line 495
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 497
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    sget v1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->MAX_POLICIES_PER_TRANSACTION:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    :goto_10
    if-ge v1, v0, :cond_26

    .line 499
    invoke-interface {p1, v1, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 500
    sget v2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->MAX_POLICIES_PER_TRANSACTION:I

    add-int/2addr v1, v2

    .line 501
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v0, v2

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_10

    :cond_26
    return-object p0
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 273
    iput-boolean p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public isFeatureEnabled()Z
    .registers 2

    .line 304
    invoke-direct {p0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->isEnabledInOverlay()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-direct {p0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->isSupportedInHal()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method protected logApCallbackMockable(Ljava/lang/String;Ljava/util/List;)V
    .registers 5

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Received AP callback on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", size="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ApplicationQosPolicyRequestHandler"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    iget-boolean p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_4a

    .line 281
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$$ExternalSyntheticLambda0;-><init>()V

    .line 282
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 284
    invoke-interface {p0}, Ljava/util/stream/Stream;->count()J

    move-result-wide p0

    .line 285
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "AP accepted "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " policies"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4a
    return-void
.end method

.method protected processSynchronousHalResponse(Ljava/util/List;Ljava/util/List;Ljava/util/List;I)Ljava/util/List;
    .registers 10

    .line 691
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 692
    :goto_7
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_45

    .line 693
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_1a

    goto :goto_42

    .line 698
    :cond_1a
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;

    iget v3, v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;->statusCode:I

    invoke-static {v3}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->halToWifiManagerSyncStatus(I)I

    move-result v3

    if-eqz v3, :cond_39

    .line 700
    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/QosPolicyParams;

    invoke-virtual {v4}, Landroid/net/wifi/QosPolicyParams;->getPolicyId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 702
    :cond_39
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p1, v1, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    :goto_42
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 706
    :cond_45
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_50

    .line 708
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPolicyTrackingTable:Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;

    invoke-virtual {p0, v0, p4}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->removePolicies(Ljava/util/List;I)V

    :cond_50
    return-object p1
.end method

.method public queueAddRequest(Ljava/util/List;Landroid/net/wifi/IListListener;Landroid/os/IBinder;I)V
    .registers 14

    .line 316
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Queueing add request. size="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ApplicationQosPolicyRequestHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    invoke-direct {p0, p1, p4}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->logMetricsForRequestedPolicies(Ljava/util/List;I)V

    .line 318
    new-instance v2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v4, p1

    move-object v6, p2

    move-object v7, p3

    move v8, p4

    invoke-direct/range {v2 .. v8}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;-><init>(ILjava/util/List;Ljava/util/List;Landroid/net/wifi/IListListener;Landroid/os/IBinder;I)V

    .line 320
    invoke-direct {p0, v2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->queueRequestOnAllIfaces(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;)V

    .line 321
    invoke-direct {p0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processNextRequestOnAllIfacesIfPossible()V

    return-void
.end method

.method public queueAllPoliciesOnIface(Ljava/lang/String;Z)V
    .registers 15

    .line 367
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPolicyTrackingTable:Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;

    const/4 v1, 0x0

    .line 368
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->getAllPolicies(Z)Ljava/util/List;

    move-result-object v0

    .line 369
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_17

    if-eqz p2, :cond_17

    .line 370
    iget-object p2, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPolicyTrackingTable:Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;

    invoke-virtual {p2, v3}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->getAllPolicies(Z)Ljava/util/List;

    move-result-object p2

    goto :goto_19

    :cond_17
    sget-object p2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 371
    :goto_19
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v2, v4

    .line 373
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Queueing all policies on iface="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ". numPolicies="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ApplicationQosPolicyRequestHandler"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " policies contain QosCharacteristics"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v2, :cond_58

    return-void

    .line 381
    :cond_58
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 382
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6a

    .line 383
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->divideRequestIntoBatches(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 385
    :cond_6a
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_77

    .line 386
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->divideRequestIntoBatches(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    invoke-interface {v2, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 390
    :cond_77
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p2

    move v0, v1

    :goto_7c
    if-ge v0, p2, :cond_a1

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v0, v0, 0x1

    move-object v7, v4

    check-cast v7, Ljava/util/List;

    .line 391
    new-instance v5, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;

    const/4 v10, 0x0

    const/4 v11, -0x1

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v5 .. v11}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;-><init>(ILjava/util/List;Ljava/util/List;Landroid/net/wifi/IListListener;Landroid/os/IBinder;I)V

    .line 395
    iput-boolean v3, v5, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->processedOnAnyIface:Z

    .line 397
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v4

    .line 396
    invoke-direct {p0, v4, v1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->generateStatusList(II)Ljava/util/List;

    move-result-object v4

    iput-object v4, v5, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;->initialStatusList:Ljava/util/List;

    .line 398
    invoke-direct {p0, p1, v5}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->queueRequestOnIface(Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;)V

    goto :goto_7c

    .line 400
    :cond_a1
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processNextRequestIfPossible(Ljava/lang/String;)V

    return-void
.end method

.method public queueRemoveAllRequest(I)V
    .registers 11

    .line 344
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->mPolicyTrackingTable:Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->getAllPolicyIdsOwnedByUid(I)Ljava/util/List;

    move-result-object v0

    .line 345
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Queueing removeAll request. numOwnedPolicies="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ApplicationQosPolicyRequestHandler"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_24

    return-void

    .line 350
    :cond_24
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->divideRequestIntoBatches(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 351
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_47

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Ljava/util/List;

    .line 352
    new-instance v2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    move v8, p1

    invoke-direct/range {v2 .. v8}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;-><init>(ILjava/util/List;Ljava/util/List;Landroid/net/wifi/IListListener;Landroid/os/IBinder;I)V

    .line 354
    invoke-direct {p0, v2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->queueRequestOnAllIfaces(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;)V

    goto :goto_2c

    .line 356
    :cond_47
    invoke-direct {p0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processNextRequestOnAllIfacesIfPossible()V

    return-void
.end method

.method public queueRemoveRequest(Ljava/util/List;I)V
    .registers 12

    .line 331
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Queueing remove request. size="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ApplicationQosPolicyRequestHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    new-instance v2, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object v5, p1

    move v8, p2

    invoke-direct/range {v2 .. v8}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;-><init>(ILjava/util/List;Ljava/util/List;Landroid/net/wifi/IListListener;Landroid/os/IBinder;I)V

    .line 334
    invoke-direct {p0, v2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->queueRequestOnAllIfaces(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$QueuedRequest;)V

    .line 335
    invoke-direct {p0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->processNextRequestOnAllIfacesIfPossible()V

    return-void
.end method
