.class public Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;
.super Ljava/lang/Object;
.source "StaLinkLayerRadioStats.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public channelStats:[Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;

.field public onTimeInMs:I

.field public onTimeInMsForBgScan:I

.field public onTimeInMsForHs20Scan:I

.field public onTimeInMsForNanScan:I

.field public onTimeInMsForPnoScan:I

.field public onTimeInMsForRoamScan:I

.field public onTimeInMsForScan:I

.field public radioId:I

.field public rxTimeInMs:I

.field public txTimeInMs:I

.field public txTimeInMsPerLevel:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 46
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMs:I

    .line 15
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->txTimeInMs:I

    .line 19
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->rxTimeInMs:I

    .line 21
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForScan:I

    .line 23
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    .line 25
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    .line 27
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    .line 29
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    .line 34
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    .line 43
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->radioId:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 124
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 126
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 127
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 131
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 132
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

    .line 119
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->channelStats:[Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->describeContents(Ljava/lang/Object;)I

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

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_123

    .line 85
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_121

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 113
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 111
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 86
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMs:I

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_121

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 111
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 88
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->txTimeInMs:I

    .line 89
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_121

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 111
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 90
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->txTimeInMsPerLevel:[I

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_121

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 111
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 92
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->rxTimeInMs:I

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_121

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 111
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 94
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForScan:I

    .line 95
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_121

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 111
    :cond_86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 96
    :cond_8a
    :try_start_8a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    .line 97
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_94
    .catchall {:try_start_8a .. :try_end_94} :catchall_121

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a0

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9c

    goto/16 :goto_18

    .line 111
    :cond_9c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 98
    :cond_a0
    :try_start_a0
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    .line 99
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_aa
    .catchall {:try_start_a0 .. :try_end_aa} :catchall_121

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b2

    goto/16 :goto_18

    .line 111
    :cond_b2
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 100
    :cond_b6
    :try_start_b6
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    .line 101
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c0
    .catchall {:try_start_b6 .. :try_end_c0} :catchall_121

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_cc

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_c8

    goto/16 :goto_18

    .line 111
    :cond_c8
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 102
    :cond_cc
    :try_start_cc
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    .line 103
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d6
    .catchall {:try_start_cc .. :try_end_d6} :catchall_121

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_e2

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_de

    goto/16 :goto_18

    .line 111
    :cond_de
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 104
    :cond_e2
    :try_start_e2
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    .line 105
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_ec
    .catchall {:try_start_e2 .. :try_end_ec} :catchall_121

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_f8

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_f4

    goto/16 :goto_18

    .line 111
    :cond_f4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 106
    :cond_f8
    :try_start_f8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->channelStats:[Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;

    .line 107
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_106
    .catchall {:try_start_f8 .. :try_end_106} :catchall_121

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_112

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_10e

    goto/16 :goto_18

    .line 111
    :cond_10e
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 108
    :cond_112
    :try_start_112
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->radioId:I
    :try_end_118
    .catchall {:try_start_112 .. :try_end_118} :catchall_121

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_11d

    goto/16 :goto_18

    .line 111
    :cond_11d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_121
    move-exception p0

    goto :goto_12b

    .line 84
    :cond_123
    :try_start_123
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_12b
    .catchall {:try_start_123 .. :try_end_12b} :catchall_121

    :goto_12b
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_132

    .line 111
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_132
    add-int/2addr v0, v1

    .line 113
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 114
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 61
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 62
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMs:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 63
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->txTimeInMs:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 64
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->txTimeInMsPerLevel:[I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 65
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->rxTimeInMs:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 66
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForScan:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 67
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 68
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 69
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 70
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 71
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 72
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->channelStats:[Lcom/android/wifi/x/android/hardware/wifi/WifiChannelStats;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 73
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->radioId:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 75
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 76
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 77
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
