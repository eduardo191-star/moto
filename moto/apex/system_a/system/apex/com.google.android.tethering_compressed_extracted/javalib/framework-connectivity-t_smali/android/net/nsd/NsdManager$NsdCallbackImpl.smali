.class Landroid/net/nsd/NsdManager$NsdCallbackImpl;
.super Landroid/net/connectivity/android/net/nsd/INsdManagerCallback$Stub;
.source "NsdManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/nsd/NsdManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NsdCallbackImpl"
.end annotation


# instance fields
.field private final blacklist mServHandler:Landroid/os/Handler;


# direct methods
.method constructor blacklist <init>(Landroid/os/Handler;)V
    .registers 2
    .param p1, "serviceHandler"    # Landroid/os/Handler;

    .line 858
    invoke-direct {p0}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback$Stub;-><init>()V

    .line 859
    iput-object p1, p0, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->mServHandler:Landroid/os/Handler;

    .line 860
    return-void
.end method

.method private blacklist sendDiscoveryRequest(IILandroid/net/nsd/DiscoveryRequest;)V
    .registers 7
    .param p1, "message"    # I
    .param p2, "listenerKey"    # I
    .param p3, "discoveryRequest"    # Landroid/net/nsd/DiscoveryRequest;

    .line 868
    iget-object v0, p0, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->mServHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->mServHandler:Landroid/os/Handler;

    .line 869
    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2, p2, p3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 868
    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 870
    return-void
.end method

