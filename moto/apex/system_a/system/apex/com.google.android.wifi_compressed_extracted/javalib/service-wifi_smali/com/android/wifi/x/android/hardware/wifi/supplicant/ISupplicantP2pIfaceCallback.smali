.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;
.super Ljava/lang/Object;
.source "ISupplicantP2pIfaceCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 1498
    const-string v2, "android$hardware$wifi$supplicant$ISupplicantP2pIfaceCallback"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getInterfaceHash()Ljava/lang/String;
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract onDeviceFound([B[B[BLjava/lang/String;IBI[B)V
.end method

.method public abstract onDeviceFoundWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;)V
.end method

.method public abstract onDeviceFoundWithVendorElements([B[B[BLjava/lang/String;IBI[B[B[B)V
.end method

.method public abstract onDeviceLost([B)V
.end method

.method public abstract onFindStopped()V
.end method

.method public abstract onGoNegotiationCompleted(I)V
.end method

.method public abstract onGoNegotiationRequest([BI)V
.end method

.method public abstract onGoNegotiationRequestWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGoNegotiationReqEventParams;)V
.end method

.method public abstract onGroupFormationFailure(Ljava/lang/String;)V
.end method

.method public abstract onGroupFormationSuccess()V
.end method

.method public abstract onGroupFrequencyChanged(Ljava/lang/String;I)V
.end method

.method public abstract onGroupRemoved(Ljava/lang/String;Z)V
.end method

.method public abstract onGroupStarted(Ljava/lang/String;Z[BI[BLjava/lang/String;[BZ)V
.end method

.method public abstract onGroupStartedWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;)V
.end method

.method public abstract onInvitationReceived([B[B[BII)V
.end method

.method public abstract onInvitationReceivedWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;)V
.end method

.method public abstract onInvitationResult([BI)V
.end method

.method public abstract onPeerClientDisconnected(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;)V
.end method

.method public abstract onPeerClientJoined(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;)V
.end method

.method public abstract onProvisionDiscoveryCompleted([BZBILjava/lang/String;)V
.end method

.method public abstract onProvisionDiscoveryCompletedEvent(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;)V
.end method

.method public abstract onR2DeviceFound([B[B[BLjava/lang/String;IBI[B[B)V
.end method

.method public abstract onServiceDiscoveryResponse([BC[B)V
.end method

.method public abstract onStaAuthorized([B[B)V
.end method

.method public abstract onStaDeauthorized([B[B)V
.end method

.method public abstract onUsdBasedServiceAdvertisementTerminated(II)V
.end method

.method public abstract onUsdBasedServiceDiscoveryResult(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;)V
.end method

.method public abstract onUsdBasedServiceDiscoveryTerminated(II)V
.end method
