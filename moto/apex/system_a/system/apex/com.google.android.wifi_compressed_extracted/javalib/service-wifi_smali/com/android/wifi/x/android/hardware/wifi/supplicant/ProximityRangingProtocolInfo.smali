.class public Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;
.super Ljava/lang/Object;
.source "ProximityRangingProtocolInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public deviceName:Ljava/lang/String;

.field public is6GHzSupported:Z

.field public isAuthenticatedPasnModeSupported:Z

.field public isEdcaBasedIstaRoleSupported:Z

.field public isEdcaBasedRangingSupported:Z

.field public isEdcaBasedRstaRoleSupported:Z

.field public isNtbIstaRoleSupported:Z

.field public isNtbNonSecureLtfRangingSupported:Z

.field public isNtbRstaRoleSupported:Z

.field public isNtbSecureLtfRangingSupported:Z

.field public isUnauthenticatedPasnModeSupported:Z

.field public maxNumRxAntennas:I

.field public maxNumTxAntennas:I

.field public maxSupportedPacketBandwidthEdcaBased:B

.field public maxSupportedPacketBandwidthNtb:B

.field public maxSupportedPreambleEdcaBased:B

.field public maxSupportedPreambleNtb:B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 91
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isEdcaBasedRangingSupported:Z

    .line 25
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isNtbNonSecureLtfRangingSupported:Z

    .line 30
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isNtbSecureLtfRangingSupported:Z

    .line 36
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isUnauthenticatedPasnModeSupported:Z

    .line 42
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isAuthenticatedPasnModeSupported:Z

    .line 47
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isEdcaBasedIstaRoleSupported:Z

    .line 52
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isEdcaBasedRstaRoleSupported:Z

    .line 57
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isNtbIstaRoleSupported:Z

    .line 62
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isNtbRstaRoleSupported:Z

    .line 84
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->is6GHzSupported:Z

    .line 86
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->maxNumTxAntennas:I

    .line 88
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->maxNumRxAntennas:I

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

    .line 131
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 132
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_18d

    .line 135
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 173
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 171
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 136
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->deviceName:Ljava/lang/String;

    .line 137
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 171
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 138
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isEdcaBasedRangingSupported:Z

    .line 139
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 171
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 140
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isNtbNonSecureLtfRangingSupported:Z

    .line 141
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 171
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 142
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isNtbSecureLtfRangingSupported:Z

    .line 143
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 171
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 144
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isUnauthenticatedPasnModeSupported:Z

    .line 145
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 171
    :cond_86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 146
    :cond_8a
    :try_start_8a
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isAuthenticatedPasnModeSupported:Z

    .line 147
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_94
    .catchall {:try_start_8a .. :try_end_94} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a0

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9c

    goto/16 :goto_18

    .line 171
    :cond_9c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 148
    :cond_a0
    :try_start_a0
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isEdcaBasedIstaRoleSupported:Z

    .line 149
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_aa
    .catchall {:try_start_a0 .. :try_end_aa} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b2

    goto/16 :goto_18

    .line 171
    :cond_b2
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 150
    :cond_b6
    :try_start_b6
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isEdcaBasedRstaRoleSupported:Z

    .line 151
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c0
    .catchall {:try_start_b6 .. :try_end_c0} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_cc

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_c8

    goto/16 :goto_18

    .line 171
    :cond_c8
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 152
    :cond_cc
    :try_start_cc
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isNtbIstaRoleSupported:Z

    .line 153
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d6
    .catchall {:try_start_cc .. :try_end_d6} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_e2

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_de

    goto/16 :goto_18

    .line 171
    :cond_de
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 154
    :cond_e2
    :try_start_e2
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isNtbRstaRoleSupported:Z

    .line 155
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_ec
    .catchall {:try_start_e2 .. :try_end_ec} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_f8

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_f4

    goto/16 :goto_18

    .line 171
    :cond_f4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 156
    :cond_f8
    :try_start_f8
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->maxSupportedPacketBandwidthEdcaBased:B

    .line 157
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_102
    .catchall {:try_start_f8 .. :try_end_102} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_10e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_10a

    goto/16 :goto_18

    .line 171
    :cond_10a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 158
    :cond_10e
    :try_start_10e
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->maxSupportedPreambleEdcaBased:B

    .line 159
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_118
    .catchall {:try_start_10e .. :try_end_118} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_124

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_120

    goto/16 :goto_18

    .line 171
    :cond_120
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 160
    :cond_124
    :try_start_124
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->maxSupportedPacketBandwidthNtb:B

    .line 161
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12e
    .catchall {:try_start_124 .. :try_end_12e} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_13a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_136

    goto/16 :goto_18

    .line 171
    :cond_136
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 162
    :cond_13a
    :try_start_13a
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->maxSupportedPreambleNtb:B

    .line 163
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_144
    .catchall {:try_start_13a .. :try_end_144} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_150

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_14c

    goto/16 :goto_18

    .line 171
    :cond_14c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 164
    :cond_150
    :try_start_150
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->is6GHzSupported:Z

    .line 165
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_15a
    .catchall {:try_start_150 .. :try_end_15a} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_166

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_162

    goto/16 :goto_18

    .line 171
    :cond_162
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 166
    :cond_166
    :try_start_166
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->maxNumTxAntennas:I

    .line 167
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_170
    .catchall {:try_start_166 .. :try_end_170} :catchall_18b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_17c

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_178

    goto/16 :goto_18

    .line 171
    :cond_178
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 168
    :cond_17c
    :try_start_17c
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->maxNumRxAntennas:I
    :try_end_182
    .catchall {:try_start_17c .. :try_end_182} :catchall_18b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_187

    goto/16 :goto_18

    .line 171
    :cond_187
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_18b
    move-exception p0

    goto :goto_195

    .line 134
    :cond_18d
    :try_start_18d
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_195
    .catchall {:try_start_18d .. :try_end_195} :catchall_18b

    :goto_195
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_19c

    .line 171
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_19c
    add-int/2addr v0, v1

    .line 173
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 174
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 105
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 106
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 107
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->deviceName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 108
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isEdcaBasedRangingSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 109
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isNtbNonSecureLtfRangingSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 110
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isNtbSecureLtfRangingSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 111
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isUnauthenticatedPasnModeSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 112
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isAuthenticatedPasnModeSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 113
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isEdcaBasedIstaRoleSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 114
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isEdcaBasedRstaRoleSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 115
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isNtbIstaRoleSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 116
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->isNtbRstaRoleSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 117
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->maxSupportedPacketBandwidthEdcaBased:B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 118
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->maxSupportedPreambleEdcaBased:B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 119
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->maxSupportedPacketBandwidthNtb:B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 120
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->maxSupportedPreambleNtb:B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 121
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->is6GHzSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 122
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->maxNumTxAntennas:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 123
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->maxNumRxAntennas:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 124
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 125
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 126
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 127
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
