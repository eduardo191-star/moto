.class public Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;
.super Ljava/lang/Object;
.source "NetworkAgentInfo.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$AgentDeathMonitor;,
        Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;,
        Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;
    }
.end annotation


# static fields
.field public static final EVENT_AGENT_DISCONNECTED:I = 0x3eb

.field public static final EVENT_AGENT_REGISTERED:I = 0x3ea

.field public static final EVENT_NETWORK_LINGER_COMPLETE:I = 0x3e9

.field private static final TAG:Ljava/lang/String;


# instance fields
.field public capportApiData:Landroid/net/CaptivePortalData;

.field public final clatd:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;

.field public final creatorUid:I

.field public volatile declaredUnderlyingNetworks:[Landroid/net/Network;

.field public final factorySerialNumber:I

.field public lastRoamTime:J

.field public linkProperties:Landroid/net/LinkProperties;

.field public localNetworkConfig:Landroid/net/connectivity/android/net/LocalNetworkConfig;

.field private mAvoidUnvalidated:J

.field private final mCaptivePortalDelegateUids:Landroid/util/ArrayMap;

.field private final mConnService:Landroid/net/connectivity/com/android/server/ConnectivityService;

.field private final mConnServiceDeps:Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

.field private mConnectedTime:J

.field private mConnectivityReport:Landroid/net/ConnectivityDiagnosticsManager$ConnectivityReport;

.field private final mContext:Landroid/content/Context;

.field private mCreatedTime:J

.field private final mCreationTime:J

.field private mCurrentCaptivePortalDetectedTime:J

.field private mCurrentValidationTime:J

.field private final mDeathMonitor:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$AgentDeathMonitor;

.field private mDeclaredCapabilitiesUnsanitized:Landroid/net/NetworkCapabilities;

.field private mDestroyedTime:J

.field private final mDnsResolver:Landroid/net/connectivity/android/net/IDnsResolver;

.field private mFirstCaptivePortalDetectedTime:J

.field private mFirstEvaluationConcludedTime:J

.field private mFirstValidationTime:J

.field private final mHandler:Landroid/os/Handler;

.field private final mHasAutomotiveFeature:Z

.field private mInactive:Z

.field private mInactivityExpiryMs:J

.field private mInactivityMessage:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

.field private final mInactivityTimerForRequest:Landroid/util/SparseArray;

.field private final mInactivityTimers:Ljava/util/SortedSet;

.field private final mIsAppSpecificNetwork:Z

.field private mLingerDurationMs:I

.field private final mMessagesPendingRegistration:Ljava/util/ArrayList;

.field private final mNetd:Landroid/net/connectivity/android/net/INetd;

.field private volatile mNetworkMonitor:Landroid/net/connectivity/android/net/NetworkMonitorManager;

.field private final mNetworkRequests:Landroid/util/SparseArray;

.field private mNumBackgroundNetworkRequests:I

.field private mNumRequestNetworkRequests:I

.field private mPartialConnectivityTime:J

.field private final mQosCallbackTracker:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

.field private final mRegistry:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;

.field private mScore:Landroid/net/connectivity/com/android/server/connectivity/FullScore;

.field public final network:Landroid/net/Network;

.field public final networkAgent:Landroid/net/INetworkAgent;

.field public final networkAgentConfig:Landroid/net/NetworkAgentConfig;

.field public networkAgentPortalData:Landroid/net/CaptivePortalData;

.field public networkCapabilities:Landroid/net/NetworkCapabilities;

.field public networkInfo:Landroid/net/NetworkInfo;

.field public teardownDelayMs:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmQosCallbackTracker(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mQosCallbackTracker:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScore(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Landroid/net/connectivity/com/android/server/connectivity/FullScore;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mScore:Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifyDisconnected(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->notifyDisconnected()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 658
    const-class v0, Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/net/INetworkAgent;Landroid/net/Network;Landroid/net/NetworkInfo;Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/android/net/LocalNetworkConfig;Landroid/net/NetworkScore;Landroid/content/Context;Landroid/os/Handler;Landroid/net/NetworkAgentConfig;Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/android/net/IDnsResolver;IIZILandroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;)V
    .registers 27

    move-object/from16 v0, p9

    move-object/from16 v1, p12

    move-object/from16 v2, p13

    move-object/from16 v3, p19

    .line 679
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 603
    new-instance v4, Ljava/util/TreeSet;

    invoke-direct {v4}, Ljava/util/TreeSet;-><init>()V

    iput-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimers:Ljava/util/SortedSet;

    .line 606
    new-instance v4, Landroid/util/SparseArray;

    invoke-direct {v4}, Landroid/util/SparseArray;-><init>()V

    iput-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimerForRequest:Landroid/util/SparseArray;

    .line 609
    new-instance v4, Landroid/util/ArrayMap;

    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    iput-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCaptivePortalDelegateUids:Landroid/util/ArrayMap;

    .line 633
    new-instance v4, Landroid/util/SparseArray;

    invoke-direct {v4}, Landroid/util/SparseArray;-><init>()V

    iput-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNetworkRequests:Landroid/util/SparseArray;

    const/4 v4, 0x0

    .line 636
    iput v4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNumRequestNetworkRequests:I

    .line 639
    iput v4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNumBackgroundNetworkRequests:I

    .line 647
    new-instance v5, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$AgentDeathMonitor;

    const/4 v6, 0x0

    invoke-direct {v5, p0, v6}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$AgentDeathMonitor;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo-IA;)V

    iput-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mDeathMonitor:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$AgentDeathMonitor;

    .line 654
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mMessagesPendingRegistration:Ljava/util/ArrayList;

    .line 680
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 681
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 682
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 683
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 684
    invoke-static {p8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 685
    invoke-static/range {p10 .. p10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 686
    invoke-static/range {p18 .. p18}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 687
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    .line 688
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    .line 689
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkInfo:Landroid/net/NetworkInfo;

    .line 690
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    .line 691
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 692
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->localNetworkConfig:Landroid/net/connectivity/android/net/LocalNetworkConfig;

    move-object/from16 p1, p10

    .line 693
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    move-object/from16 p1, p11

    .line 694
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mConnService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    .line 695
    iput-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mConnServiceDeps:Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    .line 696
    invoke-virtual {p0, p7}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->setScore(Landroid/net/NetworkScore;)V

    .line 697
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;

    invoke-direct {p1, p0, v1, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/android/net/IDnsResolver;Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->clatd:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;

    .line 698
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 699
    iput-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mDnsResolver:Landroid/net/connectivity/android/net/IDnsResolver;

    .line 700
    iput-object p8, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mContext:Landroid/content/Context;

    .line 701
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    .line 702
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;

    invoke-direct {p2, p0, v0, v6}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo-IA;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mRegistry:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;

    move/from16 p2, p14

    .line 703
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->factorySerialNumber:I

    move/from16 p2, p15

    .line 704
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->creatorUid:I

    move/from16 p2, p16

    .line 705
    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mIsAppSpecificNetwork:Z

    move/from16 p2, p17

    .line 706
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mLingerDurationMs:I

    move-object/from16 p2, p18

    .line 707
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mQosCallbackTracker:Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    .line 708
    invoke-virtual {p5}, Landroid/net/NetworkCapabilities;->getUnderlyingNetworks()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_a6

    .line 709
    invoke-virtual {p5}, Landroid/net/NetworkCapabilities;->getUnderlyingNetworks()Ljava/util/List;

    move-result-object p2

    new-array p3, v4, [Landroid/net/Network;

    invoke-interface {p2, p3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    move-object v6, p2

    check-cast v6, [Landroid/net/Network;

    .line 710
    :cond_a6
    iput-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->declaredUnderlyingNetworks:[Landroid/net/Network;

    .line 711
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iput-wide p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCreationTime:J

    .line 713
    invoke-virtual {p8}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string p2, "android.hardware.type.automotive"

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHasAutomotiveFeature:Z

    return-void
.end method

.method private static areAllowedUidsAcceptableFromNetworkAgent(Landroid/net/NetworkCapabilities;ZLandroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)Z
    .registers 7

    .line 1773
    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->hasAllowedUids()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 1776
    :cond_8
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->isAtLeastT()Z

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_10

    return v0

    :cond_10
    const/16 p2, 0xd

    .line 1779
    invoke-virtual {p0, p2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p2

    if-eqz p2, :cond_19

    return v0

    :cond_19
    const/4 p2, 0x7

    .line 1783
    invoke-virtual {p0, p2}, Landroid/net/NetworkCapabilities;->hasSingleTransport(I)Z

    move-result v2

    if-eqz v2, :cond_21

    return v1

    :cond_21
    const/4 v2, 0x3

    .line 1785
    invoke-virtual {p0, v2}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v2

    if-eqz v2, :cond_3b

    if-eqz p1, :cond_2b

    return v1

    .line 1790
    :cond_2b
    invoke-virtual {p0, p2}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p1

    if-eqz p1, :cond_3a

    const/16 p1, 0xc

    invoke-virtual {p0, p1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-nez p0, :cond_3a

    return v1

    :cond_3a
    return v0

    :cond_3b
    if-eqz p3, :cond_68

    .line 1799
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasSingleTransportBesidesTest(I)Z

    move-result p1

    if-nez p1, :cond_49

    .line 1800
    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasSingleTransportBesidesTest(I)Z

    move-result p1

    if-eqz p1, :cond_68

    .line 1801
    :cond_49
    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getAllowedUidsNoCopy()Landroid/util/ArraySet;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/ArraySet;->size()I

    move-result p1

    if-ne v1, p1, :cond_68

    .line 1803
    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getAllowedUidsNoCopy()Landroid/util/ArraySet;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 1802
    invoke-virtual {p3, p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->isCarrierServiceUidForNetworkCapabilities(ILandroid/net/NetworkCapabilities;)Z

    move-result p0

    if-eqz p0, :cond_68

    return v1

    :cond_68
    return v0
.end method

.method private maybeUnlinkDeathMonitor()V
    .registers 3

    .line 798
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {v0}, Landroid/net/INetworkAgent;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mDeathMonitor:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$AgentDeathMonitor;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_c
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_c} :catch_c

    :catch_c
    return-void
.end method

.method private notifyDisconnected()V
    .registers 3

    .line 808
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x3eb

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public static restrictCapabilitiesFromNetworkAgent(Landroid/net/NetworkCapabilities;IZLandroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)V
    .registers 6

    const/4 v0, 0x7

    .line 1625
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1626
    invoke-virtual {p0, p1}, Landroid/net/NetworkCapabilities;->restrictCapabilitiesForTestNetwork(I)V

    .line 1628
    :cond_a
    invoke-static {p0, p2, p3, p4}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->areAllowedUidsAcceptableFromNetworkAgent(Landroid/net/NetworkCapabilities;ZLandroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)Z

    move-result p1

    if-nez p1, :cond_18

    .line 1630
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    invoke-virtual {p0, p1}, Landroid/net/NetworkCapabilities;->setAllowedUids(Ljava/util/Set;)V

    :cond_18
    return-void
.end method

.method private setAllowBypassPrivateDnsOnNetwork(ZII)I
    .registers 4

    .line 1648
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mDnsResolver:Landroid/net/connectivity/android/net/IDnsResolver;

    invoke-interface {p0, p3, p2, p1}, Landroid/net/connectivity/android/net/IDnsResolver;->setAllowBypassPrivateDnsOnNetwork(IIZ)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_b
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_5} :catch_7

    const/4 p0, 0x0

    return p0

    :catch_7
    move-exception p0

    .line 1654
    iget p0, p0, Landroid/os/ServiceSpecificException;->errorCode:I

    return p0

    .line 1652
    :catch_b
    sget p0, Landroid/system/OsConstants;->EIO:I

    return p0
.end method

.method private setAllowBypassVpnOnNetwork(ZII)I
    .registers 4

    .line 1636
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {p0, p1, p2, p3}, Landroid/net/connectivity/android/net/INetd;->networkAllowBypassVpnOnNetwork(ZII)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_b
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_5} :catch_7

    const/4 p0, 0x0

    return p0

    :catch_7
    move-exception p0

    .line 1642
    iget p0, p0, Landroid/os/ServiceSpecificException;->errorCode:I

    return p0

    .line 1640
    :catch_b
    sget p0, Landroid/system/OsConstants;->EIO:I

    return p0
.end method

.method public static toShortString(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Ljava/lang/String;
    .registers 1

    if-eqz p0, :cond_7

    .line 1859
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    const-string p0, "[null]"

    return-object p0
.end method

.method private updateRequestCounts(ZLandroid/net/NetworkRequest;)V
    .registers 5

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, -0x1

    .line 1194
    :goto_5
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$2;->$SwitchMap$android$net$NetworkRequest$Type:[I

    iget-object v1, p2, Landroid/net/NetworkRequest;->type:Landroid/net/NetworkRequest$Type;

    invoke-virtual {v1}, Landroid/net/NetworkRequest$Type;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_3a

    .line 1213
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unhandled request type "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Landroid/net/NetworkRequest;->type:Landroid/net/NetworkRequest$Type;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :pswitch_27
    return-void

    .line 1201
    :pswitch_28
    iget p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNumRequestNetworkRequests:I

    add-int/2addr p2, p1

    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNumRequestNetworkRequests:I

    .line 1202
    iget p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNumBackgroundNetworkRequests:I

    add-int/2addr p2, p1

    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNumBackgroundNetworkRequests:I

    return-void

    .line 1197
    :pswitch_33
    iget p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNumRequestNetworkRequests:I

    add-int/2addr p2, p1

    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNumRequestNetworkRequests:I

    return-void

    nop

    :pswitch_data_3a
    .packed-switch 0x1
        :pswitch_33
        :pswitch_33
        :pswitch_28
        :pswitch_27
        :pswitch_27
        :pswitch_27
        :pswitch_27
    .end packed-switch
.end method

.method private yieldToBadWiFi()Z
    .registers 3

    .line 1126
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mConnService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->avoidBadWifi()Z

    move-result p0

    if-nez p0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    return v1
.end method


# virtual methods
.method public addRequest(Landroid/net/NetworkRequest;)Z
    .registers 7

    .line 1224
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 1225
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNetworkRequests:Landroid/util/SparseArray;

    iget v1, p1, Landroid/net/NetworkRequest;->requestId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkRequest;

    const/4 v1, 0x0

    if-ne v0, p1, :cond_13

    return v1

    :cond_13
    if-eqz v0, :cond_2b

    .line 1230
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    .line 1231
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {p1, v0, v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 1230
    const-string v4, "Duplicate requestId for %s and %s on %s"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1232
    invoke-direct {p0, v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->updateRequestCounts(ZLandroid/net/NetworkRequest;)V

    .line 1234
    :cond_2b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNetworkRequests:Landroid/util/SparseArray;

    iget v1, p1, Landroid/net/NetworkRequest;->requestId:I

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v0, 0x1

    .line 1235
    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->updateRequestCounts(ZLandroid/net/NetworkRequest;)V

    return v0
.end method

.method public captivePortalDetected()Z
    .registers 5

    const-wide/16 v0, 0x0

    .line 388
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCurrentCaptivePortalDetectedTime:J

    cmp-long p0, v0, v2

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public clearCaptivePortalDelegateUids()V
    .registers 1

    .line 1669
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCaptivePortalDelegateUids:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->clear()V

    return-void
.end method

.method public clearInactivityState()V
    .registers 2

    .line 1563
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityMessage:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    if-eqz v0, :cond_a

    .line 1564
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/WakeupMessage;->cancel()V

    const/4 v0, 0x0

    .line 1565
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityMessage:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    .line 1567
    :cond_a
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimers:Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/SortedSet;->clear()V

    .line 1568
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimerForRequest:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 1570
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->updateInactivityTimer()V

    const/4 v0, 0x0

    .line 1571
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactive:Z

    return-void
.end method

.method public connService()Landroid/net/connectivity/com/android/server/ConnectivityService;
    .registers 1

    .line 1130
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mConnService:Landroid/net/connectivity/com/android/server/ConnectivityService;

    return-object p0
.end method

.method public disconnect()V
    .registers 4

    .line 786
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {v0}, Landroid/net/INetworkAgent;->onDisconnected()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_e

    :catch_6
    move-exception v0

    .line 788
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string v2, "Error disconnecting NetworkAgent"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 792
    :goto_e
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->notifyDisconnected()V

    .line 793
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->maybeUnlinkDeathMonitor()V

    return-void
.end method

.method public dumpInactivityTimers(Ljava/io/PrintWriter;)V
    .registers 3

    .line 1575
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimers:Ljava/util/SortedSet;

    invoke-interface {p0}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;

    .line 1576
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public dumpNat464Xlat(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 2

    .line 1586
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->clatd:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->dump(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V

    return-void
.end method

.method public everCaptivePortalDetected()Z
    .registers 5

    const-wide/16 v0, 0x0

    .line 383
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mFirstCaptivePortalDetectedTime:J

    cmp-long p0, v0, v2

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public everConnected()Z
    .registers 5

    .line 254
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mConnectedTime:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public everValidated()Z
    .registers 5

    const-wide/16 v0, 0x0

    .line 319
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mFirstValidationTime:J

    cmp-long p0, v0, v2

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public declared-synchronized getAndSetNetworkCapabilities(Landroid/net/NetworkCapabilities;)Landroid/net/NetworkCapabilities;
    .registers 4

    monitor-enter p0

    .line 1114
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 1115
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 1116
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->updateScoreForNetworkAgentUpdate()V

    .line 1117
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNetworkMonitor:Landroid/net/connectivity/android/net/NetworkMonitorManager;

    if-eqz v1, :cond_12

    .line 1119
    invoke-virtual {v1, p1}, Landroid/net/connectivity/android/net/NetworkMonitorManager;->notifyNetworkCapabilitiesChanged(Landroid/net/NetworkCapabilities;)Z
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_10

    goto :goto_12

    :catchall_10
    move-exception p1

    goto :goto_14

    .line 1121
    :cond_12
    :goto_12
    monitor-exit p0

    return-object v0

    :goto_14
    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_10

    throw p1
.end method

.method public getAvoidUnvalidated()J
    .registers 3

    .line 358
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mAvoidUnvalidated:J

    return-wide v0
.end method

.method public getCapsNoCopy()Landroid/net/NetworkCapabilities;
    .registers 1

    .line 1347
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    return-object p0
.end method

.method public getCaptivePortalDelegateUids()Ljava/util/Set;
    .registers 2

    .line 1662
    new-instance v0, Landroid/util/ArraySet;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCaptivePortalDelegateUids:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getClatv4SrcAddress()Ljava/net/Inet4Address;
    .registers 1

    .line 1158
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->clatd:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->getClatv4SrcAddress()Ljava/net/Inet4Address;

    move-result-object p0

    return-object p0
.end method

.method public getClatv6SrcAddress()Ljava/net/Inet6Address;
    .registers 1

    .line 1150
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->clatd:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->getClatv6SrcAddress()Ljava/net/Inet6Address;

    move-result-object p0

    return-object p0
.end method

.method public getConnectedTime()J
    .registers 3

    .line 260
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mConnectedTime:J

    return-wide v0
.end method

.method public getConnectivityReport()Landroid/net/ConnectivityDiagnosticsManager$ConnectivityReport;
    .registers 1

    .line 1610
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mConnectivityReport:Landroid/net/ConnectivityDiagnosticsManager$ConnectivityReport;

    return-object p0
.end method

.method public getCreatedTime()J
    .registers 3

    .line 236
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCreatedTime:J

    return-wide v0
.end method

.method public getCurrentValidationTime()J
    .registers 3

    .line 325
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCurrentValidationTime:J

    return-wide v0
.end method

.method public getDeclaredCapabilitiesSanitized(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)Landroid/net/NetworkCapabilities;
    .registers 7

    .line 503
    new-instance v0, Landroid/net/NetworkCapabilities;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mDeclaredCapabilitiesUnsanitized:Landroid/net/NetworkCapabilities;

    invoke-direct {v0, v1}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    .line 504
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->hasConnectivityManagedCapability()Z

    move-result v1

    if-eqz v1, :cond_28

    .line 505
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "BUG: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " has CS-managed capability."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->removeAllForbiddenCapabilities()Landroid/net/NetworkCapabilities;

    .line 508
    :cond_28
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v1}, Landroid/net/NetworkCapabilities;->getOwnerUid()I

    move-result v1

    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getOwnerUid()I

    move-result v2

    const-string v3, " to "

    if-eq v1, v2, :cond_6c

    .line 509
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": ignoring attempt to change owner from "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 510
    invoke-virtual {v4}, Landroid/net/NetworkCapabilities;->getOwnerUid()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getOwnerUid()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 509
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v1}, Landroid/net/NetworkCapabilities;->getOwnerUid()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->setOwnerUid(I)Landroid/net/NetworkCapabilities;

    .line 513
    :cond_6c
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mIsAppSpecificNetwork:Z

    if-eqz v1, :cond_e2

    .line 514
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v1}, Landroid/net/NetworkCapabilities;->getUids()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getUids()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b6

    .line 515
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": ignoring attempt to change uid from "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 516
    invoke-virtual {v4}, Landroid/net/NetworkCapabilities;->getUids()Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getUids()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 515
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v1}, Landroid/net/NetworkCapabilities;->getUids()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->setUids(Ljava/util/Set;)Landroid/net/NetworkCapabilities;

    :cond_b6
    const/16 v1, 0xd

    .line 519
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    if-eqz v2, :cond_e2

    .line 520
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": ignoring attempt to add "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 521
    invoke-static {v1}, Landroid/net/NetworkCapabilities;->capabilityNameOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 520
    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->removeCapability(I)Landroid/net/NetworkCapabilities;

    .line 525
    :cond_e2
    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->creatorUid:I

    iget-boolean v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHasAutomotiveFeature:Z

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mConnServiceDeps:Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    invoke-static {v0, v1, v2, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->restrictCapabilitiesFromNetworkAgent(Landroid/net/NetworkCapabilities;IZLandroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)V

    return-object v0
.end method

.method public getFirstEvaluationConcludedTime()J
    .registers 3

    .line 429
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mFirstEvaluationConcludedTime:J

    return-wide v0
.end method

.method public getFirstValidationTime()J
    .registers 3

    .line 331
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mFirstValidationTime:J

    return-wide v0
.end method

.method public getInactivityExpiry()J
    .registers 3

    .line 1480
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityExpiryMs:J

    return-wide v0
.end method

.method public getNetworkStateSnapshot()Landroid/net/NetworkStateSnapshot;
    .registers 8

    .line 1415
    monitor-enter p0

    .line 1418
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    if-eqz v0, :cond_b

    .line 1419
    iget-object v0, v0, Landroid/net/NetworkAgentConfig;->subscriberId:Ljava/lang/String;

    :goto_7
    move-object v5, v0

    goto :goto_d

    :catchall_9
    move-exception v0

    goto :goto_2a

    :cond_b
    const/4 v0, 0x0

    goto :goto_7

    .line 1420
    :goto_d
    new-instance v1, Landroid/net/NetworkStateSnapshot;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    new-instance v3, Landroid/net/NetworkCapabilities;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-direct {v3, v0}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    new-instance v4, Landroid/net/LinkProperties;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-direct {v4, v0}, Landroid/net/LinkProperties;-><init>(Landroid/net/LinkProperties;)V

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkInfo:Landroid/net/NetworkInfo;

    .line 1421
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v6

    invoke-direct/range {v1 .. v6}, Landroid/net/NetworkStateSnapshot;-><init>(Landroid/net/Network;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Ljava/lang/String;I)V

    monitor-exit p0

    return-object v1

    .line 1422
    :goto_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_9

    throw v0
.end method

.method public getRegistry()Landroid/net/INetworkAgentRegistry;
    .registers 1

    .line 1182
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mRegistry:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;

    return-object p0
.end method

.method public getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;
    .registers 1

    .line 1352
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mScore:Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    return-object p0
.end method

.method public getValidatedScoreable()Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;
    .registers 2

    .line 1399
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$1;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-object v0
.end method

.method public handler()Landroid/os/Handler;
    .registers 1

    .line 1138
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public isBackgroundNetwork()Z
    .registers 2

    .line 1309
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isVPN()Z

    move-result v0

    if-nez v0, :cond_18

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->numForegroundNetworkRequests()I

    move-result v0

    if-nez v0, :cond_18

    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNumBackgroundNetworkRequests:I

    if-lez v0, :cond_18

    .line 1310
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isLingering()Z

    move-result p0

    if-nez p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method public isCreated()Z
    .registers 5

    .line 231
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCreatedTime:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public isCurrentUidDelegate(Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;I)Z
    .registers 4

    .line 1676
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCaptivePortalDelegateUids:Landroid/util/ArrayMap;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne p2, p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public isDestroyed()Z
    .registers 5

    const-wide/16 v0, 0x0

    .line 275
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mDestroyedTime:J

    cmp-long p0, v0, v2

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public isInactive()Z
    .registers 1

    .line 1521
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactive:Z

    return p0
.end method

.method public isLingering()Z
    .registers 2

    .line 1525
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactive:Z

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isNascent()Z

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public isLocalNetwork()Z
    .registers 2

    .line 1332
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    const/16 v0, 0x24

    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    return p0
.end method

.method public isNascent()Z
    .registers 3

    .line 1558
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactive:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimers:Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/SortedSet;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1b

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimers:Ljava/util/SortedSet;

    .line 1559
    invoke-interface {p0}, Ljava/util/SortedSet;->first()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->requestId:I

    const/4 v0, -0x1

    if-ne p0, v0, :cond_1b

    return v1

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method public isSatisfyingRequest(I)Z
    .registers 2

    .line 1257
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNetworkRequests:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public isVPN()Z
    .registers 2

    .line 1327
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    return p0
.end method

.method public isValidated()Z
    .registers 5

    const-wide/16 v0, 0x0

    .line 309
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCurrentValidationTime:J

    cmp-long p0, v0, v2

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public lingerRequest(IJ)V
    .registers 11

    .line 1459
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mLingerDurationMs:I

    int-to-long v5, v0

    move-object v1, p0

    move v2, p1

    move-wide v3, p2

    invoke-virtual/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->lingerRequest(IJJ)V

    return-void
.end method

.method public lingerRequest(IJJ)V
    .registers 9

    .line 1436
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimerForRequest:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2a

    .line 1440
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": request "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " already lingered"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2a
    add-long/2addr p2, p4

    .line 1443
    new-instance p4, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;

    invoke-direct {p4, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;-><init>(IJ)V

    .line 1445
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimers:Ljava/util/SortedSet;

    invoke-interface {p2, p4}, Ljava/util/SortedSet;->add(Ljava/lang/Object;)Z

    .line 1446
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimerForRequest:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, p4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public maybeEnqueueMessage(Landroid/os/Message;)Z
    .registers 3

    .line 773
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 774
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNetworkMonitor:Landroid/net/connectivity/android/net/NetworkMonitorManager;

    if-eqz v0, :cond_b

    const/4 p0, 0x0

    return p0

    .line 775
    :cond_b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 776
    invoke-virtual {v0, p1}, Landroid/os/Message;->copyFrom(Landroid/os/Message;)V

    .line 777
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mMessagesPendingRegistration:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x1

    return p0
.end method

.method public maybeLogDifferences(Landroid/net/connectivity/com/android/server/connectivity/FullScore;)V
    .registers 5

    .line 1384
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mScore:Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->describeDifferencesFrom(Landroid/net/connectivity/com/android/server/connectivity/FullScore;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_25

    .line 1386
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Update score for net "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " : "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25
    return-void
.end method

.method public netAgentConfig()Landroid/net/NetworkAgentConfig;
    .registers 1

    .line 1134
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    return-object p0
.end method

.method public network()Landroid/net/Network;
    .registers 1

    .line 1142
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    return-object p0
.end method

.method public networkMonitor()Landroid/net/connectivity/android/net/NetworkMonitorManager;
    .registers 1

    .line 1175
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNetworkMonitor:Landroid/net/connectivity/android/net/NetworkMonitorManager;

    return-object p0
.end method

.method public notifyRegistered(Landroid/net/connectivity/android/net/INetworkMonitor;)V
    .registers 6

    .line 730
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 731
    new-instance v0, Landroid/net/connectivity/android/net/NetworkMonitorManager;

    invoke-direct {v0, p1}, Landroid/net/connectivity/android/net/NetworkMonitorManager;-><init>(Landroid/net/connectivity/android/net/INetworkMonitor;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNetworkMonitor:Landroid/net/connectivity/android/net/NetworkMonitorManager;

    const/16 p1, 0x3ea

    const/4 v0, 0x0

    .line 733
    :try_start_f
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {v1}, Landroid/net/INetworkAgent;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mDeathMonitor:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$AgentDeathMonitor;

    invoke-interface {v1, v2, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 734
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {v1}, Landroid/net/INetworkAgent;->onRegistered()V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_1f} :catch_2a

    .line 743
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v2, v0, p0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void

    :catch_2a
    move-exception v1

    .line 736
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string v3, "Error registering NetworkAgent"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 737
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->maybeUnlinkDeathMonitor()V

    .line 738
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, p1, v0, v0, p0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 739
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public numBackgroundNetworkRequests()I
    .registers 1

    .line 1282
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNumBackgroundNetworkRequests:I

    return p0
.end method

.method public numForegroundNetworkRequests()I
    .registers 2

    .line 1289
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNumRequestNetworkRequests:I

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNumBackgroundNetworkRequests:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public numNetworkRequests()I
    .registers 2

    .line 1296
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 1297
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNetworkRequests:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result p0

    return p0
.end method

.method public numRequestNetworkRequests()I
    .registers 1

    .line 1274
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNumRequestNetworkRequests:I

    return p0
.end method

.method public onAddNattKeepalivePacketFilter(ILandroid/net/NattKeepalivePacketData;)V
    .registers 3

    .line 907
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0, p1, p2}, Landroid/net/INetworkAgent;->onAddNattKeepalivePacketFilter(ILandroid/net/NattKeepalivePacketData;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 909
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string p2, "Error sending add NATT keepalive packet filter event"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onAddTcpKeepalivePacketFilter(ILandroid/net/TcpKeepalivePacketData;)V
    .registers 3

    .line 919
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0, p1, p2}, Landroid/net/INetworkAgent;->onAddTcpKeepalivePacketFilter(ILandroid/net/TcpKeepalivePacketData;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 921
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string p2, "Error sending add TCP keepalive packet filter event"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onBandwidthUpdateRequested()V
    .registers 3

    .line 816
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0}, Landroid/net/INetworkAgent;->onBandwidthUpdateRequested()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 818
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string v1, "Error sending bandwidth update request event"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onNetworkCreated()V
    .registers 3

    .line 966
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0}, Landroid/net/INetworkAgent;->onNetworkCreated()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 968
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string v1, "Error sending network created event"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onNetworkDestroyed()V
    .registers 3

    .line 977
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0}, Landroid/net/INetworkAgent;->onNetworkDestroyed()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 979
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string v1, "Error sending network destroyed event"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onPreventAutomaticReconnect()V
    .registers 3

    .line 895
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0}, Landroid/net/INetworkAgent;->onPreventAutomaticReconnect()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 897
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string v1, "Error sending prevent automatic reconnect event"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onQosCallbackUnregistered(I)V
    .registers 3

    .line 955
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0, p1}, Landroid/net/INetworkAgent;->onQosCallbackUnregistered(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 957
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string v0, "Error unregistering a qos callback id"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onQosFilterCallbackRegistered(ILandroid/net/QosFilter;)V
    .registers 4

    .line 943
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    new-instance v0, Landroid/net/connectivity/android/net/QosFilterParcelable;

    invoke-direct {v0, p2}, Landroid/net/connectivity/android/net/QosFilterParcelable;-><init>(Landroid/net/QosFilter;)V

    invoke-interface {p0, p1, v0}, Landroid/net/INetworkAgent;->onQosFilterCallbackRegistered(ILandroid/net/connectivity/android/net/QosFilterParcelable;)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception p0

    .line 946
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string p2, "Error registering a qos callback id against a qos filter"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onRemoveKeepalivePacketFilter(I)V
    .registers 3

    .line 930
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0, p1}, Landroid/net/INetworkAgent;->onRemoveKeepalivePacketFilter(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 932
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string v0, "Error sending remove keepalive packet filter event"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onSaveAcceptUnvalidated(Z)V
    .registers 3

    .line 838
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0, p1}, Landroid/net/INetworkAgent;->onSaveAcceptUnvalidated(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 840
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string v0, "Error sending accept unvalidated event"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onSignalStrengthThresholdsUpdated([I)V
    .registers 3

    .line 884
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0, p1}, Landroid/net/INetworkAgent;->onSignalStrengthThresholdsUpdated([I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 886
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string v0, "Error sending signal strength thresholds event"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onStartNattSocketKeepalive(IILandroid/net/NattKeepalivePacketData;)V
    .registers 4

    .line 850
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0, p1, p2, p3}, Landroid/net/INetworkAgent;->onStartNattSocketKeepalive(IILandroid/net/NattKeepalivePacketData;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 852
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string p2, "Error sending NATT socket keepalive start event"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onStartTcpSocketKeepalive(IILandroid/net/TcpKeepalivePacketData;)V
    .registers 4

    .line 862
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0, p1, p2, p3}, Landroid/net/INetworkAgent;->onStartTcpSocketKeepalive(IILandroid/net/TcpKeepalivePacketData;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 864
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string p2, "Error sending TCP socket keepalive start event"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onStopSocketKeepalive(I)V
    .registers 3

    .line 873
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0, p1}, Landroid/net/INetworkAgent;->onStopSocketKeepalive(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 875
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string v0, "Error sending TCP socket keepalive stop event"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onValidationStatusChanged(ILjava/lang/String;)V
    .registers 3

    .line 827
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgent:Landroid/net/INetworkAgent;

    invoke-interface {p0, p1, p2}, Landroid/net/INetworkAgent;->onValidationStatusChanged(ILjava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 829
    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string p2, "Error sending validation status change event"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public partialConnectivity()Z
    .registers 5

    const-wide/16 v0, 0x0

    .line 401
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mPartialConnectivityTime:J

    cmp-long p0, v0, v2

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public processEnqueuedMessages(Ljava/util/function/Consumer;)V
    .registers 6

    .line 756
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mMessagesPendingRegistration:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_15

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroid/os/Message;

    .line 757
    invoke-interface {p1, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_7

    .line 759
    :cond_15
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mMessagesPendingRegistration:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public propagateUnderlyingCapabilities()Z
    .registers 1

    .line 1340
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isVPN()Z

    move-result p0

    return p0
.end method

.method public removeCaptivePortalDelegateUid(Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;)I
    .registers 7

    .line 1732
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 1733
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mConnServiceDeps:Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->isAtLeastV()Z

    move-result v0

    .line 1740
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCaptivePortalDelegateUids:Landroid/util/ArrayMap;

    const/4 v2, 0x0

    if-nez v0, :cond_14

    .line 1737
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return v2

    .line 1740
    :cond_14
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_1d

    return v2

    .line 1742
    :cond_1d
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCaptivePortalDelegateUids:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    return v2

    .line 1745
    :cond_2a
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    iget v1, v1, Landroid/net/Network;->netId:I

    invoke-direct {p0, v2, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->setAllowBypassVpnOnNetwork(ZII)I

    move-result v0

    .line 1746
    sget v1, Landroid/system/OsConstants;->ENOENT:I

    const/16 v3, 0x3d3

    if-ne v0, v1, :cond_40

    const/4 v4, 0x2

    .line 1747
    invoke-static {v3, v4}, Landroid/net/connectivity/com/android/net/module/util/FrameworkConnectivityStatsLog;->write(II)V

    .line 1752
    :cond_40
    sget v4, Landroid/system/OsConstants;->EIO:I

    if-ne v0, v4, :cond_4b

    .line 1754
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    const-string v4, "netd has crashed when setting disallow bypass VPN rule."

    invoke-static {v0, v4}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1757
    :cond_4b
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    iget v0, v0, Landroid/net/Network;->netId:I

    invoke-direct {p0, v2, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->setAllowBypassPrivateDnsOnNetwork(ZII)I

    move-result p0

    if-ne p0, v1, :cond_5e

    const/16 p1, 0x9

    .line 1760
    invoke-static {v3, p1}, Landroid/net/connectivity/com/android/net/module/util/FrameworkConnectivityStatsLog;->write(II)V

    :cond_5e
    if-ne p0, v1, :cond_61

    return v2

    :cond_61
    return p0
.end method

.method public removeRequest(I)V
    .registers 4

    .line 1243
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 1244
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNetworkRequests:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkRequest;

    if-nez v0, :cond_10

    goto :goto_24

    :cond_10
    const/4 v1, 0x0

    .line 1246
    invoke-direct {p0, v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->updateRequestCounts(ZLandroid/net/NetworkRequest;)V

    .line 1247
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNetworkRequests:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 1248
    invoke-virtual {v0}, Landroid/net/NetworkRequest;->isRequest()Z

    move-result p1

    if-eqz p1, :cond_24

    .line 1249
    iget p1, v0, Landroid/net/NetworkRequest;->requestId:I

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->unlingerRequest(I)Z

    :cond_24
    :goto_24
    return-void
.end method

.method public requestAt(I)Landroid/net/NetworkRequest;
    .registers 3

    .line 1265
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 1266
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mNetworkRequests:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/NetworkRequest;

    return-object p0
.end method

.method public respectsNcStructuralConstraints(Landroid/net/NetworkCapabilities;)Z
    .registers 3

    .line 462
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    const/16 v0, 0x24

    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    .line 463
    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p1

    if-eq p0, p1, :cond_10

    const/4 p0, 0x0

    return p0

    :cond_10
    const/4 p0, 0x1

    return p0
.end method

.method public satisfies(Landroid/net/NetworkRequest;)Z
    .registers 3

    .line 1315
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->everConnected()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object p1, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 1316
    invoke-virtual {p1, p0}, Landroid/net/NetworkCapabilities;->satisfiedByNetworkCapabilities(Landroid/net/NetworkCapabilities;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public satisfiesImmutableCapabilitiesOf(Landroid/net/NetworkRequest;)Z
    .registers 3

    .line 1320
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->everConnected()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object p1, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 1321
    invoke-virtual {p1, p0}, Landroid/net/NetworkCapabilities;->satisfiedByImmutableNetworkCapabilities(Landroid/net/NetworkCapabilities;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public setAvoidUnvalidated()V
    .registers 5

    const-wide/16 v0, 0x0

    .line 351
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mAvoidUnvalidated:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_f

    .line 352
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mAvoidUnvalidated:J

    return-void

    .line 351
    :cond_f
    const-string p0, "Already avoided unvalidated"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public setCaptivePortalDelegateUid(Landroid/net/connectivity/com/android/server/ConnectivityService$CaptivePortalImpl;I)I
    .registers 10

    .line 1689
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 1690
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mConnServiceDeps:Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->isAtLeastV()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_18

    .line 1694
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCaptivePortalDelegateUids:Landroid/util/ArrayMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v1

    .line 1697
    :cond_18
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    iget v0, v0, Landroid/net/Network;->netId:I

    const/4 v2, 0x1

    invoke-direct {p0, v2, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->setAllowBypassVpnOnNetwork(ZII)I

    move-result v0

    if-eqz v0, :cond_28

    .line 1698
    sget v3, Landroid/system/OsConstants;->EEXIST:I

    if-eq v0, v3, :cond_28

    return v0

    .line 1699
    :cond_28
    sget v3, Landroid/system/OsConstants;->EEXIST:I

    const-string v4, " already exists."

    if-ne v0, v3, :cond_44

    .line 1700
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "allow VPN bypass rule for delegated UID "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1703
    :cond_44
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    iget v0, v0, Landroid/net/Network;->netId:I

    invoke-direct {p0, v2, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->setAllowBypassPrivateDnsOnNetwork(ZII)I

    move-result v0

    if-eqz v0, :cond_5f

    if-eq v0, v3, :cond_5f

    const/16 p1, 0x3d3

    const/16 v2, 0xb

    .line 1707
    invoke-static {p1, v2}, Landroid/net/connectivity/com/android/net/module/util/FrameworkConnectivityStatsLog;->write(II)V

    .line 1712
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    iget p1, p1, Landroid/net/Network;->netId:I

    invoke-direct {p0, v1, p2, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->setAllowBypassVpnOnNetwork(ZII)I

    return v0

    :cond_5f
    if-ne v0, v3, :cond_77

    .line 1716
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "allow private DNS bypass rule for delegated UID "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1719
    :cond_77
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCaptivePortalDelegateUids:Landroid/util/ArrayMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-ne v0, v3, :cond_83

    return v1

    :cond_83
    return v0
.end method

.method public setCaptivePortalDetected(Z)V
    .registers 8

    const-wide/16 v0, 0x0

    if-nez p1, :cond_7

    .line 373
    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCurrentCaptivePortalDetectedTime:J

    return-void

    .line 376
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 377
    iget-wide v4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mFirstCaptivePortalDetectedTime:J

    cmp-long p1, v0, v4

    if-nez p1, :cond_13

    iput-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mFirstCaptivePortalDetectedTime:J

    .line 378
    :cond_13
    iput-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCurrentCaptivePortalDetectedTime:J

    return-void
.end method

.method public setConnected()V
    .registers 5

    const-wide/16 v0, 0x0

    .line 248
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mConnectedTime:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_f

    .line 249
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mConnectedTime:J

    return-void

    .line 248
    :cond_f
    const-string p0, "Already connected"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public setConnectivityReport(Landroid/net/ConnectivityDiagnosticsManager$ConnectivityReport;)V
    .registers 2

    .line 1597
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mConnectivityReport:Landroid/net/ConnectivityDiagnosticsManager$ConnectivityReport;

    return-void
.end method

.method public setCreated()V
    .registers 5

    const-wide/16 v0, 0x0

    .line 225
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCreatedTime:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_f

    .line 226
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCreatedTime:J

    return-void

    .line 225
    :cond_f
    const-string p0, "Already created"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public setDeclaredCapabilities(Landroid/net/NetworkCapabilities;)V
    .registers 3

    .line 481
    new-instance v0, Landroid/net/NetworkCapabilities;

    invoke-direct {v0, p1}, Landroid/net/NetworkCapabilities;-><init>(Landroid/net/NetworkCapabilities;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mDeclaredCapabilitiesUnsanitized:Landroid/net/NetworkCapabilities;

    return-void
.end method

.method public setDestroyed()V
    .registers 5

    const-wide/16 v0, 0x0

    .line 269
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mDestroyedTime:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_f

    .line 270
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mDestroyedTime:J

    return-void

    .line 269
    :cond_f
    const-string p0, "Already destroyed"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public setEvaluated()Z
    .registers 5

    const-wide/16 v0, 0x0

    .line 421
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mFirstEvaluationConcludedTime:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 422
    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mFirstEvaluationConcludedTime:J

    const/4 p0, 0x1

    return p0
.end method

.method public setInactive()V
    .registers 2

    const/4 v0, 0x1

    .line 1513
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactive:Z

    return-void
.end method

.method public setLingerDuration(I)V
    .registers 11

    .line 1533
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mLingerDurationMs:I

    sub-int v0, p1, v0

    int-to-long v0, v0

    .line 1534
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1535
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimers:Ljava/util/SortedSet;

    invoke-interface {v3}, Ljava/util/SortedSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_10
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_31

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;

    .line 1536
    iget v5, v4, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->requestId:I

    const/4 v6, -0x1

    if-ne v5, v6, :cond_25

    .line 1538
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 1540
    :cond_25
    new-instance v6, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;

    iget-wide v7, v4, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->expiryMs:J

    add-long/2addr v7, v0

    invoke-direct {v6, v5, v7, v8}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;-><init>(IJ)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 1543
    :cond_31
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimers:Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/SortedSet;->clear()V

    .line 1544
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimers:Ljava/util/SortedSet;

    invoke-interface {v0, v2}, Ljava/util/SortedSet;->addAll(Ljava/util/Collection;)Z

    .line 1545
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->updateInactivityTimer()V

    .line 1546
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mLingerDurationMs:I

    return-void
.end method

.method public setPartialConnectivity(Z)V
    .registers 4

    if-eqz p1, :cond_7

    .line 396
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    goto :goto_9

    :cond_7
    const-wide/16 v0, 0x0

    :goto_9
    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mPartialConnectivityTime:J

    return-void
.end method

.method public setScore(Landroid/net/NetworkScore;)V
    .registers 14

    .line 1359
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mScore:Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    .line 1360
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    .line 1361
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->everValidated()Z

    move-result v4

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getAvoidUnvalidated()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v1, v7, v5

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v1, :cond_1a

    move v1, v5

    move v5, v6

    move v9, v5

    goto :goto_1c

    :cond_1a
    move v1, v5

    move v9, v6

    :goto_1c
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->yieldToBadWiFi()Z

    move-result v6

    iget-wide v10, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mFirstEvaluationConcludedTime:J

    cmp-long v7, v7, v10

    if-eqz v7, :cond_28

    move v7, v9

    goto :goto_29

    :cond_28
    move v7, v1

    .line 1362
    :goto_29
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isDestroyed()Z

    move-result v8

    move-object v1, p1

    .line 1360
    invoke-static/range {v1 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->fromNetworkScore(Landroid/net/NetworkScore;Landroid/net/NetworkCapabilities;Landroid/net/NetworkAgentConfig;ZZZZZ)Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mScore:Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    .line 1363
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->maybeLogDifferences(Landroid/net/connectivity/com/android/server/connectivity/FullScore;)V

    return-void
.end method

.method public setValidated(Z)V
    .registers 8

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_9

    .line 295
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    goto :goto_a

    :cond_9
    move-wide v2, v0

    :goto_a
    if-eqz p1, :cond_14

    .line 296
    iget-wide v4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mFirstValidationTime:J

    cmp-long p1, v0, v4

    if-nez p1, :cond_14

    .line 297
    iput-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mFirstValidationTime:J

    .line 299
    :cond_14
    iput-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCurrentValidationTime:J

    return-void
.end method

.method public toShortString()Ljava/lang/String;
    .registers 3

    .line 1850
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v1}, Landroid/net/Network;->getNetId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 1851
    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getTransportTypes()[I

    move-result-object p0

    invoke-static {p0}, Landroid/net/NetworkCapabilities;->transportNamesOf([I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 1813
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NetworkAgentInfo{network{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}  handle{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    .line 1814
    invoke-virtual {v1}, Landroid/net/Network;->getNetworkHandle()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "}  ni{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkInfo:Landroid/net/NetworkInfo;

    .line 1815
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->toShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "} created="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCreationTime:J

    .line 1816
    invoke-static {v1, v2}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mScore:Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1818
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isCreated()Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_5e

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, " created "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getCreatedTime()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5f

    :cond_5e
    move-object v1, v2

    :goto_5f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1819
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_79

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, " destroyed "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mDestroyedTime:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_7a

    :cond_79
    move-object v1, v2

    :goto_7a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1820
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isNascent()Z

    move-result v1

    if-eqz v1, :cond_86

    const-string v1, " nascent"

    goto :goto_90

    :cond_86
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isLingering()Z

    move-result v1

    if-eqz v1, :cond_8f

    const-string v1, " lingering"

    goto :goto_90

    :cond_8f
    move-object v1, v2

    :goto_90
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1821
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->everValidated()Z

    move-result v1

    if-eqz v1, :cond_ac

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, " firstValidated "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getFirstValidationTime()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_ad

    :cond_ac
    move-object v1, v2

    :goto_ad
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1822
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isValidated()Z

    move-result v1

    if-eqz v1, :cond_c9

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, " lastValidated "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getCurrentValidationTime()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_ca

    :cond_c9
    move-object v1, v2

    :goto_ca
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1823
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->partialConnectivity()Z

    move-result v1

    if-eqz v1, :cond_e4

    .line 1824
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, " partialConnectivity "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mPartialConnectivityTime:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_e5

    :cond_e4
    move-object v1, v2

    :goto_e5
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1825
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->everCaptivePortalDetected()Z

    move-result v1

    if-eqz v1, :cond_ff

    .line 1826
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, " firstCaptivePortalDetected "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mFirstCaptivePortalDetectedTime:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_100

    :cond_ff
    move-object v1, v2

    :goto_100
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1827
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->captivePortalDetected()Z

    move-result v1

    if-eqz v1, :cond_11a

    .line 1828
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, " currentCaptivePortalDetected "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mCurrentCaptivePortalDetectedTime:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_11b

    :cond_11a
    move-object v1, v2

    :goto_11b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1829
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    iget-boolean v1, v1, Landroid/net/NetworkAgentConfig;->explicitlySelected:Z

    if-eqz v1, :cond_127

    const-string v1, " explicitlySelected"

    goto :goto_128

    :cond_127
    move-object v1, v2

    :goto_128
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1830
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    iget-boolean v1, v1, Landroid/net/NetworkAgentConfig;->acceptUnvalidated:Z

    if-eqz v1, :cond_134

    const-string v1, " acceptUnvalidated"

    goto :goto_135

    :cond_134
    move-object v1, v2

    :goto_135
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1831
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    iget-boolean v1, v1, Landroid/net/NetworkAgentConfig;->acceptPartialConnectivity:Z

    if-eqz v1, :cond_141

    const-string v1, " acceptPartialConnectivity"

    goto :goto_142

    :cond_141
    move-object v1, v2

    :goto_142
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1832
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->clatd:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->isStarted()Z

    move-result v1

    if-eqz v1, :cond_163

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, " clat{"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->clatd:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "} "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_164

    :cond_163
    move-object v1, v2

    :goto_164
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1833
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->declaredUnderlyingNetworks:[Landroid/net/Network;

    const-string v3, "}"

    if-eqz v1, :cond_185

    .line 1834
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, " underlying{"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->declaredUnderlyingNetworks:[Landroid/net/Network;

    invoke-static {v4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_186

    :cond_185
    move-object v1, v2

    :goto_186
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  lp{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}  nc{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}  factorySerialNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->factorySerialNumber:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1838
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mIsAppSpecificNetwork:Z

    if-eqz p0, :cond_1ad

    const-string v2, " appSpecificNetwork"

    :cond_1ad
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public translateV4toClatV6(Ljava/net/Inet4Address;)Ljava/net/Inet6Address;
    .registers 2

    .line 1166
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->clatd:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;->translateV4toV6(Ljava/net/Inet4Address;)Ljava/net/Inet6Address;

    move-result-object p0

    return-object p0
.end method

.method public unlingerRequest(I)Z
    .registers 4

    .line 1467
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimerForRequest:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;

    if-eqz v0, :cond_16

    .line 1472
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimers:Ljava/util/SortedSet;

    invoke-interface {v1, v0}, Ljava/util/SortedSet;->remove(Ljava/lang/Object;)Z

    .line 1473
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimerForRequest:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->remove(I)V

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public unsetInactive()V
    .registers 2

    const/4 v0, 0x0

    .line 1517
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactive:Z

    return-void
.end method

.method public updateInactivityTimer()V
    .registers 14

    .line 1484
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimers:Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/SortedSet;->isEmpty()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_c

    move-wide v3, v1

    goto :goto_16

    :cond_c
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityTimers:Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/SortedSet;->last()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;

    iget-wide v3, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$InactivityTimer;->expiryMs:J

    .line 1485
    :goto_16
    iget-wide v5, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityExpiryMs:J

    cmp-long v0, v3, v5

    if-nez v0, :cond_1d

    return-void

    .line 1493
    :cond_1d
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityMessage:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    if-eqz v0, :cond_27

    .line 1494
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/WakeupMessage;->cancel()V

    const/4 v0, 0x0

    .line 1495
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityMessage:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    :cond_27
    cmp-long v0, v3, v1

    if-lez v0, :cond_53

    .line 1500
    new-instance v5, Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mContext:Landroid/content/Context;

    iget-object v7, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mHandler:Landroid/os/Handler;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NETWORK_LINGER_COMPLETE."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    .line 1502
    invoke-virtual {v1}, Landroid/net/Network;->getNetId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v9, 0x3e9

    move-object v12, p0

    invoke-direct/range {v5 .. v12}, Landroid/net/connectivity/com/android/internal/util/WakeupMessage;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;IIILjava/lang/Object;)V

    iput-object v5, v12, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityMessage:Landroid/net/connectivity/com/android/internal/util/WakeupMessage;

    .line 1506
    invoke-virtual {v5, v3, v4}, Landroid/net/connectivity/com/android/internal/util/WakeupMessage;->schedule(J)V

    goto :goto_54

    :cond_53
    move-object v12, p0

    .line 1509
    :goto_54
    iput-wide v3, v12, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mInactivityExpiryMs:J

    return-void
.end method

.method public updateScoreForNetworkAgentUpdate()V
    .registers 13

    .line 1372
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mScore:Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    .line 1373
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    .line 1374
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->everValidated()Z

    move-result v3

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getAvoidUnvalidated()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v6, v4

    const/4 v5, 0x0

    const/4 v8, 0x1

    if-eqz v4, :cond_19

    move v9, v5

    move v4, v8

    goto :goto_1b

    :cond_19
    move v4, v5

    move v9, v4

    :goto_1b
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->yieldToBadWiFi()Z

    move-result v5

    iget-wide v10, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mFirstEvaluationConcludedTime:J

    cmp-long v6, v6, v10

    if-eqz v6, :cond_27

    move v6, v8

    goto :goto_28

    :cond_27
    move v6, v9

    .line 1375
    :goto_28
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isDestroyed()Z

    move-result v7

    .line 1373
    invoke-virtual/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->mixInScore(Landroid/net/NetworkCapabilities;Landroid/net/NetworkAgentConfig;ZZZZZ)Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object v1

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->mScore:Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    .line 1376
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->maybeLogDifferences(Landroid/net/connectivity/com/android/server/connectivity/FullScore;)V

    return-void
.end method
