.class public Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;
.super Landroid/content/BroadcastReceiver;
.source "NetworkChangeNotifierAutoDetect.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;,
        Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;,
        Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;,
        Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;,
        Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$AndroidRDefaultNetworkCallback;,
        Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$DefaultNetworkCallback;,
        Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkConnectivityIntentFilter;,
        Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;,
        Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static final blacklist TAG:Ljava/lang/String;


# instance fields
.field private blacklist mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

.field private blacklist mDefaultNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

.field private final blacklist mHandler:Landroid/os/Handler;

.field private blacklist mIgnoreNextBroadcast:Z

.field private final blacklist mIntentFilter:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkConnectivityIntentFilter;

.field private final blacklist mLooper:Landroid/os/Looper;

.field private blacklist mNetworkCallback:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

.field private final blacklist mNetworkRequest:Landroid/net/NetworkRequest;

.field private blacklist mNetworkState:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

.field private final blacklist mObserver:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;

.field private blacklist mRegisterNetworkCallbackFailed:Z

.field private blacklist mRegistered:Z

.field private final blacklist mRegistrationPolicy:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;

.field private blacklist mShouldSignalObserver:Z

.field private blacklist mWifiManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;


# direct methods
.method public static synthetic blacklist $r8$lambda$MZAsJeLKzN2iiHCNB0i0B6s_vGE(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->lambda$setConnectivityManagerDelegateForTests$1(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$V4hXPSTBO6PQoLL41roukMeLCq8(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->lambda$setWifiManagerDelegateForTests$2(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$nIFu2qwTrWMsLsgV8RkQVfTH03U(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Ljava/lang/Runnable;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->lambda$runOnThread$0(Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmConnectivityManagerDelegate(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIgnoreNextBroadcast(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mIgnoreNextBroadcast:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmObserver(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mObserver:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRegistered(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistered:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIgnoreNextBroadcast(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mIgnoreNextBroadcast:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mconnectionTypeChanged(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->connectionTypeChanged()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mconnectionTypeChangedTo(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->connectionTypeChangedTo(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mrunOnThread(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Ljava/lang/Runnable;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$smconvertToConnectionType(II)I
    .registers 2

    invoke-static {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->convertToConnectionType(II)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smgetAllNetworksFiltered(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;Landroid/net/Network;)[Landroid/net/Network;
    .registers 2

    invoke-static {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->getAllNetworksFiltered(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;Landroid/net/Network;)[Landroid/net/Network;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 65
    nop

    .line 952
    const-class v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;)V
    .registers 8
    .param p1, "observer"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;
    .param p2, "policy"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;

    .line 1047
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 1048
    nop

    .line 1049
    const-string v0, "NetworkChangeNotifierAutoDetect.constructor"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 1050
    .local v0, "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_a
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    .line 1051
    .local v1, "myLooper":Landroid/os/Looper;
    nop

    .line 1052
    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mLooper:Landroid/os/Looper;

    .line 1053
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mHandler:Landroid/os/Handler;

    .line 1054
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mObserver:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;

    .line 1055
    new-instance v2, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    .line 1056
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    .line 1057
    nop

    .line 1061
    new-instance v2, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect-IA;)V

    iput-object v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkCallback:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    .line 1062
    new-instance v2, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v2}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 1064
    const/16 v4, 0xc

    invoke-virtual {v2, v4}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v2

    .line 1066
    const/16 v4, 0xf

    invoke-virtual {v2, v4}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v2

    .line 1067
    invoke-virtual {v2}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v2

    iput-object v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkRequest:Landroid/net/NetworkRequest;

    .line 1074
    nop

    .line 1075
    new-instance v2, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$AndroidRDefaultNetworkCallback;

    invoke-direct {v2, p0, v3}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$AndroidRDefaultNetworkCallback;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect-IA;)V

    iput-object v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mDefaultNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 1082
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->updateCurrentNetworkState()V

    .line 1083
    new-instance v2, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkConnectivityIntentFilter;

    invoke-direct {v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkConnectivityIntentFilter;-><init>()V

    iput-object v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mIntentFilter:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkConnectivityIntentFilter;

    .line 1084
    const/4 v2, 0x0

    iput-boolean v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mIgnoreNextBroadcast:Z

    .line 1085
    iput-boolean v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mShouldSignalObserver:Z

    .line 1086
    iput-object p2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistrationPolicy:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;

    .line 1087
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistrationPolicy:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;

    invoke-virtual {v2, p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;->init(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)V

    .line 1088
    const/4 v2, 0x1

    iput-boolean v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mShouldSignalObserver:Z
    :try_end_66
    .catchall {:try_start_a .. :try_end_66} :catchall_6c

    .line 1089
    .end local v1    # "myLooper":Landroid/os/Looper;
    if-eqz v0, :cond_6b

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 1090
    .end local v0    # "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_6b
    return-void

    .line 1048
    .restart local v0    # "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_6c
    move-exception v1

    if-eqz v0, :cond_77

    :try_start_6f
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_72
    .catchall {:try_start_6f .. :try_end_72} :catchall_73

    goto :goto_77

    :catchall_73
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_77
    :goto_77
    throw v1
.end method

.method private blacklist assertOnThread()V
    .registers 3

    .line 1097
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->ENABLE_ASSERTS:Z

    if-eqz v0, :cond_13

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->onThread()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_13

    .line 1098
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Must be called on NetworkChangeNotifierAutoDetect thread."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1101
    :cond_13
    :goto_13
    return-void
.end method

.method private blacklist connectionTypeChanged()V
    .registers 4

    .line 1408
    nop

    .line 1409
    const-string v0, "NetworkChangeNotifierAutoDetect.connectionTypeChanged"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 1411
    .local v0, "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mWifiManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    .line 1412
    invoke-virtual {v1, v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getNetworkState(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;)Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    move-result-object v1

    .line 1411
    invoke-direct {p0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->connectionTypeChangedTo(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;)V
    :try_end_12
    .catchall {:try_start_7 .. :try_end_12} :catchall_18

    .line 1413
    if-eqz v0, :cond_17

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 1414
    .end local v0    # "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_17
    return-void

    .line 1408
    .restart local v0    # "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_18
    move-exception v1

    if-eqz v0, :cond_23

    :try_start_1b
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_1f

    goto :goto_23

    :catchall_1f
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_23
    :goto_23
    throw v1
.end method

.method private blacklist connectionTypeChangedTo(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;)V
    .registers 4
    .param p1, "networkState"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    .line 1417
    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result v1

    if-ne v0, v1, :cond_38

    .line 1418
    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getNetworkIdentifier()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getNetworkIdentifier()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 1419
    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->isPrivateDnsActive()Z

    move-result v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->isPrivateDnsActive()Z

    move-result v1

    if-ne v0, v1, :cond_38

    .line 1421
    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getPrivateDnsServerName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    .line 1422
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getPrivateDnsServerName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    .line 1423
    :cond_38
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mObserver:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;

    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;->onConnectionTypeChanged(I)V

    .line 1425
    :cond_41
    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result v1

    if-ne v0, v1, :cond_59

    .line 1426
    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionSubtype()I

    move-result v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionSubtype()I

    move-result v1

    if-eq v0, v1, :cond_62

    .line 1427
    :cond_59
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mObserver:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;

    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionSubtype()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;->onConnectionSubtypeChanged(I)V

    .line 1429
    :cond_62
    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionCost()I

    move-result v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionCost()I

    move-result v1

    if-eq v0, v1, :cond_77

    .line 1430
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mObserver:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;

    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionCost()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;->onConnectionCostChanged(I)V

    .line 1432
    :cond_77
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    .line 1433
    return-void
.end method

.method private static blacklist convertToConnectionType(II)I
    .registers 4
    .param p0, "type"    # I
    .param p1, "subtype"    # I

    .line 1349
    const/4 v0, 0x5

    const/4 v1, 0x0

    packed-switch p0, :pswitch_data_1a

    .line 1387
    :pswitch_5
    return v1

    .line 1351
    :pswitch_6
    const/4 v0, 0x1

    return v0

    .line 1357
    :pswitch_8
    const/4 v0, 0x7

    return v0

    .line 1355
    :pswitch_a
    return v0

    .line 1353
    :pswitch_b
    const/4 v0, 0x2

    return v0

    .line 1362
    :pswitch_d
    packed-switch p1, :pswitch_data_32

    .line 1384
    :pswitch_10
    return v1

    .line 1382
    :pswitch_11
    const/16 v0, 0x8

    return v0

    .line 1380
    :pswitch_14
    return v0

    .line 1378
    :pswitch_15
    const/4 v0, 0x4

    return v0

    .line 1368
    :pswitch_17
    const/4 v0, 0x3

    return v0

    nop

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_d
        :pswitch_b
        :pswitch_5
        :pswitch_5
        :pswitch_d
        :pswitch_d
        :pswitch_a
        :pswitch_8
        :pswitch_5
        :pswitch_6
    .end packed-switch

    :pswitch_data_32
    .packed-switch 0x1
        :pswitch_17
        :pswitch_17
        :pswitch_15
        :pswitch_17
        :pswitch_15
        :pswitch_15
        :pswitch_17
        :pswitch_15
        :pswitch_15
        :pswitch_15
        :pswitch_17
        :pswitch_15
        :pswitch_14
        :pswitch_15
        :pswitch_15
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_11
    .end packed-switch
.end method

.method private static blacklist getAllNetworksFiltered(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;Landroid/net/Network;)[Landroid/net/Network;
    .registers 10
    .param p0, "connectivityManagerDelegate"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;
    .param p1, "ignoreNetwork"    # Landroid/net/Network;

    .line 1265
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getAllNetworksUnfiltered()[Landroid/net/Network;

    move-result-object v0

    .line 1267
    .local v0, "networks":[Landroid/net/Network;
    const/4 v1, 0x0

    .line 1268
    .local v1, "filteredIndex":I
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_8
    if-ge v4, v2, :cond_3e

    aget-object v5, v0, v4

    .line 1269
    .local v5, "network":Landroid/net/Network;
    invoke-virtual {v5, p1}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_13

    .line 1270
    goto :goto_3b

    .line 1272
    :cond_13
    nop

    .line 1273
    invoke-virtual {p0, v5}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;

    move-result-object v6

    .line 1274
    .local v6, "capabilities":Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;
    if-eqz v6, :cond_3b

    const/16 v7, 0xc

    invoke-virtual {v6, v7}, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->hasCapability(I)Z

    move-result v7

    if-nez v7, :cond_23

    .line 1275
    goto :goto_3b

    .line 1277
    :cond_23
    const/4 v7, 0x4

    invoke-virtual {v6, v7}, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->hasTransport(I)Z

    move-result v7

    if-eqz v7, :cond_36

    .line 1279
    invoke-virtual {p0, v5}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->vpnAccessible(Landroid/net/Network;)Z

    move-result v7

    if-eqz v7, :cond_3b

    .line 1281
    const/4 v2, 0x1

    new-array v2, v2, [Landroid/net/Network;

    aput-object v5, v2, v3

    return-object v2

    .line 1287
    :cond_36
    add-int/lit8 v7, v1, 0x1

    .end local v1    # "filteredIndex":I
    .local v7, "filteredIndex":I
    aput-object v5, v0, v1

    move v1, v7

    .line 1268
    .end local v5    # "network":Landroid/net/Network;
    .end local v6    # "capabilities":Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;
    .end local v7    # "filteredIndex":I
    .restart local v1    # "filteredIndex":I
    :cond_3b
    :goto_3b
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 1289
    :cond_3e
    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/net/Network;

    return-object v2
.end method

.method private synthetic blacklist lambda$runOnThread$0(Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "r"    # Ljava/lang/Runnable;

    .line 1111
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistered:Z

    if-eqz v0, :cond_7

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1112
    :cond_7
    return-void
.end method

.method private synthetic blacklist lambda$setConnectivityManagerDelegateForTests$1(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;)V
    .registers 2
    .param p1, "oldValue"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    .line 1120
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    return-void
.end method

.method private synthetic blacklist lambda$setWifiManagerDelegateForTests$2(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;)V
    .registers 2
    .param p1, "oldValue"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    .line 1127
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mWifiManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    return-void
.end method

.method public static blacklist networkToNetId(Landroid/net/Network;)J
    .registers 3
    .param p0, "network"    # Landroid/net/Network;

    .line 1447
    nop

    .line 1448
    invoke-virtual {p0}, Landroid/net/Network;->getNetworkHandle()J

    move-result-wide v0

    return-wide v0
.end method

.method private blacklist onThread()Z
    .registers 3

    .line 1093
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mLooper:Landroid/os/Looper;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private blacklist runOnThread(Ljava/lang/Runnable;)V
    .registers 4
    .param p1, "r"    # Ljava/lang/Runnable;

    .line 1104
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->onThread()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1105
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_14

    .line 1109
    :cond_a
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$$ExternalSyntheticLambda1;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1114
    :goto_14
    return-void
.end method


# virtual methods
.method public blacklist destroy()V
    .registers 2

    .line 1141
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->assertOnThread()V

    .line 1142
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistrationPolicy:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;->destroy()V

    .line 1143
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->unregister()V

    .line 1144
    return-void
.end method

.method public blacklist getCurrentNetworkState()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;
    .registers 4

    .line 1251
    nop

    .line 1252
    const-string v0, "NetworkChangeNotifierAutoDetect.getCurrentNetworkState"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 1254
    .local v0, "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;
    :try_end_9
    .catchall {:try_start_7 .. :try_end_9} :catchall_f

    .line 1255
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 1254
    :cond_e
    return-object v1

    .line 1251
    :catchall_f
    move-exception v1

    if-eqz v0, :cond_1a

    :try_start_12
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_16

    goto :goto_1a

    :catchall_16
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1a
    :goto_1a
    throw v1
.end method

.method public blacklist getDefaultNetId()J
    .registers 4

    .line 1334
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->getDefaultNetwork()Landroid/net/Network;

    move-result-object v0

    .line 1335
    .local v0, "network":Landroid/net/Network;
    if-nez v0, :cond_9

    const-wide/16 v1, -0x1

    goto :goto_d

    :cond_9
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->networkToNetId(Landroid/net/Network;)J

    move-result-wide v1

    :goto_d
    return-wide v1
.end method

.method public blacklist getDefaultNetwork()Landroid/net/Network;
    .registers 2

    .line 1325
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getDefaultNetwork()Landroid/net/Network;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getNetworksAndTypes()[J
    .registers 11

    .line 1306
    nop

    .line 1307
    const-string v0, "NetworkChangeNotifierAutoDetect.getNetworksAndTypes"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 1308
    .local v0, "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->getAllNetworksFiltered(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;Landroid/net/Network;)[Landroid/net/Network;

    move-result-object v1

    .line 1309
    .local v1, "networks":[Landroid/net/Network;
    array-length v2, v1

    mul-int/lit8 v2, v2, 0x2

    new-array v2, v2, [J

    .line 1310
    .local v2, "networksAndTypes":[J
    const/4 v3, 0x0

    .line 1311
    .local v3, "index":I
    array-length v4, v1

    const/4 v5, 0x0

    :goto_16
    if-ge v5, v4, :cond_30

    aget-object v6, v1, v5

    .line 1312
    .local v6, "network":Landroid/net/Network;
    add-int/lit8 v7, v3, 0x1

    .end local v3    # "index":I
    .local v7, "index":I
    invoke-static {v6}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->networkToNetId(Landroid/net/Network;)J

    move-result-wide v8

    aput-wide v8, v2, v3

    .line 1313
    add-int/lit8 v3, v7, 0x1

    .end local v7    # "index":I
    .restart local v3    # "index":I
    iget-object v8, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    invoke-virtual {v8, v6}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getConnectionType(Landroid/net/Network;)I

    move-result v8

    int-to-long v8, v8

    aput-wide v8, v2, v7
    :try_end_2d
    .catchall {:try_start_7 .. :try_end_2d} :catchall_37

    .line 1311
    .end local v6    # "network":Landroid/net/Network;
    add-int/lit8 v5, v5, 0x1

    goto :goto_16

    .line 1315
    :cond_30
    nop

    .line 1316
    if-eqz v0, :cond_36

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 1315
    :cond_36
    return-object v2

    .line 1306
    .end local v1    # "networks":[Landroid/net/Network;
    .end local v2    # "networksAndTypes":[J
    .end local v3    # "index":I
    :catchall_37
    move-exception v1

    if-eqz v0, :cond_42

    :try_start_3a
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_3e

    goto :goto_42

    :catchall_3e
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_42
    :goto_42
    throw v1
.end method

.method public blacklist getNetworksForTesting()[Landroid/net/Network;
    .registers 3

    .line 1294
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->getAllNetworksFiltered(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;Landroid/net/Network;)[Landroid/net/Network;

    move-result-object v0

    return-object v0
.end method

.method blacklist getRegistrationPolicy()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;
    .registers 2

    .line 1132
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistrationPolicy:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;

    return-object v0
.end method

.method blacklist isReceiverRegisteredForTesting()Z
    .registers 2

    .line 1137
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistered:Z

    return v0
.end method

.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 1394
    new-instance v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$1;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$1;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)V

    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->runOnThread(Ljava/lang/Runnable;)V

    .line 1405
    return-void
.end method

.method public blacklist register()V
    .registers 8

    .line 1148
    nop

    .line 1149
    const-string v0, "NetworkChangeNotifierAutoDetect.register"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 1150
    .local v0, "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->assertOnThread()V

    .line 1151
    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistered:Z

    if-eqz v1, :cond_17

    .line 1156
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->connectionTypeChanged()V
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_8e

    .line 1218
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 1157
    :cond_16
    return-void

    .line 1160
    :cond_17
    :try_start_17
    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mShouldSignalObserver:Z

    if-eqz v1, :cond_1e

    .line 1161
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->connectionTypeChanged()V

    .line 1163
    :cond_1e
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mDefaultNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;
    :try_end_20
    .catchall {:try_start_17 .. :try_end_20} :catchall_8e

    const/4 v2, 0x0

    if-eqz v1, :cond_30

    .line 1165
    :try_start_23
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mDefaultNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v3, v4}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    :try_end_2c
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_2c} :catch_2d
    .catchall {:try_start_23 .. :try_end_2c} :catchall_8e

    .line 1171
    goto :goto_30

    .line 1167
    :catch_2d
    move-exception v1

    .line 1170
    .local v1, "e":Ljava/lang/RuntimeException;
    :try_start_2e
    iput-object v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mDefaultNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 1173
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :cond_30
    :goto_30
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mDefaultNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    const/4 v3, 0x1

    if-nez v1, :cond_47

    .line 1181
    nop

    .line 1183
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mIntentFilter:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkConnectivityIntentFilter;

    .line 1182
    invoke-static {v1, p0, v4}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->registerProtectedBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_44

    move v1, v3

    goto :goto_45

    :cond_44
    const/4 v1, 0x0

    :goto_45
    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mIgnoreNextBroadcast:Z

    .line 1186
    :cond_47
    iput-boolean v3, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistered:Z

    .line 1188
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkCallback:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    if-eqz v1, :cond_88

    .line 1189
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkCallback:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->initializeVpnInPlace()V
    :try_end_52
    .catchall {:try_start_2e .. :try_end_52} :catchall_8e

    .line 1191
    :try_start_52
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkRequest:Landroid/net/NetworkRequest;

    iget-object v5, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkCallback:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    iget-object v6, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v4, v5, v6}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    :try_end_5d
    .catch Ljava/lang/RuntimeException; {:try_start_52 .. :try_end_5d} :catch_5e
    .catchall {:try_start_52 .. :try_end_5d} :catchall_8e

    .line 1201
    goto :goto_63

    .line 1193
    :catch_5e
    move-exception v1

    .line 1194
    .restart local v1    # "e":Ljava/lang/RuntimeException;
    :try_start_5f
    iput-boolean v3, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegisterNetworkCallbackFailed:Z

    .line 1200
    iput-object v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkCallback:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    .line 1202
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :goto_63
    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegisterNetworkCallbackFailed:Z

    if-nez v1, :cond_88

    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mShouldSignalObserver:Z

    if-eqz v1, :cond_88

    .line 1208
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    .line 1209
    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->getAllNetworksFiltered(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;Landroid/net/Network;)[Landroid/net/Network;

    move-result-object v1

    .line 1211
    .local v1, "networks":[Landroid/net/Network;
    array-length v2, v1

    new-array v2, v2, [J

    .line 1212
    .local v2, "netIds":[J
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_75
    array-length v4, v1

    if-ge v3, v4, :cond_83

    .line 1213
    aget-object v4, v1, v3

    invoke-static {v4}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->networkToNetId(Landroid/net/Network;)J

    move-result-wide v4

    aput-wide v4, v2, v3

    .line 1212
    add-int/lit8 v3, v3, 0x1

    goto :goto_75

    .line 1215
    .end local v3    # "i":I
    :cond_83
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mObserver:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;

    invoke-interface {v3, v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;->purgeActiveNetworkList([J)V
    :try_end_88
    .catchall {:try_start_5f .. :try_end_88} :catchall_8e

    .line 1218
    .end local v1    # "networks":[Landroid/net/Network;
    .end local v2    # "netIds":[J
    :cond_88
    if-eqz v0, :cond_8d

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 1219
    .end local v0    # "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_8d
    return-void

    .line 1148
    .restart local v0    # "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_8e
    move-exception v1

    if-eqz v0, :cond_99

    :try_start_91
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_94
    .catchall {:try_start_91 .. :try_end_94} :catchall_95

    goto :goto_99

    :catchall_95
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_99
    :goto_99
    throw v1
.end method

.method public blacklist registerNetworkCallbackFailed()Z
    .registers 2

    .line 1343
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegisterNetworkCallbackFailed:Z

    return v0
.end method

.method blacklist setConnectivityManagerDelegateForTests(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;)V
    .registers 4
    .param p1, "delegate"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    .line 1118
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    .line 1119
    .local v0, "oldValue":Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    .line 1120
    new-instance v1, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$$ExternalSyntheticLambda2;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;)V

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 1121
    return-void
.end method

.method blacklist setWifiManagerDelegateForTests(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;)V
    .registers 4
    .param p1, "delegate"    # Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    .line 1125
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mWifiManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    .line 1126
    .local v0, "oldValue":Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mWifiManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    .line 1127
    new-instance v1, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;)V

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 1128
    return-void
.end method

.method public blacklist unregister()V
    .registers 3

    .line 1223
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->assertOnThread()V

    .line 1224
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistered:Z

    if-nez v0, :cond_8

    return-void

    .line 1225
    :cond_8
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistered:Z

    .line 1226
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkCallback:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    if-eqz v0, :cond_16

    .line 1227
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkCallback:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    invoke-virtual {v0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 1229
    :cond_16
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mDefaultNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    if-eqz v0, :cond_22

    .line 1230
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mDefaultNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    goto :goto_29

    .line 1232
    :cond_22
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1234
    :goto_29
    return-void
.end method

.method public blacklist updateCurrentNetworkState()V
    .registers 4

    .line 1243
    nop

    .line 1244
    const-string v0, "NetworkChangeNotifierAutoDetect.updateCurrentNetworkState"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 1246
    .local v0, "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mWifiManagerDelegate:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    invoke-virtual {v1, v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getNetworkState(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;)Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    move-result-object v1

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_17

    .line 1247
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 1248
    .end local v0    # "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_16
    return-void

    .line 1243
    .restart local v0    # "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_17
    move-exception v1

    if-eqz v0, :cond_22

    :try_start_1a
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1e

    goto :goto_22

    :catchall_1e
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_22
    :goto_22
    throw v1
.end method
