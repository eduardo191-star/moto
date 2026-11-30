.class public Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;
.super Ljava/lang/Object;
.source "NanBandSpecificConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public discoveryWindowIntervalVal:B

.field public dwellTimeMs:C

.field public rssiClose:B

.field public rssiCloseProximity:B

.field public rssiMiddle:B

.field public scanPeriodSec:C

.field public validDiscoveryWindowIntervalVal:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 51
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiClose:B

    .line 18
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiMiddle:B

    .line 25
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiCloseProximity:B

    .line 30
    iput-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->dwellTimeMs:C

    .line 35
    iput-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->scanPeriodSec:C

    .line 47
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    .line 48
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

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

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_b3

    .line 85
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_b1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 103
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 101
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 86
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiClose:B

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_b1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 101
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 88
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiMiddle:B

    .line 89
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_b1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 101
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 90
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiCloseProximity:B

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_b1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 101
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 92
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v2, v2

    iput-char v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->dwellTimeMs:C

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6b
    .catchall {:try_start_60 .. :try_end_6b} :catchall_b1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_76

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_72

    goto :goto_18

    .line 101
    :cond_72
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 94
    :cond_76
    :try_start_76
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v2, v2

    iput-char v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->scanPeriodSec:C

    .line 95
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_81
    .catchall {:try_start_76 .. :try_end_81} :catchall_b1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8c

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_88

    goto :goto_18

    .line 101
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 96
    :cond_8c
    :try_start_8c
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    .line 97
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_96
    .catchall {:try_start_8c .. :try_end_96} :catchall_b1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a2

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9e

    goto/16 :goto_18

    .line 101
    :cond_9e
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 98
    :cond_a2
    :try_start_a2
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->discoveryWindowIntervalVal:B
    :try_end_a8
    .catchall {:try_start_a2 .. :try_end_a8} :catchall_b1

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_ad

    goto/16 :goto_18

    .line 101
    :cond_ad
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_b1
    move-exception p0

    goto :goto_bb

    .line 84
    :cond_b3
    :try_start_b3
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_bb
    .catchall {:try_start_b3 .. :try_end_bb} :catchall_b1

    :goto_bb
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_c2

    .line 101
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_c2
    add-int/2addr v0, v1

    .line 103
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 104
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 66
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 67
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiClose:B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 68
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiMiddle:B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 69
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->rssiCloseProximity:B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 70
    iget-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->dwellTimeMs:C

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 71
    iget-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->scanPeriodSec:C

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 72
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->validDiscoveryWindowIntervalVal:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 73
    iget-byte p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->discoveryWindowIntervalVal:B

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeByte(B)V

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 75
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 76
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 77
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
