.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;
.super Ljava/lang/Object;
.source "ISupplicantStaIfaceCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 2024
    const-string v2, "android$hardware$wifi$supplicant$ISupplicantStaIfaceCallback"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getInterfaceHash()Ljava/lang/String;
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/Hs20AnqpData;)V
.end method

.method public abstract onAssociationRejected(Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;)V
.end method

.method public abstract onAuthenticationTimeout([B)V
.end method

.method public abstract onAuxiliarySupplicantEvent(I[BLjava/lang/String;)V
.end method

.method public abstract onBssFrequencyChanged(I)V
.end method

.method public abstract onBssTmHandlingDone(Lcom/android/wifi/x/android/hardware/wifi/supplicant/BssTmData;)V
.end method

.method public abstract onBssidChanged(B[B)V
.end method

.method public abstract onDisconnected([BZI)V
.end method

.method public abstract onDppConfigReceived(Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConfigurationData;)V
.end method

.method public abstract onDppConnectionStatusResultSent(I)V
.end method

.method public abstract onDppFailure(ILjava/lang/String;Ljava/lang/String;[C)V
.end method

.method public abstract onDppProgress(I)V
.end method

.method public abstract onDppSuccess(I)V
.end method

.method public abstract onDppSuccessConfigReceived([BLjava/lang/String;[BILcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;)V
.end method

.method public abstract onDppSuccessConfigSent()V
.end method

.method public abstract onEapFailure([BI)V
.end method

.method public abstract onExtRadioWorkStart(I)V
.end method

.method public abstract onExtRadioWorkTimeout(I)V
.end method

.method public abstract onHs20DeauthImminentNotice([BIILjava/lang/String;)V
.end method

.method public abstract onHs20IconQueryDone([BLjava/lang/String;[B)V
.end method

.method public abstract onHs20SubscriptionRemediation([BBLjava/lang/String;)V
.end method

.method public abstract onHs20TermsAndConditionsAcceptanceRequestedNotification([BLjava/lang/String;)V
.end method

.method public abstract onMloLinksInfoChanged(I)V
.end method

.method public abstract onNetworkAdded(I)V
.end method

.method public abstract onNetworkNotFound([B)V
.end method

.method public abstract onNetworkRemoved(I)V
.end method

.method public abstract onPmkCacheAdded(J[B)V
.end method

.method public abstract onPmkSaCacheAdded(Lcom/android/wifi/x/android/hardware/wifi/supplicant/PmkSaCacheData;)V
.end method

.method public abstract onQosPolicyRequest(I[Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyData;)V
.end method

.method public abstract onQosPolicyReset()V
.end method

.method public abstract onQosPolicyResponseForScs([Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsResponseStatus;)V
.end method

.method public abstract onStateChanged(I[BI[BZ)V
.end method

.method public abstract onSupplicantStateChanged(Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;)V
.end method

.method public abstract onUsdMessageReceived(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;)V
.end method

.method public abstract onUsdPublishConfigFailed(II)V
.end method

.method public abstract onUsdPublishReplied(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)V
.end method

.method public abstract onUsdPublishStarted(II)V
.end method

.method public abstract onUsdPublishTerminated(II)V
.end method

.method public abstract onUsdServiceDiscovered(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)V
.end method

.method public abstract onUsdSubscribeConfigFailed(II)V
.end method

.method public abstract onUsdSubscribeStarted(II)V
.end method

.method public abstract onUsdSubscribeTerminated(II)V
.end method

.method public abstract onWpsEventFail([BII)V
.end method

.method public abstract onWpsEventPbcOverlap()V
.end method

.method public abstract onWpsEventSuccess()V
.end method
