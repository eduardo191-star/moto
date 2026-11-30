.class public Lcom/android/server/wifi/aware/Capabilities;
.super Ljava/lang/Object;
.source "Capabilities.java"


# instance fields
.field public is6gSupported:Z

.field public isHeSupported:Z

.field public isInstantCommunicationModeSupported:Z

.field public isNanPairingSupported:Z

.field public isPeriodicRangingSupported:Z

.field public isSetClusterIdSupported:Z

.field public isSuspensionSupported:Z

.field public maxAppInfoLen:I

.field public maxConcurrentAwareClusters:I

.field public maxExtendedServiceSpecificInfoLen:I

.field public maxMatchFilterLen:I

.field public maxNdiInterfaces:I

.field public maxNdpSessions:I

.field public maxPublishes:I

.field public maxQueuedTransmitMessages:I

.field public maxServiceNameLen:I

.field public maxServiceSpecificInfoLen:I

.field public maxSubscribeInterfaceAddresses:I

.field public maxSubscribes:I

.field public maxSupportedRangingPktBandWidth:I

.field public maxSupportedRxChains:I

.field public maxTotalMatchFilterLen:I

.field public ndpSessionLimit:I

.field public supportedDataPathCipherSuites:I

.field public supportedPairingCipherSuites:I

.field public supportedPeriodicRangingIntervals:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput v0, p0, Lcom/android/server/wifi/aware/Capabilities;->supportedPeriodicRangingIntervals:I

    return-void
.end method


# virtual methods
.method public getMaxNdpSessions()I
    .registers 2

    .line 94
    iget v0, p0, Lcom/android/server/wifi/aware/Capabilities;->ndpSessionLimit:I

    .line 97
    iget p0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxNdpSessions:I

    if-lez v0, :cond_a

    .line 95
    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    :cond_a
    return p0
.end method

.method toJSON()Lorg/json/JSONObject;
    .registers 4

    .line 101
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 102
    const-string v1, "maxConcurrentAwareClusters"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxConcurrentAwareClusters:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 103
    const-string v1, "maxPublishes"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxPublishes:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 104
    const-string v1, "maxSubscribes"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSubscribes:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 105
    const-string v1, "maxServiceNameLen"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxServiceNameLen:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 106
    const-string v1, "maxMatchFilterLen"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxMatchFilterLen:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 107
    const-string v1, "maxServiceSpecificInfoLen"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxServiceSpecificInfoLen:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 108
    const-string v1, "maxExtendedServiceSpecificInfoLen"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxExtendedServiceSpecificInfoLen:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 109
    const-string v1, "maxNdiInterfaces"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxNdiInterfaces:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 110
    const-string v1, "maxNdpSessions"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxNdpSessions:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 111
    const-string v1, "maxAppInfoLen"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxAppInfoLen:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 112
    const-string v1, "maxQueuedTransmitMessages"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxQueuedTransmitMessages:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 113
    const-string v1, "maxSubscribeInterfaceAddresses"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSubscribeInterfaceAddresses:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 114
    const-string v1, "supportedCipherSuites"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->supportedDataPathCipherSuites:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 115
    const-string v1, "isInstantCommunicationModeSupported"

    iget-boolean v2, p0, Lcom/android/server/wifi/aware/Capabilities;->isInstantCommunicationModeSupported:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 116
    const-string v1, "isSetClusterIdSupported"

    iget-boolean v2, p0, Lcom/android/server/wifi/aware/Capabilities;->isSetClusterIdSupported:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 117
    const-string v1, "isNanPairingSupported"

    iget-boolean v2, p0, Lcom/android/server/wifi/aware/Capabilities;->isNanPairingSupported:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 118
    const-string v1, "isSuspensionSupported"

    iget-boolean v2, p0, Lcom/android/server/wifi/aware/Capabilities;->isSuspensionSupported:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 119
    const-string v1, "isPeriodicRangingSupported"

    iget-boolean v2, p0, Lcom/android/server/wifi/aware/Capabilities;->isPeriodicRangingSupported:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 120
    const-string v1, "maxSupportedRangingPktBandWidth"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSupportedRangingPktBandWidth:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 121
    const-string v1, "maxSupportedRxChains"

    iget p0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSupportedRxChains:I

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    return-object v0
.end method

