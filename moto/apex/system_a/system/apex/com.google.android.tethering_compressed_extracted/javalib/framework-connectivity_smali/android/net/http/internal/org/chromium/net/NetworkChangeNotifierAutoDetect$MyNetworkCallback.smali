.class Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "NetworkChangeNotifierAutoDetect.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyNetworkCallback"
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private blacklist mVpnInPlace:Landroid/net/Network;

.field final synthetic blacklist this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 742
    const-class v0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 742
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)V

    return-void
.end method

.method private blacklist ignoreConnectedInaccessibleVpn(Landroid/net/Network;Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;)Z
    .registers 4
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "capabilities"    # Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;

    .line 787
    if-eqz p2, :cond_18

    .line 788
    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$fgetmConnectivityManagerDelegate(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    move-result-object v0

    .line 789
    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->vpnAccessible(Landroid/net/Network;)Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_18

    :cond_16
    const/4 v0, 0x0

    goto :goto_19

    :cond_18
    :goto_18
    const/4 v0, 0x1

    .line 787
    :goto_19
    return v0
.end method

.method private blacklist ignoreConnectedNetwork(Landroid/net/Network;Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;)Z
    .registers 4
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "capabilities"    # Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;

    .line 801
    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->ignoreNetworkDueToVpn(Landroid/net/Network;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 802
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->ignoreConnectedInaccessibleVpn(Landroid/net/Network;Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    .line 801
    :goto_10
    return v0
.end method

.method private blacklist ignoreNetworkDueToVpn(Landroid/net/Network;)Z
    .registers 3
    .param p1, "network"    # Landroid/net/Network;

    .line 772
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->mVpnInPlace:Landroid/net/Network;

    if-eqz v0, :cond_e

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->mVpnInPlace:Landroid/net/Network;

    invoke-virtual {v0, p1}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method


# virtual methods
.method blacklist initializeVpnInPlace()V
    .registers 6

    .line 749
    nop

    .line 750
    const-string v0, "NetworkChangeNotifierAutoDetect.initializeVpnInPlace"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 752
    .local v0, "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$fgetmConnectivityManagerDelegate(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    move-result-object v1

    .line 753
    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$smgetAllNetworksFiltered(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;Landroid/net/Network;)[Landroid/net/Network;

    move-result-object v1

    .line 754
    .local v1, "networks":[Landroid/net/Network;
    iput-object v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->mVpnInPlace:Landroid/net/Network;

    .line 756
    array-length v2, v1

    const/4 v3, 0x1

    if-ne v2, v3, :cond_32

    .line 757
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$fgetmConnectivityManagerDelegate(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v4, v1, v3

    .line 758
    invoke-virtual {v2, v4}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;

    move-result-object v2

    .line 759
    .local v2, "capabilities":Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;
    if-eqz v2, :cond_32

    const/4 v4, 0x4

    invoke-virtual {v2, v4}, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->hasTransport(I)Z

    move-result v4

    if-eqz v4, :cond_32

    .line 760
    aget-object v3, v1, v3

    iput-object v3, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->mVpnInPlace:Landroid/net/Network;
    :try_end_32
    .catchall {:try_start_7 .. :try_end_32} :catchall_38

    .line 763
    .end local v1    # "networks":[Landroid/net/Network;
    .end local v2    # "capabilities":Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;
    :cond_32
    if-eqz v0, :cond_37

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 764
    .end local v0    # "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_37
    return-void

    .line 749
    .restart local v0    # "event":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_38
    move-exception v1

    if-eqz v0, :cond_43

    :try_start_3b
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_3f

    goto :goto_43

    :catchall_3f
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_43
    :goto_43
    throw v1
.end method

.method public whitelist onAvailable(Landroid/net/Network;)V
    .registers 11
    .param p1, "network"    # Landroid/net/Network;

    .line 807
    const-string v0, "NetworkChangeNotifierCallback::onAvailable"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v1

    .line 808
    .local v1, "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :try_start_6
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$fgetmConnectivityManagerDelegate(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    move-result-object v0

    .line 809
    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;

    move-result-object v0

    .line 810
    .local v0, "capabilities":Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;
    invoke-direct {p0, p1, v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->ignoreConnectedNetwork(Landroid/net/Network;Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;)Z

    move-result v2
    :try_end_14
    .catchall {:try_start_6 .. :try_end_14} :catchall_5d

    if-eqz v2, :cond_1c

    .line 839
    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 811
    :cond_1b
    return-void

    .line 813
    :cond_1c
    :try_start_1c
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;

    .line 814
    .end local v0    # "capabilities":Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;
    .local v2, "capabilities":Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;
    nop

    .line 815
    const/4 v0, 0x4

    invoke-virtual {v2, v0}, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->mVpnInPlace:Landroid/net/Network;

    if-eqz v0, :cond_36

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->mVpnInPlace:Landroid/net/Network;

    .line 818
    invoke-virtual {p1, v0}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_38

    :cond_36
    const/4 v0, 0x1

    goto :goto_39

    :cond_38
    const/4 v0, 0x0

    :goto_39
    move v8, v0

    .line 819
    .local v8, "makeVpnDefault":Z
    if-eqz v8, :cond_3e

    .line 820
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->mVpnInPlace:Landroid/net/Network;

    .line 822
    :cond_3e
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->networkToNetId(Landroid/net/Network;)J

    move-result-wide v5

    .line 824
    .local v5, "netId":J
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$fgetmConnectivityManagerDelegate(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getConnectionType(Landroid/net/Network;)I

    move-result v7

    .line 825
    .local v7, "connectionType":I
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    new-instance v3, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback$1;

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback$1;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;JIZ)V

    invoke-static {v0, v3}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$mrunOnThread(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Ljava/lang/Runnable;)V
    :try_end_57
    .catchall {:try_start_1c .. :try_end_57} :catchall_5d

    .line 839
    .end local v2    # "capabilities":Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;
    .end local v5    # "netId":J
    .end local v7    # "connectionType":I
    .end local v8    # "makeVpnDefault":Z
    if-eqz v1, :cond_5c

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 840
    .end local v1    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :cond_5c
    return-void

    .line 807
    .restart local v1    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :catchall_5d
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_69

    :try_start_61
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_65

    goto :goto_69

    :catchall_65
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_69
    :goto_69
    throw v2
.end method

.method public whitelist onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .registers 9
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "networkCapabilities"    # Landroid/net/NetworkCapabilities;

    .line 845
    nop

    .line 846
    const-string v0, "NetworkChangeNotifierCallback::onCapabilitiesChanged"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v0

    .line 847
    .local v0, "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :try_start_7
    new-instance v1, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;

    invoke-direct {v1, p2}, Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;-><init>(Landroid/net/NetworkCapabilities;)V

    invoke-direct {p0, p1, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->ignoreConnectedNetwork(Landroid/net/Network;Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;)Z

    move-result v1
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_36

    if-eqz v1, :cond_18

    .line 862
    if-eqz v0, :cond_17

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 849
    :cond_17
    return-void

    .line 853
    :cond_18
    :try_start_18
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->networkToNetId(Landroid/net/Network;)J

    move-result-wide v1

    .line 854
    .local v1, "netId":J
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-static {v3}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$fgetmConnectivityManagerDelegate(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getConnectionType(Landroid/net/Network;)I

    move-result v3

    .line 855
    .local v3, "connectionType":I
    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    new-instance v5, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback$2;

    invoke-direct {v5, p0, v1, v2, v3}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback$2;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;JI)V

    invoke-static {v4, v5}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$mrunOnThread(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Ljava/lang/Runnable;)V
    :try_end_30
    .catchall {:try_start_18 .. :try_end_30} :catchall_36

    .line 862
    .end local v1    # "netId":J
    .end local v3    # "connectionType":I
    if-eqz v0, :cond_35

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 863
    .end local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :cond_35
    return-void

    .line 845
    .restart local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :catchall_36
    move-exception v1

    if-eqz v0, :cond_41

    :try_start_39
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3d

    goto :goto_41

    :catchall_3d
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_41
    :goto_41
    throw v1
.end method

.method public whitelist onLosing(Landroid/net/Network;I)V
    .registers 9
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "maxMsToLive"    # I

    .line 867
    const-string v0, "NetworkChangeNotifierCallback::onLosing"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v0

    .line 868
    .local v0, "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$fgetmConnectivityManagerDelegate(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    move-result-object v1

    .line 869
    invoke-virtual {v1, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;

    move-result-object v1

    .line 870
    .local v1, "capabilities":Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;
    invoke-direct {p0, p1, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->ignoreConnectedNetwork(Landroid/net/Network;Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;)Z

    move-result v2
    :try_end_14
    .catchall {:try_start_6 .. :try_end_14} :catchall_30

    if-eqz v2, :cond_1c

    .line 881
    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 871
    :cond_1b
    return-void

    .line 873
    :cond_1c
    :try_start_1c
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->networkToNetId(Landroid/net/Network;)J

    move-result-wide v2

    .line 874
    .local v2, "netId":J
    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    new-instance v5, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback$3;

    invoke-direct {v5, p0, v2, v3}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback$3;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;J)V

    invoke-static {v4, v5}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$mrunOnThread(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Ljava/lang/Runnable;)V
    :try_end_2a
    .catchall {:try_start_1c .. :try_end_2a} :catchall_30

    .line 881
    .end local v1    # "capabilities":Landroid/net/http/internal/org/chromium/net/NetworkCapabilitiesWrapper;
    .end local v2    # "netId":J
    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 882
    .end local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :cond_2f
    return-void

    .line 867
    .restart local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :catchall_30
    move-exception v1

    if-eqz v0, :cond_3b

    :try_start_33
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_37

    goto :goto_3b

    :catchall_37
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3b
    :goto_3b
    throw v1
.end method

.method public whitelist onLost(Landroid/net/Network;)V
    .registers 7
    .param p1, "network"    # Landroid/net/Network;

    .line 886
    const-string v0, "NetworkChangeNotifierCallback::onLost"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v0

    .line 887
    .local v0, "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :try_start_6
    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->ignoreNetworkDueToVpn(Landroid/net/Network;)Z

    move-result v1
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_59

    if-eqz v1, :cond_12

    .line 918
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 888
    :cond_11
    return-void

    .line 890
    :cond_12
    :try_start_12
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    new-instance v2, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback$4;

    invoke-direct {v2, p0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback$4;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;Landroid/net/Network;)V

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$mrunOnThread(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Ljava/lang/Runnable;)V

    .line 900
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->mVpnInPlace:Landroid/net/Network;

    if-eqz v1, :cond_53

    .line 901
    nop

    .line 902
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->mVpnInPlace:Landroid/net/Network;

    .line 904
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$fgetmConnectivityManagerDelegate(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;)Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$smgetAllNetworksFiltered(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;Landroid/net/Network;)[Landroid/net/Network;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_30
    if-ge v3, v2, :cond_3a

    aget-object v4, v1, v3

    .line 905
    .local v4, "newNetwork":Landroid/net/Network;
    invoke-virtual {p0, v4}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->onAvailable(Landroid/net/Network;)V

    .line 904
    .end local v4    # "newNetwork":Landroid/net/Network;
    add-int/lit8 v3, v3, 0x1

    goto :goto_30

    .line 907
    :cond_3a
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->updateCurrentNetworkState()V

    .line 909
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->getCurrentNetworkState()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result v1

    .line 910
    .local v1, "newConnectionType":I
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->this$0:Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;

    new-instance v3, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback$5;

    invoke-direct {v3, p0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback$5;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;I)V

    invoke-static {v2, v3}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;->-$$Nest$mrunOnThread(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect;Ljava/lang/Runnable;)V
    :try_end_53
    .catchall {:try_start_12 .. :try_end_53} :catchall_59

    .line 918
    .end local v1    # "newConnectionType":I
    :cond_53
    if-eqz v0, :cond_58

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 919
    .end local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :cond_58
    return-void

    .line 886
    .restart local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :catchall_59
    move-exception v1

    if-eqz v0, :cond_64

    :try_start_5c
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_60

    goto :goto_64

    :catchall_60
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_64
    :goto_64
    throw v1
.end method
