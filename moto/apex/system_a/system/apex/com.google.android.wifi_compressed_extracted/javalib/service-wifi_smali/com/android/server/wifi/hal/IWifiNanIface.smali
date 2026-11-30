.class public interface abstract Lcom/android/server/wifi/hal/IWifiNanIface;
.super Ljava/lang/Object;
.source "IWifiNanIface.java"


# virtual methods
.method public abstract createAwareNetworkInterface(SLjava/lang/String;)Z
.end method

.method public abstract deleteAwareNetworkInterface(SLjava/lang/String;)Z
.end method

.method public abstract disable(S)Z
.end method

.method public abstract enableAndConfigure(SLandroid/net/wifi/aware/ConfigRequest;ZZZZIIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Z
.end method

.method public abstract enableVerboseLogging(Z)V
.end method

.method public abstract endDataPath(SI)Z
.end method

.method public abstract endPairing(SI)Z
.end method

.method public abstract getCapabilities(S)Z
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract initiateDataPath(SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z
.end method

.method public abstract initiateNanBootstrappingRequest(SILandroid/net/MacAddress;I[BBZ[B[B)Z
.end method

.method public abstract initiateNanPairingRequest(SILandroid/net/MacAddress;[BZI[BLjava/lang/String;II)Z
.end method

.method public abstract publish(SBLandroid/net/wifi/aware/PublishConfig;[B[B)Z
.end method

.method public abstract registerFrameworkCallback(Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Z
.end method

.method public abstract respondToDataPathRequest(SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z
.end method

.method public abstract respondToNanBootstrappingRequest(SIZBI)Z
.end method

.method public abstract respondToPairingRequest(SIZ[BZI[BLjava/lang/String;II)Z
.end method

.method public abstract resume(SB)Z
.end method

.method public abstract sendMessage(SBILandroid/net/MacAddress;[B[B)Z
.end method

.method public abstract stopPublish(SB)Z
.end method

.method public abstract stopSubscribe(SB)Z
.end method

.method public abstract subscribe(SBLandroid/net/wifi/aware/SubscribeConfig;[B[B)Z
.end method

.method public abstract suspend(SB)Z
.end method
