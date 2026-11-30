.class public Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;
.super Ljava/lang/Object;
.source "AfcChannelAllowance.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public availabilityExpireTimeMs:J

.field public availableAfcChannelInfos:[Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;

.field public availableAfcFrequencyInfos:[Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 38
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 35
    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availabilityExpireTimeMs:J

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 90
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 92
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 93
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 97
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 98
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

    .line 84
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availableAfcFrequencyInfos:[Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 85
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availableAfcChannelInfos:[Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->describeContents(Ljava/lang/Object;)I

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
    .registers 8

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_63

    .line 68
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_61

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

    .line 69
    :cond_21
    :try_start_21
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availableAfcFrequencyInfos:[Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;

    .line 70
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_61

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_3a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_36

    goto :goto_18

    .line 76
    :cond_36
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 71
    :cond_3a
    :try_start_3a
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availableAfcChannelInfos:[Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_48
    .catchall {:try_start_3a .. :try_end_48} :catchall_61

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_53

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_4f

    goto :goto_18

    .line 76
    :cond_4f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 73
    :cond_53
    :try_start_53
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availabilityExpireTimeMs:J
    :try_end_59
    .catchall {:try_start_53 .. :try_end_59} :catchall_61

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5d

    goto :goto_18

    .line 76
    :cond_5d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_61
    move-exception p0

    goto :goto_6b

    .line 67
    :cond_63
    :try_start_63
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_6b
    .catchall {:try_start_63 .. :try_end_6b} :catchall_61

    :goto_6b
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_72

    .line 76
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_72
    add-int/2addr v0, v1

    .line 78
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 79
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 53
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 54
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availableAfcFrequencyInfos:[Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcFrequencyInfo;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 55
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availableAfcChannelInfos:[Lcom/android/wifi/x/android/hardware/wifi/AvailableAfcChannelInfo;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 56
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/AfcChannelAllowance;->availabilityExpireTimeMs:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 58
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 59
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 60
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
