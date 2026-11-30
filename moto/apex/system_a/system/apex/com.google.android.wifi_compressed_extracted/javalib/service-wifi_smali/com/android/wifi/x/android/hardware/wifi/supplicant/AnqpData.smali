.class public Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;
.super Ljava/lang/Object;
.source "AnqpData.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public anqp3gppCellularNetwork:[B

.field public domainName:[B

.field public ipAddrTypeAvailability:[B

.field public naiRealm:[B

.field public roamingConsortium:[B

.field public venueName:[B

.field public venueUrl:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 26
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_b1

    .line 60
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_af

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 78
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 76
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 61
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->venueName:[B

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_af

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 76
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 63
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->roamingConsortium:[B

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_af

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 76
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 65
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->ipAddrTypeAvailability:[B

    .line 66
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_af

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 76
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 67
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->naiRealm:[B

    .line 68
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_af

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 76
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 69
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->anqp3gppCellularNetwork:[B

    .line 70
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_af

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 76
    :cond_86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 71
    :cond_8a
    :try_start_8a
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->domainName:[B

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_94
    .catchall {:try_start_8a .. :try_end_94} :catchall_af

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a0

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9c

    goto/16 :goto_18

    .line 76
    :cond_9c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 73
    :cond_a0
    :try_start_a0
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->venueUrl:[B
    :try_end_a6
    .catchall {:try_start_a0 .. :try_end_a6} :catchall_af

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_ab

    goto/16 :goto_18

    .line 76
    :cond_ab
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_af
    move-exception p0

    goto :goto_b9

    .line 59
    :cond_b1
    :try_start_b1
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_b9
    .catchall {:try_start_b1 .. :try_end_b9} :catchall_af

    :goto_b9
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_c0

    .line 76
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_c0
    add-int/2addr v0, v1

    .line 78
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 79
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 41
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 42
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->venueName:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 43
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->roamingConsortium:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 44
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->ipAddrTypeAvailability:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 45
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->naiRealm:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 46
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->anqp3gppCellularNetwork:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 47
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->domainName:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 48
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->venueUrl:[B

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 50
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 51
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
