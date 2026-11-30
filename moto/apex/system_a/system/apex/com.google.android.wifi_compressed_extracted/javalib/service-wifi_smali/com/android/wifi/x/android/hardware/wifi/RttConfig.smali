.class public Lcom/android/wifi/x/android/hardware/wifi/RttConfig;
.super Ljava/lang/Object;
.source "RttConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public addr:[B

.field public burstDuration:I

.field public burstPeriod:I

.field public bw:I

.field public channel:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

.field public mustRequestLci:Z

.field public mustRequestLcr:Z

.field public ntbMaxMeasurementTime:J

.field public ntbMinMeasurementTime:J

.field public numBurst:I

.field public numFramesPerBurst:I

.field public numRetriesPerFtmr:I

.field public numRetriesPerRttFrame:I

.field public peer:I

.field public preamble:I

.field public secureConfig:Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;

.field public type:I

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 113
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/RttConfig$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->burstPeriod:I

    .line 44
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numBurst:I

    .line 56
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numFramesPerBurst:I

    .line 61
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numRetriesPerRttFrame:I

    .line 70
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numRetriesPerFtmr:I

    .line 72
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->mustRequestLci:Z

    .line 74
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->mustRequestLcr:Z

    .line 85
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->burstDuration:I

    const-wide/16 v0, 0x0

    .line 96
    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->ntbMinMeasurementTime:J

    .line 103
    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->ntbMaxMeasurementTime:J

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 211
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 213
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 214
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 218
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 219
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

    .line 204
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->channel:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 205
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 206
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->secureConfig:Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->describeContents(Ljava/lang/Object;)I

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
    .registers 8

    .line 154
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 155
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_1b8

    .line 158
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

    .line 198
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 196
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 159
    :cond_21
    :try_start_21
    const-class v2, [B

    const/4 v4, 0x6

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->addr:[B

    .line 160
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_34
    .catchall {:try_start_21 .. :try_end_34} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_3f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_3b

    goto :goto_18

    .line 196
    :cond_3b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 161
    :cond_3f
    :try_start_3f
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->type:I

    .line 162
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_49
    .catchall {:try_start_3f .. :try_end_49} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_54

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_50

    goto :goto_18

    .line 196
    :cond_50
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 163
    :cond_54
    :try_start_54
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->peer:I

    .line 164
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_5e
    .catchall {:try_start_54 .. :try_end_5e} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_69

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_65

    goto :goto_18

    .line 196
    :cond_65
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 165
    :cond_69
    :try_start_69
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->channel:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    .line 166
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_77
    .catchall {:try_start_69 .. :try_end_77} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_82

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_7e

    goto :goto_18

    .line 196
    :cond_7e
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 167
    :cond_82
    :try_start_82
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->burstPeriod:I

    .line 168
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_8c
    .catchall {:try_start_82 .. :try_end_8c} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_97

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_93

    goto :goto_18

    .line 196
    :cond_93
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 169
    :cond_97
    :try_start_97
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numBurst:I

    .line 170
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_a1
    .catchall {:try_start_97 .. :try_end_a1} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ad

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_a9

    goto/16 :goto_18

    .line 196
    :cond_a9
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 171
    :cond_ad
    :try_start_ad
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numFramesPerBurst:I

    .line 172
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_b7
    .catchall {:try_start_ad .. :try_end_b7} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_c3

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_bf

    goto/16 :goto_18

    .line 196
    :cond_bf
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 173
    :cond_c3
    :try_start_c3
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numRetriesPerRttFrame:I

    .line 174
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_cd
    .catchall {:try_start_c3 .. :try_end_cd} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_d9

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_d5

    goto/16 :goto_18

    .line 196
    :cond_d5
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 175
    :cond_d9
    :try_start_d9
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numRetriesPerFtmr:I

    .line 176
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_e3
    .catchall {:try_start_d9 .. :try_end_e3} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ef

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_eb

    goto/16 :goto_18

    .line 196
    :cond_eb
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 177
    :cond_ef
    :try_start_ef
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->mustRequestLci:Z

    .line 178
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_f9
    .catchall {:try_start_ef .. :try_end_f9} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_105

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_101

    goto/16 :goto_18

    .line 196
    :cond_101
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 179
    :cond_105
    :try_start_105
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->mustRequestLcr:Z

    .line 180
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_10f
    .catchall {:try_start_105 .. :try_end_10f} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_11b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_117

    goto/16 :goto_18

    .line 196
    :cond_117
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 181
    :cond_11b
    :try_start_11b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->burstDuration:I

    .line 182
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_125
    .catchall {:try_start_11b .. :try_end_125} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_131

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_12d

    goto/16 :goto_18

    .line 196
    :cond_12d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 183
    :cond_131
    :try_start_131
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->preamble:I

    .line 184
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_13b
    .catchall {:try_start_131 .. :try_end_13b} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_147

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_143

    goto/16 :goto_18

    .line 196
    :cond_143
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 185
    :cond_147
    :try_start_147
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->bw:I

    .line 186
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_151
    .catchall {:try_start_147 .. :try_end_151} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_15d

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_159

    goto/16 :goto_18

    .line 196
    :cond_159
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 187
    :cond_15d
    :try_start_15d
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->ntbMinMeasurementTime:J

    .line 188
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_167
    .catchall {:try_start_15d .. :try_end_167} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_173

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_16f

    goto/16 :goto_18

    .line 196
    :cond_16f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 189
    :cond_173
    :try_start_173
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->ntbMaxMeasurementTime:J

    .line 190
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_17d
    .catchall {:try_start_173 .. :try_end_17d} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_189

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_185

    goto/16 :goto_18

    .line 196
    :cond_185
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 191
    :cond_189
    :try_start_189
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    .line 192
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_197
    .catchall {:try_start_189 .. :try_end_197} :catchall_1b6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1a3

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_19f

    goto/16 :goto_18

    .line 196
    :cond_19f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 193
    :cond_1a3
    :try_start_1a3
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->secureConfig:Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;
    :try_end_1ad
    .catchall {:try_start_1a3 .. :try_end_1ad} :catchall_1b6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1b2

    goto/16 :goto_18

    .line 196
    :cond_1b2
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_1b6
    move-exception p0

    goto :goto_1c0

    .line 157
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

    .line 196
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_1c7
    add-int/2addr v0, v1

    .line 198
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 199
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 127
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 128
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 129
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->addr:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 130
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->type:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 131
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->peer:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 132
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->channel:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 133
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->burstPeriod:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 134
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numBurst:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 135
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numFramesPerBurst:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 136
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numRetriesPerRttFrame:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 137
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->numRetriesPerFtmr:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 138
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->mustRequestLci:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 139
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->mustRequestLcr:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 140
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->burstDuration:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 141
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->preamble:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 142
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->bw:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 143
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->ntbMinMeasurementTime:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 144
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->ntbMaxMeasurementTime:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 145
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 146
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttConfig;->secureConfig:Lcom/android/wifi/x/android/hardware/wifi/RttSecureConfig;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 147
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 148
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 149
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 150
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