.method private blacklist sendError(III)V
    .registers 6
    .param p1, "message"    # I
    .param p2, "listenerKey"    # I
    .param p3, "error"    # I

    .line 873
    iget-object v0, p0, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->mServHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->mServHandler:Landroid/os/Handler;

    invoke-virtual {v1, p1, p3, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 874
    return-void
.end method

.method private blacklist sendInfo(IILandroid/net/nsd/NsdServiceInfo;)V
    .registers 7
    .param p1, "message"    # I
    .param p2, "listenerKey"    # I
    .param p3, "info"    # Landroid/net/nsd/NsdServiceInfo;

    .line 863
    iget-object v0, p0, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->mServHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->mServHandler:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2, p2, p3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 864
    return-void
.end method

.method private blacklist sendNoArg(II)V
    .registers 6
    .param p1, "message"    # I
    .param p2, "listenerKey"    # I

    .line 877
    iget-object v0, p0, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->mServHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->mServHandler:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 878
    return-void
.end method


# virtual methods
.method public blacklist onDiscoverServicesFailed(II)V
    .registers 4
    .param p1, "listenerKey"    # I
    .param p2, "error"    # I

    .line 887
    const/4 v0, 0x3

    invoke-direct {p0, v0, p1, p2}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendError(III)V

    .line 888
    return-void
.end method

.method public blacklist onDiscoverServicesStarted(ILandroid/net/nsd/DiscoveryRequest;)V
    .registers 4
    .param p1, "listenerKey"    # I
    .param p2, "discoveryRequest"    # Landroid/net/nsd/DiscoveryRequest;

    .line 882
    const/4 v0, 0x2

    invoke-direct {p0, v0, p1, p2}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendDiscoveryRequest(IILandroid/net/nsd/DiscoveryRequest;)V

    .line 883
    return-void
.end method

.method public blacklist onRegisterServiceFailed(II)V
    .registers 4
    .param p1, "listenerKey"    # I
    .param p2, "error"    # I

    .line 912
    const/16 v0, 0xa

    invoke-direct {p0, v0, p1, p2}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendError(III)V

    .line 913
    return-void
.end method

.method public blacklist onRegisterServiceSucceeded(ILandroid/net/nsd/NsdServiceInfo;)V
    .registers 4
    .param p1, "listenerKey"    # I
    .param p2, "info"    # Landroid/net/nsd/NsdServiceInfo;

    .line 917
    const/16 v0, 0xb

    invoke-direct {p0, v0, p1, p2}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendInfo(IILandroid/net/nsd/NsdServiceInfo;)V

    .line 918
    return-void
.end method

.method public blacklist onResolveServiceFailed(II)V
    .registers 4
    .param p1, "listenerKey"    # I
    .param p2, "error"    # I

    .line 932
    const/16 v0, 0x10

    invoke-direct {p0, v0, p1, p2}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendError(III)V

    .line 933
    return-void
.end method

.method public blacklist onResolveServiceSucceeded(ILandroid/net/nsd/NsdServiceInfo;)V
    .registers 4
    .param p1, "listenerKey"    # I
    .param p2, "info"    # Landroid/net/nsd/NsdServiceInfo;

    .line 937
    const/16 v0, 0x11

    invoke-direct {p0, v0, p1, p2}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendInfo(IILandroid/net/nsd/NsdServiceInfo;)V

    .line 938
    return-void
.end method

.method public blacklist onServiceFound(ILandroid/net/nsd/NsdServiceInfo;)V
    .registers 4
    .param p1, "listenerKey"    # I
    .param p2, "info"    # Landroid/net/nsd/NsdServiceInfo;

    .line 892
    const/4 v0, 0x4

    invoke-direct {p0, v0, p1, p2}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendInfo(IILandroid/net/nsd/NsdServiceInfo;)V

    .line 893
    return-void
.end method

.method public blacklist onServiceInfoCallbackRegistrationFailed(II)V
    .registers 4
    .param p1, "listenerKey"    # I
    .param p2, "error"    # I

    .line 952
    const/16 v0, 0x1c

    invoke-direct {p0, v0, p1, p2}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendError(III)V

    .line 953
    return-void
.end method

.method public blacklist onServiceInfoCallbackUnregistered(I)V
    .registers 3
    .param p1, "listenerKey"    # I

    .line 967
    const/16 v0, 0x20

    invoke-direct {p0, v0, p1}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendNoArg(II)V

    .line 968
    return-void
.end method

.method public blacklist onServiceLost(ILandroid/net/nsd/NsdServiceInfo;)V
    .registers 4
    .param p1, "listenerKey"    # I
    .param p2, "info"    # Landroid/net/nsd/NsdServiceInfo;

    .line 897
    const/4 v0, 0x5

    invoke-direct {p0, v0, p1, p2}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendInfo(IILandroid/net/nsd/NsdServiceInfo;)V

    .line 898
    return-void
.end method

.method public blacklist onServiceUpdated(ILandroid/net/nsd/NsdServiceInfo;)V
    .registers 4
    .param p1, "listenerKey"    # I
    .param p2, "info"    # Landroid/net/nsd/NsdServiceInfo;

    .line 957
    const/16 v0, 0x1d

    invoke-direct {p0, v0, p1, p2}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendInfo(IILandroid/net/nsd/NsdServiceInfo;)V

    .line 958
    return-void
.end method

.method public blacklist onServiceUpdatedLost(I)V
    .registers 3
    .param p1, "listenerKey"    # I

    .line 962
    const/16 v0, 0x1e

    invoke-direct {p0, v0, p1}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendNoArg(II)V

    .line 963
    return-void
.end method

.method public blacklist onStopDiscoveryFailed(II)V
    .registers 4
    .param p1, "listenerKey"    # I
    .param p2, "error"    # I

    .line 902
    const/4 v0, 0x7

    invoke-direct {p0, v0, p1, p2}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendError(III)V

    .line 903
    return-void
.end method

.method public blacklist onStopDiscoverySucceeded(I)V
    .registers 3
    .param p1, "listenerKey"    # I

    .line 907
    const/16 v0, 0x8

    invoke-direct {p0, v0, p1}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendNoArg(II)V

    .line 908
    return-void
.end method

.method public blacklist onStopResolutionFailed(II)V
    .registers 4
    .param p1, "listenerKey"    # I
    .param p2, "error"    # I

    .line 942
    const/16 v0, 0x19

    invoke-direct {p0, v0, p1, p2}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendError(III)V

    .line 943
    return-void
.end method

.method public blacklist onStopResolutionSucceeded(I)V
    .registers 3
    .param p1, "listenerKey"    # I

    .line 947
    const/16 v0, 0x1a

    invoke-direct {p0, v0, p1}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendNoArg(II)V

    .line 948
    return-void
.end method

.method public blacklist onUnregisterServiceFailed(II)V
    .registers 4
    .param p1, "listenerKey"    # I
    .param p2, "error"    # I

    .line 922
    const/16 v0, 0xd

    invoke-direct {p0, v0, p1, p2}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendError(III)V

    .line 923
    return-void
.end method

.method public blacklist onUnregisterServiceSucceeded(I)V
    .registers 3
    .param p1, "listenerKey"    # I

    .line 927
    const/16 v0, 0xe

    invoke-direct {p0, v0, p1}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;->sendNoArg(II)V

    .line 928
    return-void
.end method
