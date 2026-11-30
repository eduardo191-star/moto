.class public Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;
.super Ljava/lang/Object;
.source "StaLinkLayerLinkStats.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public avgRssiMgmt:I

.field public beaconRx:I

.field public frequencyMhz:I

.field public linkId:I

.field public peers:[Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;

.field public radioId:I

.field public state:I

.field public timeSliceDutyCycleInPercent:B

.field public wmeBeContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

.field public wmeBePktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

.field public wmeBkContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

.field public wmeBkPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

.field public wmeViContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

.field public wmeViPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

.field public wmeVoContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

.field public wmeVoPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 73
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->linkId:I

    .line 25
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->radioId:I

    .line 27
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->frequencyMhz:I

    .line 29
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->beaconRx:I

    .line 31
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->avgRssiMgmt:I

    .line 46
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->timeSliceDutyCycleInPercent:B

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 171
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 173
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 174
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 178
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 179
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

    .line 158
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBePktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 159
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBkPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 160
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeViPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 161
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeVoPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 162
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBeContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 163
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBkContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 164
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeViContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 165
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeVoContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 166
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->peers:[Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->describeContents(Ljava/lang/Object;)I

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

    .line 112
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 113
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_18f

    .line 116
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_18d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 152
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 150
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 117
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->linkId:I

    .line 118
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_18d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 150
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 119
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->radioId:I

    .line 120
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_18d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 150
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 121
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->frequencyMhz:I

    .line 122
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_18d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 150
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 123
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->beaconRx:I

    .line 124
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_18d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 150
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 125
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->avgRssiMgmt:I

    .line 126
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_18d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 150
    :cond_86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 127
    :cond_8a
    :try_start_8a
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBePktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    .line 128
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4
    :try_end_98
    .catchall {:try_start_8a .. :try_end_98} :catchall_18d

    sub-int/2addr v4, v0

    if-lt v4, v1, :cond_a4

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_a0

    goto/16 :goto_18

    .line 150
    :cond_a0
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 129
    :cond_a4
    :try_start_a4
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBkPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    .line 130
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4
    :try_end_b0
    .catchall {:try_start_a4 .. :try_end_b0} :catchall_18d

    sub-int/2addr v4, v0

    if-lt v4, v1, :cond_bc

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b8

    goto/16 :goto_18

    .line 150
    :cond_b8
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 131
    :cond_bc
    :try_start_bc
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeViPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    .line 132
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4
    :try_end_c8
    .catchall {:try_start_bc .. :try_end_c8} :catchall_18d

    sub-int/2addr v4, v0

    if-lt v4, v1, :cond_d4

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_d0

    goto/16 :goto_18

    .line 150
    :cond_d0
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 133
    :cond_d4
    :try_start_d4
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeVoPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    .line 134
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_e0
    .catchall {:try_start_d4 .. :try_end_e0} :catchall_18d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ec

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_e8

    goto/16 :goto_18

    .line 150
    :cond_e8
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 135
    :cond_ec
    :try_start_ec
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->timeSliceDutyCycleInPercent:B

    .line 136
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_f6
    .catchall {:try_start_ec .. :try_end_f6} :catchall_18d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_102

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_fe

    goto/16 :goto_18

    .line 150
    :cond_fe
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 137
    :cond_102
    :try_start_102
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBeContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    .line 138
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4
    :try_end_110
    .catchall {:try_start_102 .. :try_end_110} :catchall_18d

    sub-int/2addr v4, v0

    if-lt v4, v1, :cond_11c

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_118

    goto/16 :goto_18

    .line 150
    :cond_118
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 139
    :cond_11c
    :try_start_11c
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBkContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    .line 140
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4
    :try_end_128
    .catchall {:try_start_11c .. :try_end_128} :catchall_18d

    sub-int/2addr v4, v0

    if-lt v4, v1, :cond_134

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_130

    goto/16 :goto_18

    .line 150
    :cond_130
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 141
    :cond_134
    :try_start_134
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeViContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    .line 142
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4
    :try_end_140
    .catchall {:try_start_134 .. :try_end_140} :catchall_18d

    sub-int/2addr v4, v0

    if-lt v4, v1, :cond_14c

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_148

    goto/16 :goto_18

    .line 150
    :cond_148
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 143
    :cond_14c
    :try_start_14c
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeVoContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    .line 144
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_158
    .catchall {:try_start_14c .. :try_end_158} :catchall_18d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_164

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_160

    goto/16 :goto_18

    .line 150
    :cond_160
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 145
    :cond_164
    :try_start_164
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->peers:[Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;

    .line 146
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_172
    .catchall {:try_start_164 .. :try_end_172} :catchall_18d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_17e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_17a

    goto/16 :goto_18

    .line 150
    :cond_17a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 147
    :cond_17e
    :try_start_17e
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->state:I
    :try_end_184
    .catchall {:try_start_17e .. :try_end_184} :catchall_18d

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_189

    goto/16 :goto_18

    .line 150
    :cond_189
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_18d
    move-exception p0

    goto :goto_197

    .line 115
    :cond_18f
    :try_start_18f
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_197
    .catchall {:try_start_18f .. :try_end_197} :catchall_18d

    :goto_197
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_19e

    .line 150
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_19e
    add-int/2addr v0, v1

    .line 152
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 153
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 88
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 89
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->linkId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 90
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->radioId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 91
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->frequencyMhz:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 92
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->beaconRx:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 93
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->avgRssiMgmt:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 94
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBePktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 95
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBkPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 96
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeViPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 97
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeVoPktStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfacePacketStats;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 98
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->timeSliceDutyCycleInPercent:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 99
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBeContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 100
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeBkContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 101
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeViContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 102
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->wmeVoContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceContentionTimeStats;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 103
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->peers:[Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 104
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerLinkStats;->state:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 105
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 106
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 107
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 108
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
