.class public Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;
.super Ljava/lang/Object;
.source "NanDebugConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public clusterIdBottomRangeVal:C

.field public clusterIdTopRangeVal:C

.field public discoveryChannelMhzVal:[I

.field public hopCountForceVal:B

.field public intfAddrVal:[B

.field public ouiVal:I

.field public randomFactorForceVal:B

.field public useBeaconsInBandVal:[Z

.field public useSdfInBandVal:[Z

.field public validClusterIdVals:Z

.field public validDiscoveryChannelVal:Z

.field public validHopCountForceVal:Z

.field public validIntfAddrVal:Z

.field public validOuiVal:Z

.field public validRandomFactorForceVal:Z

.field public validUseBeaconsInBandVal:Z

.field public validUseSdfInBandVal:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 73
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validClusterIdVals:Z

    .line 23
    iput-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->clusterIdBottomRangeVal:C

    .line 24
    iput-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->clusterIdTopRangeVal:C

    .line 30
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validIntfAddrVal:Z

    .line 36
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validOuiVal:Z

    .line 37
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->ouiVal:I

    .line 43
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validRandomFactorForceVal:Z

    .line 44
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->randomFactorForceVal:B

    .line 51
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validHopCountForceVal:Z

    .line 52
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->hopCountForceVal:B

    .line 57
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validDiscoveryChannelVal:Z

    .line 63
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validUseBeaconsInBandVal:Z

    .line 69
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validUseSdfInBandVal:Z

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
    .registers 9

    .line 113
    const-class v0, [Z

    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 114
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_1af

    .line 117
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_23

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_1f

    :goto_1a
    add-int/2addr v1, v2

    .line 155
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 153
    :cond_1f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 118
    :cond_23
    :try_start_23
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validClusterIdVals:Z

    .line 119
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_2d
    .catchall {:try_start_23 .. :try_end_2d} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_38

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_34

    goto :goto_1a

    .line 153
    :cond_34
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 120
    :cond_38
    :try_start_38
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v3, v3

    iput-char v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->clusterIdBottomRangeVal:C

    .line 121
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_43
    .catchall {:try_start_38 .. :try_end_43} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_4e

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_4a

    goto :goto_1a

    .line 153
    :cond_4a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 122
    :cond_4e
    :try_start_4e
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v3, v3

    iput-char v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->clusterIdTopRangeVal:C

    .line 123
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_59
    .catchall {:try_start_4e .. :try_end_59} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_64

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_60

    goto :goto_1a

    .line 153
    :cond_60
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 124
    :cond_64
    :try_start_64
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validIntfAddrVal:Z

    .line 125
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_6e
    .catchall {:try_start_64 .. :try_end_6e} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_79

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_75

    goto :goto_1a

    .line 153
    :cond_75
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 126
    :cond_79
    :try_start_79
    const-class v3, [B

    const/4 v5, 0x6

    filled-new-array {v5}, [I

    move-result-object v5

    invoke-virtual {p1, v3, v5}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->intfAddrVal:[B

    .line 127
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_8c
    .catchall {:try_start_79 .. :try_end_8c} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_97

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_93

    goto :goto_1a

    .line 153
    :cond_93
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 128
    :cond_97
    :try_start_97
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validOuiVal:Z

    .line 129
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_a1
    .catchall {:try_start_97 .. :try_end_a1} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_ad

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_a9

    goto/16 :goto_1a

    .line 153
    :cond_a9
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 130
    :cond_ad
    :try_start_ad
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->ouiVal:I

    .line 131
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_b7
    .catchall {:try_start_ad .. :try_end_b7} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_c3

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_bf

    goto/16 :goto_1a

    .line 153
    :cond_bf
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 132
    :cond_c3
    :try_start_c3
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validRandomFactorForceVal:Z

    .line 133
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_cd
    .catchall {:try_start_c3 .. :try_end_cd} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_d9

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_d5

    goto/16 :goto_1a

    .line 153
    :cond_d5
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 134
    :cond_d9
    :try_start_d9
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    iput-byte v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->randomFactorForceVal:B

    .line 135
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_e3
    .catchall {:try_start_d9 .. :try_end_e3} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_ef

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_eb

    goto/16 :goto_1a

    .line 153
    :cond_eb
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 136
    :cond_ef
    :try_start_ef
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validHopCountForceVal:Z

    .line 137
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_f9
    .catchall {:try_start_ef .. :try_end_f9} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_105

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_101

    goto/16 :goto_1a

    .line 153
    :cond_101
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 138
    :cond_105
    :try_start_105
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    iput-byte v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->hopCountForceVal:B

    .line 139
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_10f
    .catchall {:try_start_105 .. :try_end_10f} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_11b

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_117

    goto/16 :goto_1a

    .line 153
    :cond_117
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 140
    :cond_11b
    :try_start_11b
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validDiscoveryChannelVal:Z

    .line 141
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_125
    .catchall {:try_start_11b .. :try_end_125} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_131

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_12d

    goto/16 :goto_1a

    .line 153
    :cond_12d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 142
    :cond_131
    :try_start_131
    const-class v3, [I

    const/4 v5, 0x3

    filled-new-array {v5}, [I

    move-result-object v6

    invoke-virtual {p1, v3, v6}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->discoveryChannelMhzVal:[I

    .line 143
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_144
    .catchall {:try_start_131 .. :try_end_144} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_150

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_14c

    goto/16 :goto_1a

    .line 153
    :cond_14c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 144
    :cond_150
    :try_start_150
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validUseBeaconsInBandVal:Z

    .line 145
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_15a
    .catchall {:try_start_150 .. :try_end_15a} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_166

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_162

    goto/16 :goto_1a

    .line 153
    :cond_162
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 146
    :cond_166
    :try_start_166
    filled-new-array {v5}, [I

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Z

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->useBeaconsInBandVal:[Z

    .line 147
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_176
    .catchall {:try_start_166 .. :try_end_176} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_182

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_17e

    goto/16 :goto_1a

    .line 153
    :cond_17e
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 148
    :cond_182
    :try_start_182
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validUseSdfInBandVal:Z

    .line 149
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_18c
    .catchall {:try_start_182 .. :try_end_18c} :catchall_1ad

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_198

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_194

    goto/16 :goto_1a

    .line 153
    :cond_194
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 150
    :cond_198
    :try_start_198
    filled-new-array {v5}, [I

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Z

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->useSdfInBandVal:[Z
    :try_end_1a4
    .catchall {:try_start_198 .. :try_end_1a4} :catchall_1ad

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_1a9

    goto/16 :goto_1a

    .line 153
    :cond_1a9
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_1ad
    move-exception p0

    goto :goto_1b7

    .line 116
    :cond_1af
    :try_start_1af
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v0, "Parcelable too small"

    invoke-direct {p0, v0}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1b7
    .catchall {:try_start_1af .. :try_end_1b7} :catchall_1ad

    :goto_1b7
    sub-int/2addr v4, v2

    if-le v1, v4, :cond_1be

    .line 153
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_1be
    add-int/2addr v1, v2

    .line 155
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 156
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 7

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 88
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 89
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validClusterIdVals:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 90
    iget-char v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->clusterIdBottomRangeVal:C

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 91
    iget-char v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->clusterIdTopRangeVal:C

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 92
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validIntfAddrVal:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 93
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->intfAddrVal:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 94
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validOuiVal:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 95
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->ouiVal:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 96
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validRandomFactorForceVal:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 97
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->randomFactorForceVal:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 98
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validHopCountForceVal:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 99
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->hopCountForceVal:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 100
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validDiscoveryChannelVal:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 101
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->discoveryChannelMhzVal:[I

    const/4 v2, 0x3

    filled-new-array {v2}, [I

    move-result-object v3

    invoke-virtual {p1, v1, p2, v3}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 102
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validUseBeaconsInBandVal:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 103
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->useBeaconsInBandVal:[Z

    filled-new-array {v2}, [I

    move-result-object v3

    invoke-virtual {p1, v1, p2, v3}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 104
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->validUseSdfInBandVal:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 105
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDebugConfig;->useSdfInBandVal:[Z

    filled-new-array {v2}, [I

    move-result-object v1

    invoke-virtual {p1, p0, p2, v1}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 106
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 107
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 108
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 109
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
