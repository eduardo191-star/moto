.class public Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;
.super Ljava/lang/Object;
.source "QosCharacteristics.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public burstSizeOctets:I

.field public delayBoundUs:I

.field public maxMsduSizeOctets:C

.field public maxServiceIntervalUs:I

.field public meanDataRateKbps:I

.field public minDataRateKbps:I

.field public minServiceIntervalUs:I

.field public msduDeliveryInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/MsduDeliveryInfo;

.field public msduLifetimeMs:C

.field public optionalFieldMask:I

.field public serviceStartTimeLinkId:B

.field public serviceStartTimeUs:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 80
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->minServiceIntervalUs:I

    .line 26
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->maxServiceIntervalUs:I

    .line 32
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->minDataRateKbps:I

    .line 38
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->delayBoundUs:I

    .line 40
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->optionalFieldMask:I

    .line 45
    iput-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->maxMsduSizeOctets:C

    .line 50
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->serviceStartTimeUs:I

    .line 56
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->serviceStartTimeLinkId:B

    .line 61
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->meanDataRateKbps:I

    .line 67
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->burstSizeOctets:I

    .line 75
    iput-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->msduLifetimeMs:C

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 158
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 159
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 153
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->msduDeliveryInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/MsduDeliveryInfo;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->describeContents(Ljava/lang/Object;)I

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
    .registers 6

    .line 115
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 116
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_125

    .line 119
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_123

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 147
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 145
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 120
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->minServiceIntervalUs:I

    .line 121
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_123

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 145
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 122
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->maxServiceIntervalUs:I

    .line 123
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_123

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 145
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 124
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->minDataRateKbps:I

    .line 125
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_123

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 145
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 126
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->delayBoundUs:I

    .line 127
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_123

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 145
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 128
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->optionalFieldMask:I

    .line 129
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_123

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 145
    :cond_86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 130
    :cond_8a
    :try_start_8a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v2, v2

    iput-char v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->maxMsduSizeOctets:C

    .line 131
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_95
    .catchall {:try_start_8a .. :try_end_95} :catchall_123

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a1

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9d

    goto/16 :goto_18

    .line 145
    :cond_9d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 132
    :cond_a1
    :try_start_a1
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->serviceStartTimeUs:I

    .line 133
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_ab
    .catchall {:try_start_a1 .. :try_end_ab} :catchall_123

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b7

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b3

    goto/16 :goto_18

    .line 145
    :cond_b3
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 134
    :cond_b7
    :try_start_b7
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->serviceStartTimeLinkId:B

    .line 135
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c1
    .catchall {:try_start_b7 .. :try_end_c1} :catchall_123

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_cd

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_c9

    goto/16 :goto_18

    .line 145
    :cond_c9
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 136
    :cond_cd
    :try_start_cd
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->meanDataRateKbps:I

    .line 137
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d7
    .catchall {:try_start_cd .. :try_end_d7} :catchall_123

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_e3

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_df

    goto/16 :goto_18

    .line 145
    :cond_df
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 138
    :cond_e3
    :try_start_e3
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->burstSizeOctets:I

    .line 139
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_ed
    .catchall {:try_start_e3 .. :try_end_ed} :catchall_123

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_f9

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_f5

    goto/16 :goto_18

    .line 145
    :cond_f5
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 140
    :cond_f9
    :try_start_f9
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v2, v2

    iput-char v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->msduLifetimeMs:C

    .line 141
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_104
    .catchall {:try_start_f9 .. :try_end_104} :catchall_123

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_110

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_10c

    goto/16 :goto_18

    .line 145
    :cond_10c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 142
    :cond_110
    :try_start_110
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MsduDeliveryInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MsduDeliveryInfo;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->msduDeliveryInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/MsduDeliveryInfo;
    :try_end_11a
    .catchall {:try_start_110 .. :try_end_11a} :catchall_123

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_11f

    goto/16 :goto_18

    .line 145
    :cond_11f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_123
    move-exception p0

    goto :goto_12d

    .line 118
    :cond_125
    :try_start_125
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_12d
    .catchall {:try_start_125 .. :try_end_12d} :catchall_123

    :goto_12d
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_134

    .line 145
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_134
    add-int/2addr v0, v1

    .line 147
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 148
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 94
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 95
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 96
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->minServiceIntervalUs:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 97
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->maxServiceIntervalUs:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 98
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->minDataRateKbps:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 99
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->delayBoundUs:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 100
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->optionalFieldMask:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 101
    iget-char v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->maxMsduSizeOctets:C

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 102
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->serviceStartTimeUs:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 103
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->serviceStartTimeLinkId:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 104
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->meanDataRateKbps:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 105
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->burstSizeOctets:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 106
    iget-char v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->msduLifetimeMs:C

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 107
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->msduDeliveryInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/MsduDeliveryInfo;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 108
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 109
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 110
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 111
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
