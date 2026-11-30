.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;
.super Ljava/lang/Object;
.source "IWifiNanIface.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 1432
    const-string v2, "android$hardware$wifi$IWifiNanIface"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract configRequest(CLcom/android/wifi/x/android/hardware/wifi/NanConfigRequest;Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;)V
.end method

.method public abstract createDataInterfaceRequest(CLjava/lang/String;)V
.end method

.method public abstract deleteDataInterfaceRequest(CLjava/lang/String;)V
.end method

.method public abstract disableRequest(C)V
.end method

.method public abstract enableRequest(CLcom/android/wifi/x/android/hardware/wifi/NanEnableRequest;Lcom/android/wifi/x/android/hardware/wifi/NanConfigRequestSupplemental;)V
.end method

.method public abstract getCapabilitiesRequest(C)V
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract initiateBootstrappingRequest(CLcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequest;)V
.end method

.method public abstract initiateDataPathRequest(CLcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;)V
.end method

.method public abstract initiatePairingRequest(CLcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;)V
.end method

.method public abstract registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;)V
.end method

.method public abstract respondToBootstrappingIndicationRequest(CLcom/android/wifi/x/android/hardware/wifi/NanBootstrappingResponse;)V
.end method

.method public abstract respondToDataPathIndicationRequest(CLcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;)V
.end method

.method public abstract respondToPairingIndicationRequest(CLcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;)V
.end method

.method public abstract resumeRequest(CB)V
.end method

.method public abstract startPublishRequest(CLcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;)V
.end method

.method public abstract startSubscribeRequest(CLcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;)V
.end method

.method public abstract stopPublishRequest(CB)V
.end method

.method public abstract stopSubscribeRequest(CB)V
.end method

.method public abstract suspendRequest(CB)V
.end method

.method public abstract terminateDataPathRequest(CI)V
.end method

.method public abstract terminatePairingRequest(CI)V
.end method

.method public abstract transmitFollowupRequest(CLcom/android/wifi/x/android/hardware/wifi/NanTransmitFollowupRequest;)V
.end method
