.class public Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;
.super Ljava/lang/Object;
.source "RttCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public akmsSupported:J

.field public azBwSupport:I

.field public azPreambleSupport:I

.field public bwSupport:I

.field public cipherSuitesSupported:J

.field public lciSupported:Z

.field public lcrSupported:Z

.field public maxSupportedSecureHeLtfProtocolVersion:I

.field public mcVersion:B

.field public ntbInitiatorSupported:Z

.field public ntbResponderSupported:Z

.field public preambleSupport:I

.field public rangingFrameProtectionSupported:Z

.field public responderSupported:Z

.field public rttFtmSupported:Z

.field public rttOneSidedSupported:Z

.field public secureHeLtfSupported:Z

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 72
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->rttOneSidedSupported:Z

    .line 16
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->rttFtmSupported:Z

    .line 21
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->lciSupported:Z

    .line 23
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->lcrSupported:Z

    .line 25
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->responderSupported:Z

    .line 40
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->mcVersion:B

    .line 45
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->azPreambleSupport:I

    .line 50
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->azBwSupport:I

    .line 52
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->ntbInitiatorSupported:Z

    .line 54
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->ntbResponderSupported:Z

    const-wide/16 v1, 0x0

    .line 61
    iput-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->akmsSupported:J

    .line 63
    iput-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->cipherSuitesSupported:J

    .line 65
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->secureHeLtfSupported:Z

    .line 67
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->rangingFrameProtectionSupported:Z

    .line 69
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->maxSupportedSecureHeLtfProtocolVersion:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 168
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 170
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 171
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 175
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 176
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    return p0

    :cond_24
    return v0
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 163
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->describeContents(Ljava/lang/Object;)I

    move-result p0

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

    .line 113
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 114
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_1a7

    .line 117
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 157
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 155
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 118
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->rttOneSidedSupported:Z

    .line 119
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 155
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 120
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->rttFtmSupported:Z

    .line 121
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 155
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 122
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->lciSupported:Z

    .line 123
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 155
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 124
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->lcrSupported:Z

    .line 125
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 155
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 126
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->responderSupported:Z

    .line 127
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 155
    :cond_86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 128
    :cond_8a
    :try_start_8a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->preambleSupport:I

    .line 129
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_94
    .catchall {:try_start_8a .. :try_end_94} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a0

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9c

    goto/16 :goto_18

    .line 155
    :cond_9c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 130
    :cond_a0
    :try_start_a0
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->bwSupport:I

    .line 131
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_aa
    .catchall {:try_start_a0 .. :try_end_aa} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b2

    goto/16 :goto_18

    .line 155
    :cond_b2
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 132
    :cond_b6
    :try_start_b6
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->mcVersion:B

    .line 133
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c0
    .catchall {:try_start_b6 .. :try_end_c0} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_cc

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_c8

    goto/16 :goto_18

    .line 155
    :cond_c8
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 134
    :cond_cc
    :try_start_cc
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->azPreambleSupport:I

    .line 135
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d6
    .catchall {:try_start_cc .. :try_end_d6} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_e2

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_de

    goto/16 :goto_18

    .line 155
    :cond_de
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 136
    :cond_e2
    :try_start_e2
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->azBwSupport:I

    .line 137
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_ec
    .catchall {:try_start_e2 .. :try_end_ec} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_f8

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_f4

    goto/16 :goto_18

    .line 155
    :cond_f4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 138
    :cond_f8
    :try_start_f8
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->ntbInitiatorSupported:Z

    .line 139
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_102
    .catchall {:try_start_f8 .. :try_end_102} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_10e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_10a

    goto/16 :goto_18

    .line 155
    :cond_10a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 140
    :cond_10e
    :try_start_10e
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->ntbResponderSupported:Z

    .line 141
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_118
    .catchall {:try_start_10e .. :try_end_118} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_124

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_120

    goto/16 :goto_18

    .line 155
    :cond_120
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 142
    :cond_124
    :try_start_124
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    .line 143
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_132
    .catchall {:try_start_124 .. :try_end_132} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_13e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_13a

    goto/16 :goto_18

    .line 155
    :cond_13a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 144
    :cond_13e
    :try_start_13e
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->akmsSupported:J

    .line 145
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_148
    .catchall {:try_start_13e .. :try_end_148} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_154

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_150

    goto/16 :goto_18

    .line 155
    :cond_150
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 146
    :cond_154
    :try_start_154
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->cipherSuitesSupported:J

    .line 147
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_15e
    .catchall {:try_start_154 .. :try_end_15e} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_16a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_166

    goto/16 :goto_18

    .line 155
    :cond_166
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 148
    :cond_16a
    :try_start_16a
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->secureHeLtfSupported:Z

    .line 149
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_174
    .catchall {:try_start_16a .. :try_end_174} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_180

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_17c

    goto/16 :goto_18

    .line 155
    :cond_17c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 150
    :cond_180
    :try_start_180
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->rangingFrameProtectionSupported:Z

    .line 151
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_18a
    .catchall {:try_start_180 .. :try_end_18a} :catchall_1a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_196

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_192

    goto/16 :goto_18

    .line 155
    :cond_192
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 152
    :cond_196
    :try_start_196
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->maxSupportedSecureHeLtfProtocolVersion:I
    :try_end_19c
    .catchall {:try_start_196 .. :try_end_19c} :catchall_1a5

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1a1

    goto/16 :goto_18

    .line 155
    :cond_1a1
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_1a5
    move-exception p0

    goto :goto_1af

    .line 116
    :cond_1a7
    :try_start_1a7
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1af
    .catchall {:try_start_1a7 .. :try_end_1af} :catchall_1a5

    :goto_1af
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_1b6

    .line 155
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_1b6
    add-int/2addr v0, v1

    .line 157
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 158
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 87
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 88
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->rttOneSidedSupported:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 89
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->rttFtmSupported:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 90
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->lciSupported:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 91
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->lcrSupported:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 92
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->responderSupported:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 93
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->preambleSupport:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 94
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->bwSupport:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 95
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->mcVersion:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 96
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->azPreambleSupport:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 97
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->azBwSupport:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 98
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->ntbInitiatorSupported:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 99
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->ntbResponderSupported:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 100
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 101
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->akmsSupported:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 102
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->cipherSuitesSupported:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 103
    iget-boolean p2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->secureHeLtfSupported:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 104
    iget-boolean p2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->rangingFrameProtectionSupported:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 105
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->maxSupportedSecureHeLtfProtocolVersion:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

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
