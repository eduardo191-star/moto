.class public interface abstract Lcom/android/wifi/x/android/net/ip/IIpClient;
.super Ljava/lang/Object;
.source "IIpClient.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 563
    const-string v2, "android$net$ip$IIpClient"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/net/ip/IIpClient;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract addKeepalivePacketFilter(ILcom/android/wifi/x/android/net/TcpKeepalivePacketDataParcelable;)V
.end method

.method public abstract addNattKeepalivePacketFilter(ILcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;)V
.end method

.method public abstract completedPreDhcpAction()V
.end method

.method public abstract confirmConfiguration()V
.end method

.method public abstract notifyPreconnectionComplete(Z)V
.end method

.method public abstract readPacketFilterComplete([B)V
.end method

.method public abstract removeKeepalivePacketFilter(I)V
.end method

.method public abstract setHttpProxy(Landroid/net/ProxyInfo;)V
.end method

.method public abstract setMulticastFilter(Z)V
.end method

.method public abstract setTcpBufferSizes(Ljava/lang/String;)V
.end method

.method public abstract shutdown()V
.end method

.method public abstract startProvisioning(Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;)V
.end method

.method public abstract stop()V
.end method

.method public abstract updateApfCapabilities(Landroid/net/apf/ApfCapabilities;)V
.end method

.method public abstract updateLayer2Information(Lcom/android/wifi/x/android/net/Layer2InformationParcelable;)V
.end method
