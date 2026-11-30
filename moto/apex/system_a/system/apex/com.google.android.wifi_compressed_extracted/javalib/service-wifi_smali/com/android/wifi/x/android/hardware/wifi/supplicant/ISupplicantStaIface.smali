.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;
.super Ljava/lang/Object;
.source "ISupplicantStaIface.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 3964
    const-string v2, "android$hardware$wifi$supplicant$ISupplicantStaIface"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract addDppPeerUri(Ljava/lang/String;)I
.end method

.method public abstract addNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;
.end method

.method public abstract addQosPolicyRequestForScs([Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsRequestStatus;
.end method

.method public abstract addRxFilter(B)V
.end method

.method public abstract cancelUsdPublish(I)V
.end method

.method public abstract cancelUsdSubscribe(I)V
.end method

.method public abstract configureMscs(Lcom/android/wifi/x/android/hardware/wifi/supplicant/MscsParams;)V
.end method

.method public abstract disableMscs()V
.end method

.method public abstract disconnect()V
.end method

.method public abstract enableAutoReconnect(Z)V
.end method

.method public abstract filsHlpAddRequest([B[B)V
.end method

.method public abstract filsHlpFlushRequest()V
.end method

.method public abstract generateDppBootstrapInfoForResponder([BLjava/lang/String;I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppResponderBootstrapInfo;
.end method

.method public abstract generateSelfDppConfiguration(Ljava/lang/String;[B)V
.end method

.method public abstract getConnectionCapabilities()Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;
.end method

.method public abstract getConnectionMloLinksInfo()Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLinksInfo;
.end method

.method public abstract getKeyMgmtCapabilities()I
.end method

.method public abstract getMacAddress()[B
.end method

.method public abstract getSignalPollResults()[Lcom/android/wifi/x/android/hardware/wifi/supplicant/SignalPollResult;
.end method

.method public abstract getUsdCapabilities()Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;
.end method

.method public abstract getWpaDriverCapabilities()I
.end method

.method public abstract initiateAnqpQuery([B[I[I)V
.end method

.method public abstract initiateHs20IconQuery([BLjava/lang/String;)V
.end method

.method public abstract initiateTdlsDiscover([B)V
.end method

.method public abstract initiateTdlsSetup([B)V
.end method

.method public abstract initiateTdlsTeardown([B)V
.end method

.method public abstract initiateVenueUrlAnqpQuery([B)V
.end method

.method public abstract listNetworks()[I
.end method

.method public abstract reassociate()V
.end method

.method public abstract reconnect()V
.end method

.method public abstract registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;)V
.end method

.method public abstract removeAllQosPolicies()V
.end method

.method public abstract removeDppUri(I)V
.end method

.method public abstract removeNetwork(I)V
.end method

.method public abstract removeQosPolicyForScs([B)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsRequestStatus;
.end method

.method public abstract removeRxFilter(B)V
.end method

.method public abstract sendQosPolicyResponse(IZ[Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyStatus;)V
.end method

.method public abstract sendUsdMessage(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;)V
.end method

.method public abstract setBtCoexistenceMode(B)V
.end method

.method public abstract setBtCoexistenceScanModeEnabled(Z)V
.end method

.method public abstract setCountryCode([B)V
.end method

.method public abstract setExternalSim(Z)V
.end method

.method public abstract setMboCellularDataStatus(Z)V
.end method

.method public abstract setPowerSave(Z)V
.end method

.method public abstract setQosPolicyFeatureEnabled(Z)V
.end method

.method public abstract setSuspendModeEnabled(Z)V
.end method

.method public abstract startDppConfiguratorInitiator(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II[B)[B
.end method

.method public abstract startDppEnrolleeInitiator(II)V
.end method

.method public abstract startDppEnrolleeResponder(I)V
.end method

.method public abstract startRxFilter()V
.end method

.method public abstract startUsdPublish(ILcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;)V
.end method

.method public abstract startUsdSubscribe(ILcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;)V
.end method

.method public abstract stopDppInitiator()V
.end method

.method public abstract stopDppResponder(I)V
.end method

.method public abstract stopRxFilter()V
.end method

.method public abstract updateUsdPublish(I[B)V
.end method
