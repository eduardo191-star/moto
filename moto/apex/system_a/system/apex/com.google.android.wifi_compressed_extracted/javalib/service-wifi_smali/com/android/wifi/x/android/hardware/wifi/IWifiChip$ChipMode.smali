.class public Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;
.super Ljava/lang/Object;
.source "IWifiChip.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public availableCombinations:[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;

.field public id:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 4373
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 4362
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 4365
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;->id:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 4421
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 4423
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 4424
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 4428
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 4429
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

    .line 4416
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;->availableCombinations:[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;->describeContents(Ljava/lang/Object;)I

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

    .line 4398
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 4399
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_4a

    .line 4402
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_48

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 4410
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 4408
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 4403
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;->id:I

    .line 4404
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_48

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 4408
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 4405
    :cond_36
    :try_start_36
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;->availableCombinations:[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_48

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_44

    goto :goto_18

    .line 4408
    :cond_44
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_48
    move-exception p0

    goto :goto_52

    .line 4401
    :cond_4a
    :try_start_4a
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_52
    .catchall {:try_start_4a .. :try_end_52} :catchall_48

    :goto_52
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_59

    .line 4408
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_59
    add-int/2addr v0, v1

    .line 4410
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 4411
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 4387
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 4388
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 4389
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;->id:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 4390
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipMode;->availableCombinations:[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 4391
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 4392
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 4393
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4394
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
