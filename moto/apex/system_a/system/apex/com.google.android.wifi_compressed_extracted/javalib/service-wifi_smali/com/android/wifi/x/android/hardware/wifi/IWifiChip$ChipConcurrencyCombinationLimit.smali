.class public Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;
.super Ljava/lang/Object;
.source "IWifiChip.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public maxIfaces:I

.field public types:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 3989
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 3983
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 3986
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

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

    .line 4014
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 4015
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_46

    .line 4018
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_44

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 4026
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 4024
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 4019
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;->types:[I

    .line 4020
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_44

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 4024
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 4021
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I
    :try_end_3c
    .catchall {:try_start_36 .. :try_end_3c} :catchall_44

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_40

    goto :goto_18

    .line 4024
    :cond_40
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_44
    move-exception p0

    goto :goto_4e

    .line 4017
    :cond_46
    :try_start_46
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4e
    .catchall {:try_start_46 .. :try_end_4e} :catchall_44

    :goto_4e
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_55

    .line 4024
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_55
    add-int/2addr v0, v1

    .line 4026
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 4027
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 4003
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 4004
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4005
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;->types:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 4006
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4007
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 4008
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 4009
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4010
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
