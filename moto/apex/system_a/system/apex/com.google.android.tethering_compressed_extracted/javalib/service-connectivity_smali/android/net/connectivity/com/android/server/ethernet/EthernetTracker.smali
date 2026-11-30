.class public Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;
.super Ljava/lang/Object;
.source "EthernetTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$Dependencies;,
        Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;,
        Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;,
        Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;,
        Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetConfigParser;
    }
.end annotation


# static fields
.field public static final DEFAULT_CAPABILITIES:Landroid/net/NetworkCapabilities;

.field private static final NCM_HOST_REGEXP:Ljava/util/regex/Pattern;

.field private static final TAG:Ljava/lang/String; = "EthernetTracker"

.field private static final TEST_IFACE_REGEXP:Ljava/util/regex/Pattern;

.field private static final sLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;


# instance fields
.field private final mConfigStore:Landroid/net/connectivity/com/android/server/ethernet/EthernetConfigStore;

.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$Dependencies;

.field private final mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

.field private final mHandler:Landroid/os/Handler;

.field private final mIfaceMatch:Ljava/util/regex/Pattern;

.field private final mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

.field private mIsEthernetEnabled:Z

.field private final mListeners:Landroid/os/RemoteCallbackList;

.field private final mNetd:Landroid/net/connectivity/android/net/INetd;

.field private final mNetlinkMonitor:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;

.field private final mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

.field private volatile mTestInterfaceMode:I

.field private final mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;

.field private mTetheredInterfaceWasAvailable:Z

.field private mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

.field private mTetheringInterfaceMode:I

.field private mTetheringTrackingReason:Ljava/util/EnumSet;


