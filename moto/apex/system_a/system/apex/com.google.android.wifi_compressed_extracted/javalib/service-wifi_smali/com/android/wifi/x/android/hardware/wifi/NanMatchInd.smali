.class public Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;
.super Ljava/lang/Object;
.source "NanMatchInd.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public addr:[B

.field public discoverySessionId:B

.field public extendedServiceSpecificInfo:[B

.field public matchFilter:[B

.field public matchOccurredInBeaconFlag:Z

.field public outOfResourceFlag:Z

.field public peerCipherType:I

.field public peerId:I

.field public peerNira:Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;

.field public peerPairingConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

.field public peerRequiresRanging:Z

.field public peerRequiresSecurityEnabledInNdp:Z

.field public rangingIndicationType:I

.field public rangingMeasurementInMm:I

.field public rssiValue:B

.field public scid:[B

.field public serviceSpecificInfo:[B

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 126
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->discoverySessionId:B

    .line 22
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerId:I

    .line 51
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->matchOccurredInBeaconFlag:Z

    .line 57
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->outOfResourceFlag:Z

    .line 64
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->rssiValue:B

    .line 77
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerRequiresSecurityEnabledInNdp:Z

    .line 84
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerRequiresRanging:Z

    .line 101
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->rangingMeasurementInMm:I

    .line 107
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->rangingIndicationType:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 224
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 226
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 227
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 231
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 232
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    return p0

    :cond_24
    return v0
.end method


# virtual methods
.method public describeContents()I
    .registers 3

    .line 217
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerPairingConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 218
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerNira:Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 219
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->describeContents(Ljava/lang/Object;)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method public final getStability()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
    .registers 7

    .line 167
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 168
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_1b8

    .line 171
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 211
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 209
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 172
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->discoverySessionId:B

    .line 173
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 209
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 174
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerId:I

    .line 175
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 209
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 176
    :cond_4b
    :try_start_4b
    const-class v2, [B

    const/4 v4, 0x6

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->addr:[B

    .line 177
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_5e
    .catchall {:try_start_4b .. :try_end_5e} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_69

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_65

    goto :goto_18

    .line 209
    :cond_65
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 178
    :cond_69
    :try_start_69
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->serviceSpecificInfo:[B

    .line 179
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_73
    .catchall {:try_start_69 .. :try_end_73} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_7e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_7a

    goto :goto_18

    .line 209
    :cond_7a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 180
    :cond_7e
    :try_start_7e
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->extendedServiceSpecificInfo:[B

    .line 181
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_88
    .catchall {:try_start_7e .. :try_end_88} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_93

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_8f

    goto :goto_18

    .line 209
    :cond_8f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 182
    :cond_93
    :try_start_93
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->matchFilter:[B

    .line 183
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_9d
    .catchall {:try_start_93 .. :try_end_9d} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a9

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_a5

    goto/16 :goto_18

    .line 209
    :cond_a5
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 184
    :cond_a9
    :try_start_a9
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->matchOccurredInBeaconFlag:Z

    .line 185
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_b3
    .catchall {:try_start_a9 .. :try_end_b3} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_bf

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_bb

    goto/16 :goto_18

    .line 209
    :cond_bb
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 186
    :cond_bf
    :try_start_bf
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->outOfResourceFlag:Z

    .line 187
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c9
    .catchall {:try_start_bf .. :try_end_c9} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_d5

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_d1

    goto/16 :goto_18

    .line 209
    :cond_d1
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 188
    :cond_d5
    :try_start_d5
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->rssiValue:B

    .line 189
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_df
    .catchall {:try_start_d5 .. :try_end_df} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_eb

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_e7

    goto/16 :goto_18

    .line 209
    :cond_e7
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 190
    :cond_eb
    :try_start_eb
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerCipherType:I

    .line 191
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_f5
    .catchall {:try_start_eb .. :try_end_f5} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_101

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_fd

    goto/16 :goto_18

    .line 209
    :cond_fd
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 192
    :cond_101
    :try_start_101
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerRequiresSecurityEnabledInNdp:Z

    .line 193
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_10b
    .catchall {:try_start_101 .. :try_end_10b} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_117

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_113

    goto/16 :goto_18

    .line 209
    :cond_113
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 194
    :cond_117
    :try_start_117
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerRequiresRanging:Z

    .line 195
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_121
    .catchall {:try_start_117 .. :try_end_121} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_12d

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_129

    goto/16 :goto_18

    .line 209
    :cond_129
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 196
    :cond_12d
    :try_start_12d
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->rangingMeasurementInMm:I

    .line 197
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_137
    .catchall {:try_start_12d .. :try_end_137} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_143

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_13f

    goto/16 :goto_18

    .line 209
    :cond_13f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 198
    :cond_143
    :try_start_143
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->rangingIndicationType:I

    .line 199
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_14d
    .catchall {:try_start_143 .. :try_end_14d} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_159

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_155

    goto/16 :goto_18

    .line 209
    :cond_155
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 200
    :cond_159
    :try_start_159
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->scid:[B

    .line 201
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_163
    .catchall {:try_start_159 .. :try_end_163} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_16f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_16b

    goto/16 :goto_18

    .line 209
    :cond_16b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 202
    :cond_16f
    :try_start_16f
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerPairingConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

    .line 203
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_17d
    .catchall {:try_start_16f .. :try_end_17d} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_189

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_185

    goto/16 :goto_18

    .line 209
    :cond_185
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 204
    :cond_189
    :try_start_189
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerNira:Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;

    .line 205
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_197
    .catchall {:try_start_189 .. :try_end_197} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1a3

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_19f

    goto/16 :goto_18

    .line 209
    :cond_19f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 206
    :cond_1a3
    :try_start_1a3
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;
    :try_end_1ad
    .catchall {:try_start_1a3 .. :try_end_1ad} :catchall_1b6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1b2

    goto/16 :goto_18

    .line 209
    :cond_1b2
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_1b6
    move-exception p0

    goto :goto_1c0

    .line 170
    :cond_1b8
    :try_start_1b8
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1c0
    .catchall {:try_start_1b8 .. :try_end_1c0} :catchall_1b6

    :goto_1c0
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_1c7

    .line 209
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_1c7
    add-int/2addr v0, v1

    .line 211
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 212
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 140
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 141
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 142
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->discoverySessionId:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 143
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 144
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->addr:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 145
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->serviceSpecificInfo:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 146
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->extendedServiceSpecificInfo:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 147
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->matchFilter:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 148
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->matchOccurredInBeaconFlag:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 149
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->outOfResourceFlag:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 150
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->rssiValue:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 151
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerCipherType:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 152
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerRequiresSecurityEnabledInNdp:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 153
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerRequiresRanging:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 154
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->rangingMeasurementInMm:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 155
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->rangingIndicationType:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 156
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->scid:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 157
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerPairingConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 158
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->peerNira:Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 159
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 160
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 161
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 162
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 163
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