.method public toPublicCharacteristics()Landroid/net/wifi/aware/Characteristics;
    .registers 4

    .line 63
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 64
    const-string v1, "key_max_service_name_length"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxServiceNameLen:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 65
    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxExtendedServiceSpecificInfoLen:I

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxServiceSpecificInfoLen:I

    .line 67
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 65
    const-string v2, "key_max_service_specific_info_length"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 68
    const-string v1, "key_max_match_filter_length"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxMatchFilterLen:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 69
    const-string v1, "key_supported_data_path_cipher_suites"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->supportedDataPathCipherSuites:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 71
    const-string v1, "key_supported_pairing_cipher_suites"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->supportedPairingCipherSuites:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 73
    const-string v1, "key_is_instant_communication_mode_supported"

    iget-boolean v2, p0, Lcom/android/server/wifi/aware/Capabilities;->isInstantCommunicationModeSupported:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 75
    const-string v1, "key_max_ndp_number"

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/Capabilities;->getMaxNdpSessions()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 76
    const-string v1, "key_max_ndi_number"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxNdiInterfaces:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 77
    const-string v1, "key_max_publish_number"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxPublishes:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 78
    const-string v1, "key_max_subscribe_number"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSubscribes:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 79
    const-string v1, "key_support_nan_pairing"

    iget-boolean v2, p0, Lcom/android/server/wifi/aware/Capabilities;->isNanPairingSupported:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 80
    const-string v1, "key_support_suspension"

    iget-boolean v2, p0, Lcom/android/server/wifi/aware/Capabilities;->isSuspensionSupported:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 81
    const-string v1, "key_support_periodic_ranging"

    iget-boolean v2, p0, Lcom/android/server/wifi/aware/Capabilities;->isPeriodicRangingSupported:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 82
    const-string v1, "key_max_supported_ranging_pkt_bandwidth"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSupportedRangingPktBandWidth:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 84
    const-string v1, "key_max_supported_rx_chains"

    iget v2, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSupportedRxChains:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 85
    const-string v1, "key_supported_periodic_ranging_intervals"

    iget p0, p0, Lcom/android/server/wifi/aware/Capabilities;->supportedPeriodicRangingIntervals:I

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 87
    new-instance p0, Landroid/net/wifi/aware/Characteristics;

    invoke-direct {p0, v0}, Landroid/net/wifi/aware/Characteristics;-><init>(Landroid/os/Bundle;)V

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Capabilities [maxConcurrentAwareClusters="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxConcurrentAwareClusters:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxPublishes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxPublishes:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxSubscribes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSubscribes:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxServiceNameLen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxServiceNameLen:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxMatchFilterLen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxMatchFilterLen:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxTotalMatchFilterLen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxTotalMatchFilterLen:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxServiceSpecificInfoLen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxServiceSpecificInfoLen:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxExtendedServiceSpecificInfoLen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxExtendedServiceSpecificInfoLen:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxNdiInterfaces="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxNdiInterfaces:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxNdpSessions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxNdpSessions:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxAppInfoLen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxAppInfoLen:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxQueuedTransmitMessages="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxQueuedTransmitMessages:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxSubscribeInterfaceAddresses="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSubscribeInterfaceAddresses:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", supportedCipherSuites="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->supportedDataPathCipherSuites:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isInstantCommunicationModeSupport="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/Capabilities;->isInstantCommunicationModeSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isNanPairingSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/Capabilities;->isNanPairingSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isSetClusterIdSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/Capabilities;->isSetClusterIdSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isSuspensionSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/Capabilities;->isSuspensionSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", is6gSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/Capabilities;->is6gSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isHeSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/Capabilities;->isHeSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isPeriodicRangingSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/Capabilities;->isPeriodicRangingSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", maxSupportedRangingPktBandWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSupportedRangingPktBandWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",maxSupportedRxChains="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/aware/Capabilities;->maxSupportedRxChains:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
