.class public Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;
.super Ljava/lang/Object;
.source "IWifiChipEventCallback.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public bandInfo:I

.field public ifaceInfos:[Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;

.field public radioId:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 655
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 630
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 636
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->radioId:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 706
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 708
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 709
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 713
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 714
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

    .line 701
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->ifaceInfos:[Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->describeContents(Ljava/lang/Object;)I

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

    .line 681
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 682
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_5f

    .line 685
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_5d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 695
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 693
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 686
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->radioId:I

    .line 687
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_5d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 693
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 688
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->bandInfo:I

    .line 689
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_5d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 693
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 690
    :cond_4b
    :try_start_4b
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->ifaceInfos:[Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_5d

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_59

    goto :goto_18

    .line 693
    :cond_59
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_5d
    move-exception p0

    goto :goto_67

    .line 684
    :cond_5f
    :try_start_5f
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_67
    .catchall {:try_start_5f .. :try_end_67} :catchall_5d

    :goto_67
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_6e

    .line 693
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_6e
    add-int/2addr v0, v1

    .line 695
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 696
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 669
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 670
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 671
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->radioId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 672
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->bandInfo:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 673
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->ifaceInfos:[Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 674
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 675
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 676
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 677
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
