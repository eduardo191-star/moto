.class public Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;
.super Ljava/lang/Object;
.source "EthernetTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$Dependencies;,
        Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;,
        Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;,
        Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$ListenerInfo;,
        Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetConfigParser;
    }
.end annotation


# static fields
.field public static final DEFAULT_CAPABILITIES:Landroid/net/NetworkCapabilities;

.field private static final TAG:Ljava/lang/String; = "EthernetTracker"

.field private static final sLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;


# instance fields
.field private final mConfigStore:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;

.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$Dependencies;

.field private final mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

.field private final mHandler:Landroid/os/Handler;

.field private final mIfaceMatch:Ljava/lang/String;

.field private volatile mIncludeTestInterfaces:Z

.field private final mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

.field private mIsEthernetEnabled:Z

.field private final mListeners:Landroid/os/RemoteCallbackList;

.field private final mNetd:Landroid/net/connectivity/android/net/INetd;

.field private final mNetlinkMonitor:Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;

.field private final mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

.field private final mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;

.field private mTetheredInterfaceWasAvailable:Z

.field private mTetheringInterface:Ljava/lang/String;

.field private mTetheringInterfaceHwAddr:Ljava/lang/String;

.field private mTetheringInterfaceMode:I


# direct methods
.method public static synthetic $r8$lambda$0fgyCcS9r2y4-opZQDKpEPa2TTc(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/IEthernetServiceListener;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->lambda$removeListener$5(Landroid/net/IEthernetServiceListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$0g4aEy_tmL6Yt3bPdqX2hciZc8Y(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->lambda$start$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$ENObbM1fytvxUm8beCrKfvoXdb0(Ljava/lang/Runnable;Landroid/os/ConditionVariable;)V
    .registers 2

    .line 827
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 828
    invoke-virtual {p1}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method

.method public static synthetic $r8$lambda$G_XWDEq50GyscS_-jdcmuU5yhAQ(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->lambda$releaseTetheredInterface$9(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JgFQMFcYxPdpjwvO18pZYcZvTfM(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->lambda$setEthernetEnabled$11(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$LBT9GYM5lB3ialztcdKM9QNhTNA(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->lambda$setInterfaceEnabled$3(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QNmTU1Ni35WmdGWuNVtYqPqX2fs(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->lambda$requestTetheredInterface$8(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$T-3mt5HSlRNW7-tLmajhy-ZUr4o(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/IEthernetServiceListener;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->lambda$addListener$4(Landroid/net/IEthernetServiceListener;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$duedV2Q_jMm0te4JTeUuaWJ1-Zs(Ljava/lang/String;)Z
    .registers 2

    .line 527
    const-string v0, "testtap\\d+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$e3lQJxsVG7HNteMfZPH5S9mQq3c(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/IpConfiguration;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->lambda$updateConfiguration$2(Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/IpConfiguration;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$eAiK2tgbAOW2jxL8LUPj6LD-kLg(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;Ljava/io/FileDescriptor;[Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->lambda$dump$12(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;Ljava/io/FileDescriptor;[Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fBtH5EQkHtLJek-l4yMMmg4RQbk(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->lambda$setIncludeTestInterfaces$6(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$jXjkwUlqoxOf4VMbSqUswFKxxtw(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;Landroid/net/IpConfiguration;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->lambda$updateIpConfiguration$1(Ljava/lang/String;Landroid/net/IpConfiguration;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmFactory(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTetheringInterface(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misValidEthernetInterface(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->isValidEthernetInterface(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mmaybeTrackInterface(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->maybeTrackInterface(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmaybeUntetherInterface(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->maybeUntetherInterface()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopTrackingInterface(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->stopTrackingInterface(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateInterfaceState(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->updateInterfaceState(Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsLog()Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->sLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 99
    const-class v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 105
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-direct {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;-><init>(Ljava/lang/String;)V

    sput-object v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->sLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 108
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities$Builder;-><init>()V

    const/4 v1, 0x3

    .line 109
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xc

    .line 110
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x14

    .line 111
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xb

    .line 112
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0xd

    .line 113
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x12

    .line 114
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x15

    .line 115
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v1, 0x1c

    .line 116
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const v1, 0x186a0

    .line 118
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setLinkUpstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 119
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setLinkDownstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 120
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->DEFAULT_CAPABILITIES:Landroid/net/NetworkCapabilities;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;Landroid/net/connectivity/android/net/INetd;)V
    .registers 11

    .line 257
    new-instance v5, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$Dependencies;

    invoke-direct {v5}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$Dependencies;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$Dependencies;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$Dependencies;)V
    .registers 9

    .line 263
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 134
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIncludeTestInterfaces:Z

    .line 137
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    .line 139
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    .line 150
    new-instance v1, Landroid/os/RemoteCallbackList;

    invoke-direct {v1}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    .line 152
    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker-IA;)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;

    const/4 v1, 0x1

    .line 163
    iput v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterfaceMode:I

    .line 165
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheredInterfaceWasAvailable:Z

    .line 167
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIsEthernetEnabled:Z

    .line 264
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mContext:Landroid/content/Context;

    .line 265
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    .line 266
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    .line 267
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 268
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mDeps:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$Dependencies;

    .line 271
    invoke-virtual {p5, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$Dependencies;->getInterfaceRegexFromResource(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    .line 273
    const-string p3, "*"

    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4b

    .line 274
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p2

    if-eqz p2, :cond_49

    .line 276
    const-string p2, "(usb|eth)\\d+"

    goto :goto_4b

    .line 279
    :cond_49
    const-string p2, "eth\\d+"

    .line 282
    :cond_4b
    :goto_4b
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIfaceMatch:Ljava/lang/String;

    .line 285
    invoke-virtual {p5, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$Dependencies;->getInterfaceConfigFromResource(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p1

    .line 286
    array-length p2, p1

    :goto_52
    if-ge v0, p2, :cond_5c

    aget-object p3, p1, v0

    .line 287
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->parseEthernetConfig(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_52

    .line 290
    :cond_5c
    new-instance p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;

    invoke-direct {p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mConfigStore:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;

    .line 291
    new-instance p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    invoke-direct {p1, p0, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetNetlinkMonitor;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/os/Handler;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mNetlinkMonitor:Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;

    return-void
.end method

.method private addInterface(Ljava/lang/String;)V
    .registers 10

    const/4 v0, 0x0

    .line 639
    :try_start_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/NetdUtils;->getInterfaceConfigParcel(Landroid/net/connectivity/android/net/INetd;Ljava/lang/String;)Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;

    move-result-object v0

    .line 641
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIsEthernetEnabled:Z

    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->setInterfaceUpState(Ljava/lang/String;Z)V
    :try_end_c
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_c} :catch_d

    goto :goto_21

    :catch_d
    move-exception v1

    .line 645
    sget-object v2, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Error upping interface "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_21
    if-nez v0, :cond_3c

    .line 649
    sget-object p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Null interface config parcelable for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Bailing out."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 653
    :cond_3c
    iget-object v1, v0, Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;->hwAddr:Ljava/lang/String;

    .line 655
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getInterfaceMode(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v2, v3, :cond_4c

    .line 656
    invoke-direct {p0, p1, v4}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->maybeUpdateServerModeInterfaceState(Ljava/lang/String;Z)V

    .line 657
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterfaceHwAddr:Ljava/lang/String;

    return-void

    .line 661
    :cond_4c
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/NetworkCapabilities;

    if-nez v2, :cond_6a

    .line 664
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/NetworkCapabilities;

    if-nez v2, :cond_6a

    .line 666
    const-string v2, "testtap\\d+"

    invoke-virtual {p1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    .line 667
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->createDefaultNetworkCapabilities(Z)Landroid/net/NetworkCapabilities;

    move-result-object v2

    .line 671
    :cond_6a
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getOrCreateIpConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;

    move-result-object v3

    .line 672
    sget-object v5, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Tracking interface in client mode: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    invoke-virtual {v5, p1, v1, v3, v2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->addInterface(Ljava/lang/String;Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;)V

    .line 678
    const-string v1, "running"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/NetdUtils;->hasFlag(Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_93

    .line 682
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    invoke-virtual {p0, p1, v4}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->updateInterfaceLinkState(Ljava/lang/String;Z)Z

    :cond_93
    return-void
.end method

.method private broadcastEthernetStateChange(Z)V
    .registers 6

    .line 862
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->ensureRunningOnEthernetServiceThread()V

    .line 863
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 872
    :goto_a
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_1e

    .line 866
    :try_start_e
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/IEthernetServiceListener;

    .line 867
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->isEthernetEnabledAsInt(Z)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/net/IEthernetServiceListener;->onEthernetStateChanged(I)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_1b} :catch_1b

    :catch_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 872
    :cond_1e
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private static createDefaultNetworkCapabilities(Z)Landroid/net/NetworkCapabilities;
    .registers 3

    .line 791
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->DEFAULT_CAPABILITIES:Landroid/net/NetworkCapabilities;

    invoke-direct {v0, v1}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    if-eqz p0, :cond_d

    const/4 p0, 0x7

    .line 794
    invoke-virtual {v0, p0}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    .line 797
    :cond_d
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private ensureRunningOnEthernetServiceThread()V
    .registers 1

    .line 331
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    return-void
.end method

.method private getAllInterfaces()Ljava/util/List;
    .registers 4

    .line 426
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    const/4 v2, 0x1

    .line 427
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->getAvailableInterfaces(Z)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/List;->of([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 429
    iget v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterfaceMode:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1c

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    if-eqz p0, :cond_1c

    .line 430
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1c
    return-object v0
.end method

.method private getInterfaceMode(Ljava/lang/String;)I
    .registers 3

    .line 613
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 614
    iget p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterfaceMode:I

    return p0

    :cond_b
    const/4 p0, 0x1

    return p0
.end method

.method private getInterfaceRole(Ljava/lang/String;)I
    .registers 3

    .line 602
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x1

    return p0

    .line 606
    :cond_a
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getInterfaceMode(Ljava/lang/String;)I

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

    .line 589
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 590
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->getInterfaceState(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 592
    :cond_f
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getInterfaceMode(Ljava/lang/String;)I

    move-result p0

    const/4 p1, 0x2

    if-ne p0, p1, :cond_17

    return p1

    :cond_17
    const/4 p0, 0x0

    return p0
.end method

.method private getIpConfigurationForCallback(Ljava/lang/String;I)Landroid/net/IpConfiguration;
    .registers 3

    if-nez p2, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 327
    :cond_4
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getOrCreateIpConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;

    move-result-object p0

    return-object p0
.end method

.method private getOrCreateIpConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;
    .registers 2

    .line 801
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/IpConfiguration;

    if-eqz p0, :cond_b

    return-object p0

    .line 803
    :cond_b
    new-instance p0, Landroid/net/IpConfiguration;

    invoke-direct {p0}, Landroid/net/IpConfiguration;-><init>()V

    .line 804
    sget-object p1, Landroid/net/IpConfiguration$IpAssignment;->DHCP:Landroid/net/IpConfiguration$IpAssignment;

    invoke-virtual {p0, p1}, Landroid/net/IpConfiguration;->setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V

    .line 805
    sget-object p1, Landroid/net/IpConfiguration$ProxySettings;->NONE:Landroid/net/IpConfiguration$ProxySettings;

    invoke-virtual {p0, p1}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    return-object p0
.end method

.method private isEthernetEnabledAsInt(Z)I
    .registers 2

    .line 0
    return p1
.end method

.method private isValidEthernetInterface(Ljava/lang/String;)Z
    .registers 3

    .line 810
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIfaceMatch:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->isValidTestInterface(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    return p0

    :cond_11
    :goto_11
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$addListener$4(Landroid/net/IEthernetServiceListener;Z)V
    .registers 6

    .line 475
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$ListenerInfo;

    invoke-direct {v1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$ListenerInfo;-><init>(Z)V

    invoke-virtual {v0, p1, v1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    return-void

    .line 479
    :cond_e
    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getClientModeInterfaces(Z)[Ljava/lang/String;

    move-result-object p2

    array-length v0, p2

    const/4 v1, 0x0

    :goto_14
    if-ge v1, v0, :cond_1e

    aget-object v2, p2, v1

    .line 480
    invoke-virtual {p0, p1, v2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->unicastInterfaceStateChange(Landroid/net/IEthernetServiceListener;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 482
    :cond_1e
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    if-eqz p2, :cond_2a

    iget v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterfaceMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2a

    .line 483
    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->unicastInterfaceStateChange(Landroid/net/IEthernetServiceListener;Ljava/lang/String;)V

    .line 486
    :cond_2a
    iget-boolean p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIsEthernetEnabled:Z

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->unicastEthernetStateChange(Landroid/net/IEthernetServiceListener;Z)V

    return-void
.end method

.method private synthetic lambda$dump$12(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;Ljava/io/FileDescriptor;[Ljava/lang/String;)V
    .registers 9

    .line 884
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 886
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIsEthernetEnabled:Z

    if-eqz v0, :cond_12

    const-string v0, "enabled"

    goto :goto_14

    :cond_12
    const-string v0, "disabled"

    :goto_14
    const-string v1, "Ethernet State: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 885
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 887
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ethernet interface name filter: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIfaceMatch:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 888
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Interface used for tethering: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 889
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Tethering interface mode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterfaceMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 890
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Tethered interface requests: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;

    .line 891
    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 890
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 892
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Listeners: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 893
    const-string v0, "IP Configurations:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 894
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 895
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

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

    .line 896
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_96

    .line 898
    :cond_c0
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 899
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 901
    const-string v0, "Network Capabilities:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 902
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 903
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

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

    .line 904
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_d8

    .line 906
    :cond_100
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 907
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 909
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    invoke-virtual {p0, p2, p1, p3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->dump(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$releaseTetheredInterface$9(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 3

    .line 549
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 550
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->maybeUntetherInterface()V

    return-void
.end method

.method private synthetic lambda$removeListener$5(Landroid/net/IEthernetServiceListener;)V
    .registers 2

    .line 491
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    return-void
.end method

.method private synthetic lambda$requestTetheredInterface$8(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 4

    .line 532
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_17

    .line 536
    :cond_9
    iget v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterfaceMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_18

    .line 537
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheredInterfaceWasAvailable:Z

    if-eqz v0, :cond_17

    .line 538
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->notifyTetheredInterfaceAvailable(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;Ljava/lang/String;)V

    :cond_17
    :goto_17
    return-void

    .line 543
    :cond_18
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->setTetheringInterfaceMode(I)V

    return-void
.end method

.method private synthetic lambda$setEthernetEnabled$11(Z)V
    .registers 4

    .line 837
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIsEthernetEnabled:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 839
    :cond_5
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIsEthernetEnabled:Z

    .line 840
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getAllInterfaces()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 841
    invoke-direct {p0, v1, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->setInterfaceUpState(Ljava/lang/String;Z)V

    goto :goto_f

    .line 843
    :cond_1f
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIsEthernetEnabled:Z

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->broadcastEthernetStateChange(Z)V

    return-void
.end method

.method private synthetic lambda$setIncludeTestInterfaces$6(Z)V
    .registers 4

    .line 496
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIncludeTestInterfaces:Z

    if-eqz p1, :cond_8

    .line 498
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->trackAvailableInterfaces()V

    return-void

    .line 500
    :cond_8
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->removeTestData()V

    .line 502
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getAllInterfaces()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 503
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->isValidEthernetInterface(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_26

    goto :goto_13

    .line 504
    :cond_26
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->stopTrackingInterface(Ljava/lang/String;)V

    goto :goto_13

    :cond_2a
    return-void
.end method

.method private synthetic lambda$setInterfaceEnabled$3(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V
    .registers 4

    .line 413
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->setInterfaceAdministrativeState(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V

    return-void
.end method

.method private synthetic lambda$start$0()V
    .registers 2

    .line 304
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mNetlinkMonitor:Landroid/net/connectivity/com/android/net/module/util/ip/NetlinkMonitor;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->start()Z

    .line 305
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->trackAvailableInterfaces()V

    return-void
.end method

.method private synthetic lambda$updateConfiguration$2(Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/IpConfiguration;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V
    .registers 7

    .line 398
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->updateInterface(Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;)V

    if-eqz p4, :cond_a

    .line 402
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->broadcastInterfaceStateChange(Ljava/lang/String;)V

    .line 407
    :cond_a
    invoke-virtual {p5, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;->onResult(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$updateIpConfiguration$1(Ljava/lang/String;Landroid/net/IpConfiguration;)V
    .registers 5

    .line 315
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->updateInterface(Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;)V

    .line 316
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->broadcastInterfaceStateChange(Ljava/lang/String;)V

    return-void
.end method

.method private maybeTrackInterface(Ljava/lang/String;)V
    .registers 4

    .line 742
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_31

    .line 746
    :cond_11
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->TAG:Ljava/lang/String;

    const-string v1, "maybeTrackInterface: "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 749
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    if-nez v0, :cond_2a

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 750
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    .line 753
    :cond_2a
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->addInterface(Ljava/lang/String;)V

    .line 755
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->broadcastInterfaceStateChange(Ljava/lang/String;)V

    return-void

    .line 743
    :cond_31
    :goto_31
    sget-object p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ignoring already-tracked interface "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private maybeUntetherInterface()V
    .registers 3

    .line 571
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v0

    if-lez v0, :cond_9

    goto :goto_e

    .line 572
    :cond_9
    iget v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterfaceMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_f

    :goto_e
    return-void

    .line 573
    :cond_f
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->setTetheringInterfaceMode(I)V

    return-void
.end method

.method private maybeUpdateServerModeInterfaceState(Ljava/lang/String;Z)V
    .registers 6

    .line 719
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheredInterfaceWasAvailable:Z

    if-eq p2, v0, :cond_4f

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_4f

    .line 723
    :cond_d
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_19

    const-string v2, "Tracking"

    goto :goto_1b

    :cond_19
    const-string v2, "No longer tracking"

    :goto_1b
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " interface in server mode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 726
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 735
    :goto_34
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheredInterfaceRequests:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;

    if-ge v1, v0, :cond_4a

    .line 728
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;

    if-eqz p2, :cond_44

    .line 730
    invoke-direct {p0, v2, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->notifyTetheredInterfaceAvailable(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;Ljava/lang/String;)V

    goto :goto_47

    .line 732
    :cond_44
    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->notifyTetheredInterfaceUnavailable(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V

    :goto_47
    add-int/lit8 v1, v1, 0x1

    goto :goto_34

    .line 735
    :cond_4a
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 736
    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheredInterfaceWasAvailable:Z

    :cond_4f
    :goto_4f
    return-void
.end method

.method private notifyTetheredInterfaceAvailable(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;Ljava/lang/String;)V
    .registers 3

    .line 556
    :try_start_0
    invoke-interface {p1, p2}, Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;->onAvailable(Ljava/lang/String;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 558
    sget-object p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->TAG:Ljava/lang/String;

    const-string p2, "Error sending tethered interface available callback"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private notifyTetheredInterfaceUnavailable(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 3

    .line 564
    :try_start_0
    invoke-interface {p1}, Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;->onUnavailable()V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 566
    sget-object p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->TAG:Ljava/lang/String;

    const-string v0, "Error sending tethered interface available callback"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private parseEthernetConfig(Ljava/lang/String;)V
    .registers 5

    .line 781
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetConfigParser;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mDeps:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$Dependencies;

    .line 782
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$Dependencies;->isAtLeastB()Z

    move-result v1

    invoke-direct {v0, p1, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetConfigParser;-><init>(Ljava/lang/String;Z)V

    .line 783
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetConfigParser;->mIface:Ljava/lang/String;

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetConfigParser;->mCaps:Landroid/net/NetworkCapabilities;

    invoke-virtual {p1, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 785
    iget-object p1, v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetConfigParser;->mIpConfig:Landroid/net/IpConfiguration;

    if-eqz p1, :cond_1f

    .line 786
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetConfigParser;->mIface:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1f
    return-void
.end method

.method private postAndWaitForRunnable(Ljava/lang/Runnable;)V
    .registers 4

    .line 825
    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0}, Landroid/os/ConditionVariable;-><init>()V

    .line 826
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda12;

    invoke-direct {v1, p1, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda12;-><init>(Ljava/lang/Runnable;Landroid/os/ConditionVariable;)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p0

    if-eqz p0, :cond_17

    const-wide/16 p0, 0x7d0

    .line 830
    invoke-virtual {v0, p0, p1}, Landroid/os/ConditionVariable;->block(J)Z

    :cond_17
    return-void
.end method

.method private removeInterface(Ljava/lang/String;)V
    .registers 3

    .line 620
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->removeInterface(Ljava/lang/String;)Z

    const/4 v0, 0x0

    .line 621
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->maybeUpdateServerModeInterfaceState(Ljava/lang/String;Z)V

    return-void
.end method

.method private removeTestCapabilityData()V
    .registers 2

    .line 527
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    new-instance v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda11;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method private removeTestData()V
    .registers 1

    .line 511
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->removeTestIpData()V

    .line 512
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->removeTestCapabilityData()V

    return-void
.end method

.method private removeTestIpData()V
    .registers 5

    .line 516
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 517
    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    .line 518
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 519
    const-string v2, "testtap\\d+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 520
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mConfigStore:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->write(Ljava/lang/String;Landroid/net/IpConfiguration;)V

    .line 521
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_a

    :cond_28
    return-void
.end method

.method private setInterfaceAdministrativeState(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V
    .registers 6

    .line 687
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIsEthernetEnabled:Z

    if-nez v0, :cond_a

    .line 688
    const-string p0, "Cannot enable/disable interface when ethernet is disabled"

    invoke-virtual {p3, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;->onError(Ljava/lang/String;)V

    return-void

    .line 691
    :cond_a
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getInterfaceState(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 692
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Failed to enable/disable absent interface: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;->onError(Ljava/lang/String;)V

    return-void

    .line 695
    :cond_22
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getInterfaceRole(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3b

    .line 697
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Failed to enable/disable interface in server mode: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;->onError(Ljava/lang/String;)V

    return-void

    .line 701
    :cond_3b
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->setInterfaceUpState(Ljava/lang/String;Z)V

    .line 702
    invoke-virtual {p3, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;->onResult(Ljava/lang/String;)V

    return-void
.end method

.method private setInterfaceUpState(Ljava/lang/String;Z)V
    .registers 5

    .line 876
    invoke-static {p1}, Landroid/system/Os;->if_nametoindex(Ljava/lang/String;)I

    move-result p0

    if-eqz p2, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, -0x2

    .line 877
    :goto_9
    filled-new-array {v0}, [I

    move-result-object v0

    .line 876
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->setInterfaceFlags(I[I)Z

    move-result p0

    if-nez p0, :cond_30

    .line 878
    sget-object p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->TAG:Ljava/lang/String;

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

    .line 577
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Setting tethering interface mode to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    iput p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterfaceMode:I

    .line 579
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    if-eqz p1, :cond_26

    .line 580
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->removeInterface(Ljava/lang/String;)V

    .line 581
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->addInterface(Ljava/lang/String;)V

    .line 584
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->broadcastInterfaceStateChange(Ljava/lang/String;)V

    :cond_26
    return-void
.end method

.method private stopTrackingInterface(Ljava/lang/String;)V
    .registers 3

    .line 625
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->removeInterface(Ljava/lang/String;)V

    .line 626
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x0

    .line 627
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterface:Ljava/lang/String;

    .line 628
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mTetheringInterfaceHwAddr:Ljava/lang/String;

    .line 630
    :cond_10
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->broadcastInterfaceStateChange(Ljava/lang/String;)V

    return-void
.end method

.method private trackAvailableInterfaces()V
    .registers 3

    .line 759
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getEthernetInterfaceList()Ljava/util/List;

    move-result-object v0

    .line 760
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 761
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->maybeTrackInterface(Ljava/lang/String;)V

    goto :goto_8

    :cond_18
    return-void
.end method

.method private unicastEthernetStateChange(Landroid/net/IEthernetServiceListener;Z)V
    .registers 3

    .line 853
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->ensureRunningOnEthernetServiceThread()V

    .line 855
    :try_start_3
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->isEthernetEnabledAsInt(Z)I

    move-result p0

    invoke-interface {p1, p0}, Landroid/net/IEthernetServiceListener;->onEthernetStateChanged(I)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_a} :catch_a

    :catch_a
    return-void
.end method

.method private updateInterfaceState(Ljava/lang/String;Z)V
    .registers 5

    .line 706
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getInterfaceMode(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_8

    goto :goto_13

    .line 713
    :cond_8
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    invoke-virtual {v0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->updateInterfaceLinkState(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_13

    .line 714
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->broadcastInterfaceStateChange(Ljava/lang/String;)V

    :cond_13
    :goto_13
    return-void
.end method

.method private writeIpConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;)V
    .registers 4

    .line 322
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mConfigStore:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;

    invoke-virtual {v0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->write(Ljava/lang/String;Landroid/net/IpConfiguration;)V

    .line 323
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method addListener(Landroid/net/IEthernetServiceListener;Z)V
    .registers 5

    .line 474
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda9;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/IEthernetServiceListener;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected broadcastInterfaceStateChange(Ljava/lang/String;)V
    .registers 9

    .line 339
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->ensureRunningOnEthernetServiceThread()V

    .line 340
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getInterfaceState(Ljava/lang/String;)I

    move-result v0

    .line 341
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getInterfaceRole(Ljava/lang/String;)I

    move-result v1

    .line 342
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getIpConfigurationForCallback(Ljava/lang/String;I)Landroid/net/IpConfiguration;

    move-result-object v2

    .line 343
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->isRestrictedInterface(Ljava/lang/String;)Z

    move-result v3

    .line 344
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v4

    const/4 v5, 0x0

    :goto_1a
    if-ge v5, v4, :cond_39

    if-eqz v3, :cond_2b

    .line 348
    :try_start_1e
    iget-object v6, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v6, v5}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$ListenerInfo;

    .line 349
    iget-boolean v6, v6, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$ListenerInfo;->canUseRestrictedNetworks:Z

    if-nez v6, :cond_2b

    goto :goto_36

    .line 351
    :cond_2b
    iget-object v6, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v6, v5}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v6

    check-cast v6, Landroid/net/IEthernetServiceListener;

    invoke-interface {v6, p1, v0, v1, v2}, Landroid/net/IEthernetServiceListener;->onInterfaceStateChanged(Ljava/lang/String;IILandroid/net/IpConfiguration;)V
    :try_end_36
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_36} :catch_36

    :catch_36
    :goto_36
    add-int/lit8 v5, v5, 0x1

    goto :goto_1a

    .line 356
    :cond_39
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method dump(Ljava/io/FileDescriptor;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 883
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p2, p1, p3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda10;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;Ljava/io/FileDescriptor;[Ljava/lang/String;)V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->postAndWaitForRunnable(Ljava/lang/Runnable;)V

    return-void
.end method

.method getClientModeInterfaces(Z)[Ljava/lang/String;
    .registers 2

    .line 436
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->getAvailableInterfaces(Z)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getEthernetInterfaceList()Ljava/util/List;
    .registers 5

    .line 440
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 443
    :try_start_5
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v1
    :try_end_9
    .catch Ljava/net/SocketException; {:try_start_5 .. :try_end_9} :catch_28

    .line 457
    :cond_9
    :goto_9
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_27

    .line 458
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/NetworkInterface;

    .line 459
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->isValidEthernetInterface(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_27
    return-object v0

    :catch_28
    move-exception p0

    .line 445
    sget-object v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->TAG:Ljava/lang/String;

    const-string v2, "Failed to get ethernet interfaces: "

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method getIpConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;
    .registers 2

    .line 417
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/IpConfiguration;

    return-object p0
.end method

.method isRestrictedInterface(Ljava/lang/String;)Z
    .registers 2

    .line 469
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/NetworkCapabilities;

    if-eqz p0, :cond_14

    const/16 p1, 0xd

    .line 470
    invoke-virtual {p0, p1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-nez p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method protected isTrackingInterface(Ljava/lang/String;)Z
    .registers 2

    .line 422
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->hasInterface(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isValidTestInterface(Ljava/lang/String;)Z
    .registers 2

    .line 821
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIncludeTestInterfaces:Z

    if-eqz p0, :cond_e

    const-string p0, "testtap\\d+"

    invoke-virtual {p1, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public releaseTetheredInterface(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 4

    .line 548
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda5;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method removeListener(Landroid/net/IEthernetServiceListener;)V
    .registers 4

    .line 491
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda7;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/IEthernetServiceListener;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public requestTetheredInterface(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    .registers 4

    .line 531
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected setEthernetEnabled(Z)V
    .registers 4

    .line 836
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setIncludeTestInterfaces(Z)V
    .registers 4

    .line 495
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda4;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setInterfaceEnabled(Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V
    .registers 6

    .line 413
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;ZLandroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method start()V
    .registers 6

    .line 295
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mFactory:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->register()V

    .line 296
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mConfigStore:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->read()V

    .line 298
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mConfigStore:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetConfigStore;->getIpConfigurations()Landroid/util/ArrayMap;

    move-result-object v0

    const/4 v1, 0x0

    .line 299
    :goto_11
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_2b

    .line 300
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mIpConfigurations:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/IpConfiguration;

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 303
    :cond_2b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected unicastInterfaceStateChange(Landroid/net/IEthernetServiceListener;Ljava/lang/String;)V
    .registers 5

    .line 365
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->ensureRunningOnEthernetServiceThread()V

    .line 366
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getInterfaceState(Ljava/lang/String;)I

    move-result v0

    .line 367
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getInterfaceRole(Ljava/lang/String;)I

    move-result v1

    .line 368
    invoke-direct {p0, p2, v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->getIpConfigurationForCallback(Ljava/lang/String;I)Landroid/net/IpConfiguration;

    move-result-object p0

    .line 370
    :try_start_f
    invoke-interface {p1, p2, v0, v1, p0}, Landroid/net/IEthernetServiceListener;->onInterfaceStateChanged(Ljava/lang/String;IILandroid/net/IpConfiguration;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_12} :catch_12

    :catch_12
    return-void
.end method

.method protected updateConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V
    .registers 13

    .line 382
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->TAG:Ljava/lang/String;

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

    .line 389
    :cond_28
    new-instance v0, Landroid/net/IpConfiguration;

    invoke-direct {v0, p2}, Landroid/net/IpConfiguration;-><init>(Landroid/net/IpConfiguration;)V

    goto :goto_26

    :goto_2e
    if-eqz p2, :cond_33

    .line 391
    invoke-direct {p0, p1, v4}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->writeIpConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;)V

    :cond_33
    if-eqz p3, :cond_3a

    .line 395
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mNetworkCapabilities:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1, p3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 397
    :cond_3a
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda8;

    move-object v2, p0

    move-object v3, p1

    move-object v6, p2

    move-object v5, p3

    move-object v7, p4

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda8;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;Landroid/net/IpConfiguration;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method updateIpConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;)V
    .registers 6

    .line 311
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->TAG:Ljava/lang/String;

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

    .line 313
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->writeIpConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;)V

    .line 314
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$$ExternalSyntheticLambda6;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Ljava/lang/String;Landroid/net/IpConfiguration;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
