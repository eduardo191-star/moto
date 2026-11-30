.class public Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;
.super Ljava/lang/Object;
.source "NanDiscoveryCommonConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public channelInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

.field public configRangingIndications:I

.field public disableDiscoveryTerminationIndication:Z

.field public disableFollowupReceivedIndication:Z

.field public disableMatchExpirationIndication:Z

.field public discoveryCount:B

.field public discoveryMatchIndicator:I

.field public discoveryWindowPeriod:C

.field public distanceEgressCm:C

.field public distanceIngressCm:C

.field public enableSessionSuspendability:Z

.field public extendedServiceSpecificInfo:[B

.field public preamble:I

.field public rangingIntervalMs:I

.field public rangingRequired:Z

.field public rttBurstSize:I

.field public rxMatchFilter:[B

.field public securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

.field public serviceName:[B

.field public serviceSpecificInfo:[B

.field public sessionId:B

.field public ttlSec:C

.field public txMatchFilter:[B

.field public useRssiThreshold:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 159
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->sessionId:B

    .line 25
    iput-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->ttlSec:C

    .line 32
    iput-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->discoveryWindowPeriod:C

    .line 38
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->discoveryCount:B

    .line 93
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->useRssiThreshold:Z

    .line 99
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableDiscoveryTerminationIndication:Z

    .line 101
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableMatchExpirationIndication:Z

    .line 103
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableFollowupReceivedIndication:Z

    .line 119
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rangingRequired:Z

    .line 130
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rangingIntervalMs:I

    .line 136
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->configRangingIndications:I

    .line 143
    iput-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->distanceIngressCm:C

    .line 144
    iput-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->distanceEgressCm:C

    .line 150
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->enableSessionSuspendability:Z

    .line 152
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rttBurstSize:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 274
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 275
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 3

    .line 268
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 269
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->channelInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->describeContents(Ljava/lang/Object;)I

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
    .registers 6

    .line 206
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 207
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_233

    .line 210
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 262
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 260
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 211
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->sessionId:B

    .line 212
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 260
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 213
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v2, v2

    iput-char v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->ttlSec:C

    .line 214
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_41
    .catchall {:try_start_36 .. :try_end_41} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4c

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_48

    goto :goto_18

    .line 260
    :cond_48
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 215
    :cond_4c
    :try_start_4c
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v2, v2

    iput-char v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->discoveryWindowPeriod:C

    .line 216
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_57
    .catchall {:try_start_4c .. :try_end_57} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_62

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5e

    goto :goto_18

    .line 260
    :cond_5e
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 217
    :cond_62
    :try_start_62
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->discoveryCount:B

    .line 218
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6c
    .catchall {:try_start_62 .. :try_end_6c} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_77

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_73

    goto :goto_18

    .line 260
    :cond_73
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 219
    :cond_77
    :try_start_77
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->serviceName:[B

    .line 220
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_81
    .catchall {:try_start_77 .. :try_end_81} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8c

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_88

    goto :goto_18

    .line 260
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 221
    :cond_8c
    :try_start_8c
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->discoveryMatchIndicator:I

    .line 222
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_96
    .catchall {:try_start_8c .. :try_end_96} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a2

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9e

    goto/16 :goto_18

    .line 260
    :cond_9e
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 223
    :cond_a2
    :try_start_a2
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->serviceSpecificInfo:[B

    .line 224
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_ac
    .catchall {:try_start_a2 .. :try_end_ac} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b8

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b4

    goto/16 :goto_18

    .line 260
    :cond_b4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 225
    :cond_b8
    :try_start_b8
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:[B

    .line 226
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c2
    .catchall {:try_start_b8 .. :try_end_c2} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ce

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_ca

    goto/16 :goto_18

    .line 260
    :cond_ca
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 227
    :cond_ce
    :try_start_ce
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rxMatchFilter:[B

    .line 228
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d8
    .catchall {:try_start_ce .. :try_end_d8} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_e4

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_e0

    goto/16 :goto_18

    .line 260
    :cond_e0
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 229
    :cond_e4
    :try_start_e4
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->txMatchFilter:[B

    .line 230
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_ee
    .catchall {:try_start_e4 .. :try_end_ee} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_fa

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_f6

    goto/16 :goto_18

    .line 260
    :cond_f6
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 231
    :cond_fa
    :try_start_fa
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->useRssiThreshold:Z

    .line 232
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_104
    .catchall {:try_start_fa .. :try_end_104} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_110

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_10c

    goto/16 :goto_18

    .line 260
    :cond_10c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 233
    :cond_110
    :try_start_110
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableDiscoveryTerminationIndication:Z

    .line 234
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_11a
    .catchall {:try_start_110 .. :try_end_11a} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_126

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_122

    goto/16 :goto_18

    .line 260
    :cond_122
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 235
    :cond_126
    :try_start_126
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableMatchExpirationIndication:Z

    .line 236
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_130
    .catchall {:try_start_126 .. :try_end_130} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_13c

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_138

    goto/16 :goto_18

    .line 260
    :cond_138
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 237
    :cond_13c
    :try_start_13c
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableFollowupReceivedIndication:Z

    .line 238
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_146
    .catchall {:try_start_13c .. :try_end_146} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_152

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_14e

    goto/16 :goto_18

    .line 260
    :cond_14e
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 239
    :cond_152
    :try_start_152
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    .line 240
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_160
    .catchall {:try_start_152 .. :try_end_160} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_16c

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_168

    goto/16 :goto_18

    .line 260
    :cond_168
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 241
    :cond_16c
    :try_start_16c
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rangingRequired:Z

    .line 242
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_176
    .catchall {:try_start_16c .. :try_end_176} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_182

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_17e

    goto/16 :goto_18

    .line 260
    :cond_17e
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 243
    :cond_182
    :try_start_182
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rangingIntervalMs:I

    .line 244
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_18c
    .catchall {:try_start_182 .. :try_end_18c} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_198

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_194

    goto/16 :goto_18

    .line 260
    :cond_194
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 245
    :cond_198
    :try_start_198
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->configRangingIndications:I

    .line 246
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1a2
    .catchall {:try_start_198 .. :try_end_1a2} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1ae

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1aa

    goto/16 :goto_18

    .line 260
    :cond_1aa
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 247
    :cond_1ae
    :try_start_1ae
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v2, v2

    iput-char v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->distanceIngressCm:C

    .line 248
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1b9
    .catchall {:try_start_1ae .. :try_end_1b9} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1c5

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1c1

    goto/16 :goto_18

    .line 260
    :cond_1c1
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 249
    :cond_1c5
    :try_start_1c5
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v2, v2

    iput-char v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->distanceEgressCm:C

    .line 250
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1d0
    .catchall {:try_start_1c5 .. :try_end_1d0} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1dc

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d8

    goto/16 :goto_18

    .line 260
    :cond_1d8
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 251
    :cond_1dc
    :try_start_1dc
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->enableSessionSuspendability:Z

    .line 252
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1e6
    .catchall {:try_start_1dc .. :try_end_1e6} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1f2

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1ee

    goto/16 :goto_18

    .line 260
    :cond_1ee
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 253
    :cond_1f2
    :try_start_1f2
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rttBurstSize:I

    .line 254
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1fc
    .catchall {:try_start_1f2 .. :try_end_1fc} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_208

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_204

    goto/16 :goto_18

    .line 260
    :cond_204
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 255
    :cond_208
    :try_start_208
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->preamble:I

    .line 256
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_212
    .catchall {:try_start_208 .. :try_end_212} :catchall_231

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_21a

    goto/16 :goto_18

    .line 260
    :cond_21a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 257
    :cond_21e
    :try_start_21e
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->channelInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;
    :try_end_228
    .catchall {:try_start_21e .. :try_end_228} :catchall_231

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_22d

    goto/16 :goto_18

    .line 260
    :cond_22d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_231
    move-exception p0

    goto :goto_23b

    .line 209
    :cond_233
    :try_start_233
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_23b
    .catchall {:try_start_233 .. :try_end_23b} :catchall_231

    :goto_23b
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_242

    .line 260
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_242
    add-int/2addr v0, v1

    .line 262
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 263
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 173
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 174
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 175
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->sessionId:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 176
    iget-char v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->ttlSec:C

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 177
    iget-char v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->discoveryWindowPeriod:C

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 178
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->discoveryCount:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 179
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->serviceName:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 180
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->discoveryMatchIndicator:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 181
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->serviceSpecificInfo:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 182
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 183
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rxMatchFilter:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 184
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->txMatchFilter:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 185
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->useRssiThreshold:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 186
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableDiscoveryTerminationIndication:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 187
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableMatchExpirationIndication:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 188
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->disableFollowupReceivedIndication:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 189
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 190
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rangingRequired:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 191
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rangingIntervalMs:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 192
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->configRangingIndications:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 193
    iget-char v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->distanceIngressCm:C

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 194
    iget-char v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->distanceEgressCm:C

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 195
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->enableSessionSuspendability:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 196
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->rttBurstSize:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 197
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->preamble:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 198
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->channelInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiChannelInfo;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 199
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 200
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 201
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 202
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
