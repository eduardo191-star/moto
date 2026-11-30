.class public Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;
.super Ljava/lang/Object;
.source "NanCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public instantCommunicationModeSupportFlag:Z

.field public maxAppInfoLen:I

.field public maxConcurrentClusters:I

.field public maxExtendedServiceSpecificInfoLen:I

.field public maxMatchFilterLen:I

.field public maxNdiInterfaces:I

.field public maxNdpSessions:I

.field public maxNumRxChainsSupported:I

.field public maxPublishes:I

.field public maxQueuedTransmitFollowupMsgs:I

.field public maxServiceNameLen:I

.field public maxServiceSpecificInfoLen:I

.field public maxSubscribeInterfaceAddresses:I

.field public maxSubscribes:I

.field public maxSupportedBandwidth:I

.field public maxTotalMatchFilterLen:I

.field public supportedCipherSuites:I

.field public supportedPeriodicRangingIntervals:I

.field public supports6g:Z

.field public supportsHe:Z

.field public supportsPairing:Z

.field public supportsPeriodicRanging:Z

.field public supportsSetClusterId:Z

.field public supportsSuspension:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 84
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxConcurrentClusters:I

    .line 16
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxPublishes:I

    .line 18
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxSubscribes:I

    .line 20
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxServiceNameLen:I

    .line 22
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxMatchFilterLen:I

    .line 24
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxTotalMatchFilterLen:I

    .line 26
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxServiceSpecificInfoLen:I

    .line 28
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxExtendedServiceSpecificInfoLen:I

    .line 30
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxNdiInterfaces:I

    .line 35
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxNdpSessions:I

    .line 37
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxAppInfoLen:I

    .line 39
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxQueuedTransmitFollowupMsgs:I

    .line 44
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxSubscribeInterfaceAddresses:I

    .line 46
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportedCipherSuites:I

    .line 48
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->instantCommunicationModeSupportFlag:Z

    .line 50
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supports6g:Z

    .line 52
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsHe:Z

    .line 66
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsPairing:Z

    .line 68
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsSetClusterId:Z

    .line 70
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsSuspension:Z

    .line 72
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsPeriodicRanging:Z

    .line 76
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxNumRxChainsSupported:I

    .line 81
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportedPeriodicRangingIntervals:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public final getStability()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
    .registers 6

    .line 133
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 134
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_221

    .line 137
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 191
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 189
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 138
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxConcurrentClusters:I

    .line 139
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 189
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 140
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxPublishes:I

    .line 141
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 189
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 142
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxSubscribes:I

    .line 143
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 189
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 144
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxServiceNameLen:I

    .line 145
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 189
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 146
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxMatchFilterLen:I

    .line 147
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 189
    :cond_86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 148
    :cond_8a
    :try_start_8a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxTotalMatchFilterLen:I

    .line 149
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_94
    .catchall {:try_start_8a .. :try_end_94} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a0

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9c

    goto/16 :goto_18

    .line 189
    :cond_9c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 150
    :cond_a0
    :try_start_a0
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxServiceSpecificInfoLen:I

    .line 151
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_aa
    .catchall {:try_start_a0 .. :try_end_aa} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b2

    goto/16 :goto_18

    .line 189
    :cond_b2
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 152
    :cond_b6
    :try_start_b6
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxExtendedServiceSpecificInfoLen:I

    .line 153
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c0
    .catchall {:try_start_b6 .. :try_end_c0} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_cc

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_c8

    goto/16 :goto_18

    .line 189
    :cond_c8
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 154
    :cond_cc
    :try_start_cc
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxNdiInterfaces:I

    .line 155
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d6
    .catchall {:try_start_cc .. :try_end_d6} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_e2

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_de

    goto/16 :goto_18

    .line 189
    :cond_de
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 156
    :cond_e2
    :try_start_e2
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxNdpSessions:I

    .line 157
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_ec
    .catchall {:try_start_e2 .. :try_end_ec} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_f8

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_f4

    goto/16 :goto_18

    .line 189
    :cond_f4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 158
    :cond_f8
    :try_start_f8
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxAppInfoLen:I

    .line 159
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_102
    .catchall {:try_start_f8 .. :try_end_102} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_10e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_10a

    goto/16 :goto_18

    .line 189
    :cond_10a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 160
    :cond_10e
    :try_start_10e
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxQueuedTransmitFollowupMsgs:I

    .line 161
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_118
    .catchall {:try_start_10e .. :try_end_118} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_124

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_120

    goto/16 :goto_18

    .line 189
    :cond_120
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 162
    :cond_124
    :try_start_124
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxSubscribeInterfaceAddresses:I

    .line 163
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12e
    .catchall {:try_start_124 .. :try_end_12e} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_13a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_136

    goto/16 :goto_18

    .line 189
    :cond_136
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 164
    :cond_13a
    :try_start_13a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportedCipherSuites:I

    .line 165
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_144
    .catchall {:try_start_13a .. :try_end_144} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_150

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_14c

    goto/16 :goto_18

    .line 189
    :cond_14c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 166
    :cond_150
    :try_start_150
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->instantCommunicationModeSupportFlag:Z

    .line 167
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_15a
    .catchall {:try_start_150 .. :try_end_15a} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_166

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_162

    goto/16 :goto_18

    .line 189
    :cond_162
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 168
    :cond_166
    :try_start_166
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supports6g:Z

    .line 169
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_170
    .catchall {:try_start_166 .. :try_end_170} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_17c

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_178

    goto/16 :goto_18

    .line 189
    :cond_178
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 170
    :cond_17c
    :try_start_17c
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsHe:Z

    .line 171
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_186
    .catchall {:try_start_17c .. :try_end_186} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_192

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_18e

    goto/16 :goto_18

    .line 189
    :cond_18e
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 172
    :cond_192
    :try_start_192
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsPairing:Z

    .line 173
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_19c
    .catchall {:try_start_192 .. :try_end_19c} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1a8

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1a4

    goto/16 :goto_18

    .line 189
    :cond_1a4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 174
    :cond_1a8
    :try_start_1a8
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsSetClusterId:Z

    .line 175
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1b2
    .catchall {:try_start_1a8 .. :try_end_1b2} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1be

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1ba

    goto/16 :goto_18

    .line 189
    :cond_1ba
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 176
    :cond_1be
    :try_start_1be
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsSuspension:Z

    .line 177
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1c8
    .catchall {:try_start_1be .. :try_end_1c8} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1d4

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d0

    goto/16 :goto_18

    .line 189
    :cond_1d0
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 178
    :cond_1d4
    :try_start_1d4
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsPeriodicRanging:Z

    .line 179
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1de
    .catchall {:try_start_1d4 .. :try_end_1de} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1ea

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1e6

    goto/16 :goto_18

    .line 189
    :cond_1e6
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 180
    :cond_1ea
    :try_start_1ea
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxSupportedBandwidth:I

    .line 181
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1f4
    .catchall {:try_start_1ea .. :try_end_1f4} :catchall_21f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_200

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1fc

    goto/16 :goto_18

    .line 189
    :cond_1fc
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 182
    :cond_200
    :try_start_200
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxNumRxChainsSupported:I

    .line 183
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0
    :try_end_20a
    .catchall {:try_start_200 .. :try_end_20a} :catchall_21f

    sub-int/2addr p0, v0

    if-lt p0, v1, :cond_216

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_212

    goto/16 :goto_18

    .line 189
    :cond_212
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_216
    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_21b

    goto/16 :goto_18

    :cond_21b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_21f
    move-exception p0

    goto :goto_229

    .line 136
    :cond_221
    :try_start_221
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_229
    .catchall {:try_start_221 .. :try_end_229} :catchall_21f

    :goto_229
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_230

    .line 189
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_230
    add-int/2addr v0, v1

    .line 191
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 192
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 98
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 99
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 100
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxConcurrentClusters:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 101
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxPublishes:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 102
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxSubscribes:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 103
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxServiceNameLen:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 104
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxMatchFilterLen:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 105
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxTotalMatchFilterLen:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 106
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxServiceSpecificInfoLen:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 107
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxExtendedServiceSpecificInfoLen:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 108
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxNdiInterfaces:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 109
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxNdpSessions:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 110
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxAppInfoLen:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 111
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxQueuedTransmitFollowupMsgs:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 112
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxSubscribeInterfaceAddresses:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 113
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportedCipherSuites:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 114
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->instantCommunicationModeSupportFlag:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 115
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supports6g:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 116
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsHe:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 117
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsPairing:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 118
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsSetClusterId:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 119
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsSuspension:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 120
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->supportsPeriodicRanging:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 121
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxSupportedBandwidth:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 122
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->maxNumRxChainsSupported:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 126
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 127
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 128
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 129
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