# direct methods
.method public static synthetic $r8$lambda$C34aF88nX5FmFrTUpsTwvpZjeIc(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/IpConfiguration;Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->lambda$updateConfiguration$2(Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/IpConfiguration;Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GeD9cE05IRljk7WHU8OlfwB0Oog(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->lambda$requestTetheredInterface$8(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JeMZ8QDpith9G_G_G6zyXFZBIAg(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->lambda$removeListener$5(Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Lcnav_OMmfENP-DTSQ858Efu6jM(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;Ljava/io/FileDescriptor;[Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->lambda$dump$12(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;Ljava/io/FileDescriptor;[Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_9FgMaoVDLELPbOYn_a6vpVeFHU(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->lambda$setEthernetEnabled$11(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$c-W_T-mWGbu3ujxt1niv_IHl72A(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->lambda$setIncludeTestInterfaces$6(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$frJU2SvteC0mix0clzoBL6NUnxQ(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->lambda$addListener$4(Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gqed_Me1_62TOAA4Lalc4LPbXCo(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->lambda$setInterfaceEnabled$3(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hqazY147O2h-9AtqNemx_VBovIo(Ljava/lang/String;)Z
    .registers 2

    .line 604
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TEST_IFACE_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$lS74kbB2yHmvM4shgn28gQPUWIg(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Ljava/lang/String;Landroid/net/IpConfiguration;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->lambda$updateIpConfiguration$1(Ljava/lang/String;Landroid/net/IpConfiguration;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mr_M-AXTg16CCGlVwoHy-dgjIyM(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->lambda$start$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$qzEKlcpnFOHei60LLl78JUDAy5s(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->lambda$releaseTetheredInterface$9(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tc0YBg2dqGYCQmHDD5Ax_4LxH3M(Ljava/lang/Runnable;Landroid/os/ConditionVariable;)V
    .registers 2

    .line 937
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 938
    invoke-virtual {p1}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmFactory(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTetheringInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$minferTrackingReason(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Ljava/lang/String;)Ljava/util/EnumSet;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->inferTrackingReason(Ljava/lang/String;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mmaybeUntetherInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->maybeUntetherInterface()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopTrackingInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->stopTrackingInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtrackInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Ljava/util/EnumSet;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->trackInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Ljava/util/EnumSet;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateInterfaceState(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->updateInterfaceState(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsLog()Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->sLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 111
    const-class v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 116
    const-string v1, "testtap\\d+"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sput-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TEST_IFACE_REGEXP:Ljava/util/regex/Pattern;

    .line 119
    const-string v1, "(usb|eth)\\d+"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sput-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->NCM_HOST_REGEXP:Ljava/util/regex/Pattern;

    .line 125
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-direct {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;-><init>(Ljava/lang/String;)V

    sput-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->sLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 128
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities$Builder;-><init>()V

    const/4 v1, 0x3

    .line 129
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xc

    .line 130
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x14

    .line 131
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xb

    .line 132
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xd

    .line 133
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x12

    .line 134
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x15

    .line 135
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x1c

    .line 136
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const v1, 0x186a0

    .line 138
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setLinkUpstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 139
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setLinkDownstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->DEFAULT_CAPABILITIES:Landroid/net/NetworkCapabilities;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;Landroid/net/connectivity/android/net/INetd;)V
    .registers 11

    .line 325
    new-instance v5, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$Dependencies;

    invoke-direct {v5}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$Dependencies;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$Dependencies;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$Dependencies;)V
    .registers 9

    .line 331
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 154
    iput v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTestInterfaceMode:I

    .line 157
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    .line 159
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    .line 170
    new-instance v1, Landroid/os/RemoteCallbackList;

    invoke-direct {v1}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    .line 171
    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker-IA;)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;

    const/4 v1, 0x1

    .line 179
    iput v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterfaceMode:I

    .line 181
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheredInterfaceWasAvailable:Z

    .line 183
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIsEthernetEnabled:Z

    .line 332
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mContext:Landroid/content/Context;

    .line 333
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    .line 334
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    .line 335
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 336
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mDeps:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$Dependencies;

    .line 339
    invoke-virtual {p5, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$Dependencies;->getInterfaceRegexFromResource(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    .line 341
    const-string p3, "*"

    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4b

    .line 342
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p2

    if-eqz p2, :cond_49

    .line 344
    const-string p2, "(usb|eth)\\d+"

    goto :goto_4b

    .line 347
    :cond_49
    const-string p2, "eth\\d+"

    .line 350
    :cond_4b
    :goto_4b
    invoke-static {p2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIfaceMatch:Ljava/util/regex/Pattern;

    .line 353
    invoke-virtual {p5, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$Dependencies;->getInterfaceConfigFromResource(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p1

    .line 354
    array-length p2, p1

    :goto_56
    if-ge v0, p2, :cond_60

    aget-object p3, p1, v0

    .line 355
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->parseEthernetConfig(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_56

    .line 358
    :cond_60
    new-instance p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetConfigStore;

    invoke-direct {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetConfigStore;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mConfigStore:Landroid/net/connectivity/com/android/server/ethernet/EthernetConfigStore;

    .line 359
    new-instance p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    invoke-direct {p1, p0, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/os/Handler;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetlinkMonitor:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;

    return-void
.end method

.method private addInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Ljava/util/EnumSet;)V
    .registers 11

    .line 723
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    .line 729
    :try_start_4
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/NetdUtils;->getInterfaceConfigParcel(Landroid/net/connectivity/android/net/INetd;Ljava/lang/String;)Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;

    move-result-object v1
    :try_end_a
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_a} :catch_8a

    if-nez v1, :cond_25

    .line 735
    sget-object p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Null interface config parcelable for "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ". Bailing out."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 740
    :cond_25
    iget-boolean v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIsEthernetEnabled:Z

    invoke-direct {p0, v0, v2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->setInterfaceUpState(Ljava/lang/String;Z)V

    .line 742
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getInterfaceMode(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v2, v3, :cond_36

    .line 743
    invoke-direct {p0, v0, v4}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->maybeUpdateServerModeInterfaceState(Ljava/lang/String;Z)V

    return-void

    .line 747
    :cond_36
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/NetworkCapabilities;

    if-nez v2, :cond_60

    .line 750
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/MacAddress;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/NetworkCapabilities;

    if-nez v2, :cond_60

    .line 752
    sget-object v2, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TEST_IFACE_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    .line 753
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->createDefaultNetworkCapabilities(Z)Landroid/net/NetworkCapabilities;

    move-result-object v2

    .line 757
    :cond_60
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getOrCreateIpConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;

    move-result-object v3

    .line 758
    sget-object v5, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Tracking interface in client mode: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 759
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {v0, p1, v3, v2, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->addInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Ljava/util/EnumSet;)V

    .line 764
    const-string p2, "running"

    invoke-static {v1, p2}, Landroid/net/connectivity/com/android/net/module/util/NetdUtils;->hasFlag(Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_89

    .line 768
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {p0, p1, v4}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->updateInterfaceLinkState(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Z)Z

    :cond_89
    return-void

    :catch_8a
    move-exception p0

    .line 731
    sget-object p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Failed to addInterface("

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "). getInterfaceConfigParcel failed"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private broadcastEthernetStateChange(Z)V
    .registers 6

    .line 967
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->ensureRunningOnEthernetServiceThread()V

    .line 968
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 972
    :goto_a
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_1e

    .line 970
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->isEthernetEnabledAsInt(Z)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->onEthernetStateChanged(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 972
    :cond_1e
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private static createDefaultNetworkCapabilities(Z)Landroid/net/NetworkCapabilities;
    .registers 3

    .line 860
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->DEFAULT_CAPABILITIES:Landroid/net/NetworkCapabilities;

    invoke-direct {v0, v1}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    if-eqz p0, :cond_d

    const/4 p0, 0x7

    .line 863
    invoke-virtual {v0, p0}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    .line 866
    :cond_d
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private ensureRunningOnEthernetServiceThread()V
    .registers 1

    .line 405
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    return-void
.end method

.method private getAllEthernetPorts()Ljava/util/List;
    .registers 4

    .line 496
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->getEthernetPorts()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 497
    iget v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterfaceMode:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_17

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    if-eqz p0, :cond_17

    .line 498
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_17
    return-object v0
.end method

.method private getInterfaceMode(Ljava/lang/String;)I
    .registers 3

    .line 689
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 690
    iget p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterfaceMode:I

    return p0

    :cond_11
    const/4 p0, 0x1

    return p0
.end method

.method private getInterfaceRole(Ljava/lang/String;)I
    .registers 3

    .line 678
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x1

    return p0

    .line 682
    :cond_a
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getInterfaceMode(Ljava/lang/String;)I

    move-result p0

    const/4 p1, 0x2

    if-ne p0, p1, :cond_12

    return p1

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method private getInterfaceState(Ljava/lang/String;)I
    .registers 3

    .line 665
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 666
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->getInterfaceState(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 668
    :cond_f
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getInterfaceMode(Ljava/lang/String;)I

    move-result p0

    const/4 p1, 0x2

    if-ne p0, p1, :cond_17

    return p1

    :cond_17
    const/4 p0, 0x0

    return p0
.end method

.method private getInterfaceTrackingReason(Ljava/lang/String;)Ljava/util/EnumSet;
    .registers 3

    .line 697
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 698
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->getTrackingReason(Ljava/lang/String;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0

    .line 699
    :cond_f
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    if-eqz p1, :cond_16

    .line 700
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringTrackingReason:Ljava/util/EnumSet;

    return-object p0

    .line 702
    :cond_16
    const-class p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-static {p0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0
.end method

.method private getIpConfigurationForCallback(Ljava/lang/String;I)Landroid/net/IpConfiguration;
    .registers 3

    if-nez p2, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 401
    :cond_4
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getOrCreateIpConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;

    move-result-object p0

    return-object p0
.end method

.method private getOrCreateIpConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;
    .registers 2

    .line 870
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/IpConfiguration;

    if-eqz p0, :cond_b

    return-object p0

    .line 872
    :cond_b
    new-instance p0, Landroid/net/IpConfiguration;

    invoke-direct {p0}, Landroid/net/IpConfiguration;-><init>()V

    .line 873
    sget-object p1, Landroid/net/IpConfiguration$IpAssignment;->DHCP:Landroid/net/IpConfiguration$IpAssignment;

    invoke-virtual {p0, p1}, Landroid/net/IpConfiguration;->setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V

    .line 874
    sget-object p1, Landroid/net/IpConfiguration$ProxySettings;->NONE:Landroid/net/IpConfiguration$ProxySettings;

    invoke-virtual {p0, p1}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    return-object p0
.end method

.method private inferTrackingReason(Ljava/lang/String;)Ljava/util/EnumSet;
    .registers 6

    .line 884
    const-class v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    .line 885
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIfaceMatch:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 886
    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->REGEX:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-virtual {v0, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 889
    :cond_17
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->isValidTestInterface(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_33

    .line 890
    iget v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTestInterfaceMode:I

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_28

    .line 891
    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->REGEX:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-virtual {v0, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 893
    :cond_28
    iget v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTestInterfaceMode:I

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_33

    .line 894
    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->NCM:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-virtual {v0, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 899
    :cond_33
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mContext:Landroid/content/Context;

    const-string v1, "ethernet_local_ncm_tracking_enabled_flag"

    invoke-static {p0, v1}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3e

    goto :goto_78

    .line 906
    :cond_3e
    sget-object p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->NCM_HOST_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-nez p0, :cond_4b

    goto :goto_78

    .line 912
    :cond_4b
    :try_start_4b
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/ServiceConnectivityJni;->getDriverNameForInterface(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_4f
    .catch Landroid/system/ErrnoException; {:try_start_4b .. :try_end_4f} :catch_50

    goto :goto_6b

    :catch_50
    move-exception p0

    .line 914
    iget v1, p0, Landroid/system/ErrnoException;->errno:I

    sget v2, Landroid/system/OsConstants;->ENOTSUP:I

    if-eq v1, v2, :cond_6a

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to get driver name for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_6a
    const/4 p0, 0x0

    .line 917
    :goto_6b
    const-string p1, "cdc_ncm"

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_78

    .line 918
    sget-object p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->NCM:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-virtual {v0, p0}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_78
    :goto_78
    return-object v0
.end method

.method private isEthernetEnabledAsInt(Z)I
    .registers 2

    .line 0
    return p1
.end method

.method private synthetic lambda$addListener$4(Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;)V
    .registers 6

    .line 544
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 548
    :cond_9
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->hasUseRestrictedNetworksPermission()Z

    move-result v0

    .line 549
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getClientModeInterfacesSorted(Z)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v1, :cond_1d

    aget-object v3, v0, v2

    .line 550
    invoke-virtual {p0, p1, v3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->unicastInterfaceStateChange(Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 552
    :cond_1d
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    if-eqz v0, :cond_2d

    iget v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterfaceMode:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2d

    .line 553
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->unicastInterfaceStateChange(Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;Ljava/lang/String;)V

    .line 556
    :cond_2d
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIsEthernetEnabled:Z

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->unicastEthernetStateChange(Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;Z)V

    return-void
.end method

.method private synthetic lambda$dump$12(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;Ljava/io/FileDescriptor;[Ljava/lang/String;)V
    .registers 9

    .line 984
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 986
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIsEthernetEnabled:Z

    if-eqz v0, :cond_12

    const-string v0, "enabled"

    goto :goto_14

    :cond_12
    const-string v0, "disabled"

    :goto_14
    const-string v1, "Ethernet State: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 985
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 987
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ethernet interface name filter: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIfaceMatch:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 988
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Interface used for tethering: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 989
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Tethering interface mode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterfaceMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 990
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Tethered interface requests: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;

    .line 991
    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 990
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 992
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Listeners: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 993
    const-string v0, "IP Configurations:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 994
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 995
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_96
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, ": "

    if-eqz v1, :cond_c0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 996
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_96

    .line 998
    :cond_c0
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 999
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 1001
    const-string v0, "Network Capabilities:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1002
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 1003
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_100

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1004
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_d8

    .line 1006
    :cond_100
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 1007
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 1009
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {p0, p2, p1, p3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->dump(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$releaseTetheredInterface$9(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 3

    .line 624
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 625
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->maybeUntetherInterface()V

    return-void
.end method

.method private synthetic lambda$removeListener$5(Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;)V
    .registers 2

    .line 561
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    return-void
.end method

.method private synthetic lambda$requestTetheredInterface$8(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 4

    .line 609
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 613
    :cond_9
    iget v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterfaceMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1a

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    if-eqz v0, :cond_1a

    .line 614
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->notifyTetheredInterfaceAvailable(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;Ljava/lang/String;)V

    return-void

    .line 618
    :cond_1a
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->setTetheringInterfaceMode(I)V

    return-void
.end method

.method private synthetic lambda$setEthernetEnabled$11(Z)V
    .registers 4

    .line 947
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIsEthernetEnabled:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 949
    :cond_5
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIsEthernetEnabled:Z

    .line 950
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getAllEthernetPorts()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    .line 951
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->setInterfaceUpState(Ljava/lang/String;Z)V

    goto :goto_f

    .line 953
    :cond_23
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIsEthernetEnabled:Z

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->broadcastEthernetStateChange(Z)V

    return-void
.end method

.method private synthetic lambda$setIncludeTestInterfaces$6(I)V
    .registers 5

    .line 567
    iput p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTestInterfaceMode:I

    .line 572
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getAllEthernetPorts()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    .line 573
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->isValidTestInterface(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 574
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->stopTrackingInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)V

    goto :goto_a

    :cond_24
    if-eqz p1, :cond_2c

    .line 579
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetlinkMonitor:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->requestLinkDump()V

    return-void

    .line 582
    :cond_2c
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->removeTestData()V

    return-void
.end method

.method private synthetic lambda$setInterfaceEnabled$3(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V
    .registers 4

    .line 482
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->setInterfaceAdministrativeState(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V

    return-void
.end method

.method private synthetic lambda$start$0()V
    .registers 2

    .line 372
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetlinkMonitor:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->start()Z

    .line 373
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetlinkMonitor:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetNetlinkMonitor;->requestLinkDump()V

    return-void
.end method

.method private synthetic lambda$updateConfiguration$2(Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/IpConfiguration;Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V
    .registers 7

    .line 463
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->updateInterface(Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;)V

    if-eqz p4, :cond_10

    .line 471
    sget-object p2, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->REGEX:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-static {p2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->broadcastInterfaceStateChange(Ljava/lang/String;Ljava/util/EnumSet;)V

    .line 476
    :cond_10
    invoke-virtual {p5, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;->onResult(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$updateIpConfiguration$1(Ljava/lang/String;Landroid/net/IpConfiguration;)V
    .registers 5

    .line 384
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->updateInterface(Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;)V

    .line 390
    sget-object p2, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->REGEX:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-static {p2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->broadcastInterfaceStateChange(Ljava/lang/String;Ljava/util/EnumSet;)V

    return-void
.end method

.method private maybeUntetherInterface()V
    .registers 3

    .line 646
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v0

    if-lez v0, :cond_9

    goto :goto_e

    .line 647
    :cond_9
    iget v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterfaceMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_f

    :goto_e
    return-void

    .line 648
    :cond_f
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->setTetheringInterfaceMode(I)V

    return-void
.end method

.method private maybeUpdateServerModeInterfaceState(Ljava/lang/String;Z)V
    .registers 6

    .line 806
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    if-nez v0, :cond_5

    goto :goto_14

    .line 807
    :cond_5
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_14

    .line 808
    :cond_10
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheredInterfaceWasAvailable:Z

    if-ne p2, v0, :cond_15

    :goto_14
    return-void

    .line 810
    :cond_15
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_21

    const-string v2, "Tracking"

    goto :goto_23

    :cond_21
    const-string v2, "No longer tracking"

    :goto_23
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " interface in server mode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 813
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 822
    :goto_3c
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;

    if-ge v1, v0, :cond_52

    .line 815
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;

    if-eqz p2, :cond_4c

    .line 817
    invoke-direct {p0, v2, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->notifyTetheredInterfaceAvailable(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;Ljava/lang/String;)V

    goto :goto_4f

    .line 819
    :cond_4c
    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->notifyTetheredInterfaceUnavailable(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V

    :goto_4f
    add-int/lit8 v1, v1, 0x1

    goto :goto_3c

    .line 822
    :cond_52
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 823
    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheredInterfaceWasAvailable:Z

    return-void
.end method

.method private notifyTetheredInterfaceAvailable(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;Ljava/lang/String;)V
    .registers 3

    .line 631
    :try_start_0
    invoke-interface {p1, p2}, Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;->onAvailable(Ljava/lang/String;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 633
    sget-object p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TAG:Ljava/lang/String;

    const-string p2, "Error sending tethered interface available callback"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private notifyTetheredInterfaceUnavailable(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 3

    .line 639
    :try_start_0
    invoke-interface {p1}, Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;->onUnavailable()V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 641
    sget-object p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TAG:Ljava/lang/String;

    const-string v0, "Error sending tethered interface available callback"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private parseEthernetConfig(Ljava/lang/String;)V
    .registers 5

    .line 850
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetConfigParser;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mDeps:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$Dependencies;

    .line 851
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$Dependencies;->isAtLeastB()Z

    move-result v1

    invoke-direct {v0, p1, v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetConfigParser;-><init>(Ljava/lang/String;Z)V

    .line 852
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetConfigParser;->mIface:Ljava/lang/String;

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetConfigParser;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {p1, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 854
    iget-object p1, v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetConfigParser;->mIpConfig:Landroid/net/IpConfiguration;

    if-eqz p1, :cond_1f

    .line 855
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$EthernetConfigParser;->mIface:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1f
    return-void
.end method

.method private postAndWaitForRunnable(Ljava/lang/Runnable;)V
    .registers 4

    .line 935
    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0}, Landroid/os/ConditionVariable;-><init>()V

    .line 936
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda12;

    invoke-direct {v1, p1, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda12;-><init>(Ljava/lang/Runnable;Landroid/os/ConditionVariable;)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p0

    if-eqz p0, :cond_17

    const-wide/16 p0, 0x7d0

    .line 940
    invoke-virtual {v0, p0, p1}, Landroid/os/ConditionVariable;->block(J)Z

    :cond_17
    return-void
.end method

.method private removeInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)V
    .registers 3

    .line 706
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->removeInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)V

    .line 707
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->maybeUpdateServerModeInterfaceState(Ljava/lang/String;Z)V

    return-void
.end method

.method private removeTestCapabilityData()V
    .registers 2

    .line 604
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda11;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method private removeTestData()V
    .registers 1

    .line 588
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->removeTestIpData()V

    .line 589
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->removeTestCapabilityData()V

    return-void
.end method

.method private removeTestIpData()V
    .registers 5

    .line 593
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 594
    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 595
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 596
    sget-object v2, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TEST_IFACE_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 597
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mConfigStore:Landroid/net/connectivity/com/android/server/ethernet/EthernetConfigStore;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetConfigStore;->write(Ljava/lang/String;Landroid/net/IpConfiguration;)V

    .line 598
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_a

    :cond_2c
    return-void
.end method

.method private setInterfaceAdministrativeState(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V
    .registers 6

    .line 773
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIsEthernetEnabled:Z

    if-nez v0, :cond_a

    .line 774
    const-string p0, "Cannot enable/disable interface when ethernet is disabled"

    invoke-virtual {p3, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;->onError(Ljava/lang/String;)V

    return-void

    .line 777
    :cond_a
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getInterfaceState(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 778
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Failed to enable/disable absent interface: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;->onError(Ljava/lang/String;)V

    return-void

    .line 781
    :cond_22
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getInterfaceRole(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3b

    .line 783
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Failed to enable/disable interface in server mode: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;->onError(Ljava/lang/String;)V

    return-void

    .line 787
    :cond_3b
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->setInterfaceUpState(Ljava/lang/String;Z)V

    .line 788
    invoke-virtual {p3, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;->onResult(Ljava/lang/String;)V

    return-void
.end method

.method private setInterfaceUpState(Ljava/lang/String;Z)V
    .registers 5

    .line 976
    invoke-static {p1}, Landroid/system/Os;->if_nametoindex(Ljava/lang/String;)I

    move-result p0

    if-eqz p2, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, -0x2

    .line 977
    :goto_9
    filled-new-array {v0}, [I

    move-result-object v0

    .line 976
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->setInterfaceFlags(I[I)Z

    move-result p0

    if-nez p0, :cond_30

    .line 978
    sget-object p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to set interface "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_24

    const-string p1, " up"

    goto :goto_26

    :cond_24
    const-string p1, " down"

    :goto_26
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_30
    return-void
.end method

.method private setTetheringInterfaceMode(I)V
    .registers 5

    .line 652
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Setting tethering interface mode to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    iput p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterfaceMode:I

    .line 654
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    if-eqz p1, :cond_30

    .line 655
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->removeInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)V

    .line 656
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringTrackingReason:Ljava/util/EnumSet;

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->addInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Ljava/util/EnumSet;)V

    .line 659
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    .line 660
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getInterfaceTrackingReason(Ljava/lang/String;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->broadcastInterfaceStateChange(Ljava/lang/String;Ljava/util/EnumSet;)V

    :cond_30
    return-void
.end method

.method private stopTrackingInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)V
    .registers 4

    .line 712
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    .line 713
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getInterfaceTrackingReason(Ljava/lang/String;)Ljava/util/EnumSet;

    move-result-object v1

    .line 714
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->removeInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;)V

    .line 715
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    if-eqz p1, :cond_1e

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1e

    const/4 p1, 0x0

    .line 716
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    .line 717
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringTrackingReason:Ljava/util/EnumSet;

    .line 719
    :cond_1e
    invoke-virtual {p0, v0, v1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->broadcastInterfaceStateChange(Ljava/lang/String;Ljava/util/EnumSet;)V

    return-void
.end method

.method private trackInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Ljava/util/EnumSet;)V
    .registers 7

    .line 827
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    .line 828
    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "trackInterface: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 832
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    if-nez v1, :cond_2f

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->REGEX:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    .line 833
    invoke-virtual {p2, v1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 834
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringInterface:Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    .line 835
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mTetheringTrackingReason:Ljava/util/EnumSet;

    .line 838
    :cond_2f
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->addInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Ljava/util/EnumSet;)V

    .line 840
    invoke-virtual {p0, v0, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->broadcastInterfaceStateChange(Ljava/lang/String;Ljava/util/EnumSet;)V

    return-void
.end method

.method private unicastEthernetStateChange(Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;Z)V
    .registers 3

    .line 962
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->ensureRunningOnEthernetServiceThread()V

    .line 963
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->isEthernetEnabledAsInt(Z)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->onEthernetStateChanged(I)V

    return-void
.end method

.method private updateInterfaceState(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Z)V
    .registers 6

    .line 792
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    .line 793
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getInterfaceMode(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_c

    goto :goto_1b

    .line 800
    :cond_c
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {v1, p1, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->updateInterfaceLinkState(Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;Z)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 801
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getInterfaceTrackingReason(Ljava/lang/String;)Ljava/util/EnumSet;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->broadcastInterfaceStateChange(Ljava/lang/String;Ljava/util/EnumSet;)V

    :cond_1b
    :goto_1b
    return-void
.end method

.method private writeIpConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;)V
    .registers 4

    .line 396
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mConfigStore:Landroid/net/connectivity/com/android/server/ethernet/EthernetConfigStore;

    invoke-virtual {v0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetConfigStore;->write(Ljava/lang/String;Landroid/net/IpConfiguration;)V

    .line 397
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method addListener(Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;)V
    .registers 4

    .line 543
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda7;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected broadcastInterfaceStateChange(Ljava/lang/String;Ljava/util/EnumSet;)V
    .registers 12

    .line 414
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->ensureRunningOnEthernetServiceThread()V

    .line 415
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getInterfaceState(Ljava/lang/String;)I

    move-result v3

    .line 416
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getInterfaceRole(Ljava/lang/String;)I

    move-result v4

    .line 417
    invoke-direct {p0, p1, v3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getIpConfigurationForCallback(Ljava/lang/String;I)Landroid/net/IpConfiguration;

    move-result-object v5

    .line 418
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->isRestrictedInterface(Ljava/lang/String;)Z

    move-result v6

    .line 419
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v7

    const/4 v0, 0x0

    move v8, v0

    .line 425
    :goto_1b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    if-ge v8, v7, :cond_3a

    .line 421
    invoke-virtual {v0, v8}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;

    if-eqz v6, :cond_30

    .line 422
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->hasUseRestrictedNetworksPermission()Z

    move-result v1

    if-nez v1, :cond_30

    move-object v1, p1

    move-object v2, p2

    goto :goto_35

    :cond_30
    move-object v1, p1

    move-object v2, p2

    .line 423
    invoke-virtual/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->onInterfaceStateChanged(Ljava/lang/String;Ljava/util/EnumSet;IILandroid/net/IpConfiguration;)V

    :goto_35
    add-int/lit8 v8, v8, 0x1

    move-object p1, v1

    move-object p2, v2

    goto :goto_1b

    .line 425
    :cond_3a
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method dump(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 983
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p2, p1, p3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda4;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;Ljava/io/FileDescriptor;[Ljava/lang/String;)V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->postAndWaitForRunnable(Ljava/lang/Runnable;)V

    return-void
.end method

.method getClientModeInterfacesSorted(Z)[Ljava/lang/String;
    .registers 2

    .line 504
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->getInterfacesSorted(Z)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getEthernetInterfaceList()Ljava/util/List;
    .registers 6

    .line 508
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 511
    :try_start_5
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v1
    :try_end_9
    .catch Ljava/net/SocketException; {:try_start_5 .. :try_end_9} :catch_2e

    .line 524
    :cond_9
    :goto_9
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 525
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/NetworkInterface;

    .line 526
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->inferTrackingReason(Ljava/lang/String;)Ljava/util/EnumSet;

    move-result-object v3

    sget-object v4, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->REGEX:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-virtual {v3, v4}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 527
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_2d
    return-object v0

    :catch_2e
    move-exception p0

    .line 513
    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TAG:Ljava/lang/String;

    const-string v2, "Failed to get ethernet interfaces: "

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method getIpConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;
    .registers 2

    .line 486
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/IpConfiguration;

    return-object p0
.end method

.method isRestrictedInterface(Ljava/lang/String;)Z
    .registers 2

    .line 538
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/NetworkCapabilities;

    if-eqz p0, :cond_14

    const/16 p1, 0xd

    .line 539
    invoke-virtual {p0, p1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-nez p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public isTrackingInterfaceByRegex(Ljava/lang/String;)Z
    .registers 2

    .line 491
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->getTrackingReason(Ljava/lang/String;)Ljava/util/EnumSet;

    move-result-object p0

    sget-object p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->REGEX:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-virtual {p0, p1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isValidTestInterface(Ljava/lang/String;)Z
    .registers 2

    .line 931
    sget-object p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TEST_IFACE_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    return p0
.end method

.method public releaseTetheredInterface(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 4

    .line 623
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method removeListener(Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;)V
    .registers 4

    .line 561
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda8;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public requestTetheredInterface(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 4

    .line 608
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda5;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected setEthernetEnabled(Z)V
    .registers 4

    .line 946
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda9;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setIncludeTestInterfaces(I)V
    .registers 4

    .line 566
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setInterfaceEnabled(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V
    .registers 6

    .line 482
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda6;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method start()V
    .registers 6

    .line 363
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory;->register()V

    .line 364
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mConfigStore:Landroid/net/connectivity/com/android/server/ethernet/EthernetConfigStore;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetConfigStore;->read()V

    .line 366
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mConfigStore:Landroid/net/connectivity/com/android/server/ethernet/EthernetConfigStore;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetConfigStore;->getIpConfigurations()Landroid/util/ArrayMap;

    move-result-object v0

    const/4 v1, 0x0

    .line 367
    :goto_11
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_2b

    .line 368
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/IpConfiguration;

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 371
    :cond_2b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected unicastInterfaceStateChange(Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;Ljava/lang/String;)V
    .registers 9

    .line 433
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->ensureRunningOnEthernetServiceThread()V

    .line 434
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getInterfaceTrackingReason(Ljava/lang/String;)Ljava/util/EnumSet;

    move-result-object v2

    .line 435
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getInterfaceState(Ljava/lang/String;)I

    move-result v3

    .line 436
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getInterfaceRole(Ljava/lang/String;)I

    move-result v4

    .line 437
    invoke-direct {p0, p2, v3}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->getIpConfigurationForCallback(Ljava/lang/String;I)Landroid/net/IpConfiguration;

    move-result-object v5

    move-object v0, p1

    move-object v1, p2

    .line 438
    invoke-virtual/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/ethernet/EthernetListener;->onInterfaceStateChanged(Ljava/lang/String;Ljava/util/EnumSet;IILandroid/net/IpConfiguration;)V

    return-void
.end method

.method protected updateConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V
    .registers 13

    .line 447
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateConfiguration, iface: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", capabilities: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", ipConfig: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p2, :cond_28

    const/4 v0, 0x0

    :goto_26
    move-object v4, v0

    goto :goto_2e

    .line 454
    :cond_28
    new-instance v0, Landroid/net/IpConfiguration;

    invoke-direct {v0, p2}, Landroid/net/IpConfiguration;-><init>(Landroid/net/IpConfiguration;)V

    goto :goto_26

    :goto_2e
    if-eqz p2, :cond_33

    .line 456
    invoke-direct {p0, p1, v4}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->writeIpConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;)V

    :cond_33
    if-eqz p3, :cond_3a

    .line 460
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1, p3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 462
    :cond_3a
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;

    move-object v2, p0

    move-object v3, p1

    move-object v6, p2

    move-object v5, p3

    move-object v7, p4

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda10;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/IpConfiguration;Landroid/net/connectivity/com/android/server/ethernet/EthernetCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method updateIpConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;)V
    .registers 6

    .line 380
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateIpConfiguration, iface: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", cfg: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->writeIpConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;)V

    .line 383
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Ljava/lang/String;Landroid/net/IpConfiguration;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
