.class public interface abstract Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;
.super Ljava/lang/Object;
.source "IIpClientCallbacks.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/ip/IIpClientCallbacks$Stub;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 554
    const-string v2, "android$net$ip$IIpClientCallbacks"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getInterfaceHash()Ljava/lang/String;
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract installPacketFilter([B)V
.end method

.method public abstract onIpClientCreated(Landroid/net/connectivity/android/net/ip/IIpClient;)V
.end method

.method public abstract onLinkPropertiesChange(Landroid/net/LinkProperties;)V
.end method

.method public abstract onNewDhcpResults(Landroid/net/connectivity/android/net/DhcpResultsParcelable;)V
.end method

.method public abstract onPostDhcpAction()V
.end method

.method public abstract onPreDhcpAction()V
.end method

.method public abstract onPreconnectionStart(Ljava/util/List;)V
.end method

.method public abstract onProvisioningFailure(Landroid/net/LinkProperties;)V
.end method

.method public abstract onProvisioningSuccess(Landroid/net/LinkProperties;)V
.end method

.method public abstract onQuit()V
.end method

.method public abstract onReachabilityFailure(Landroid/net/connectivity/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;)V
.end method

.method public abstract onReachabilityLost(Ljava/lang/String;)V
.end method

.method public abstract setFallbackMulticastFilter(Z)V
.end method

.method public abstract setMaxDtimMultiplier(I)V
.end method

.method public abstract setNeighborDiscoveryOffload(Z)V
.end method

.method public abstract startReadPacketFilter()V
.end method
