.class public Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;
.super Ljava/lang/Object;
.source "ChannelParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public acsChannelFreqRangesMhz:[Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;

.field public acsShouldExcludeDfs:Z

.field public bandMask:I

.field public channel:I

.field public enableAcs:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 19
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->enableAcs:Z

    .line 15
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->acsShouldExcludeDfs:Z

    .line 16
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->channel:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 76
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 78
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 79
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 83
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 84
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

    .line 71
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->acsChannelFreqRangesMhz:[Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->describeContents(Ljava/lang/Object;)I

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

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_89

    .line 51
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_87

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 65
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 63
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 52
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->bandMask:I

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_87

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 63
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 54
    :cond_36
    :try_start_36
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->acsChannelFreqRangesMhz:[Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_44
    .catchall {:try_start_36 .. :try_end_44} :catchall_87

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_4b

    goto :goto_18

    .line 63
    :cond_4b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 56
    :cond_4f
    :try_start_4f
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->enableAcs:Z

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_59
    .catchall {:try_start_4f .. :try_end_59} :catchall_87

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_64

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_60

    goto :goto_18

    .line 63
    :cond_60
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 58
    :cond_64
    :try_start_64
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->acsShouldExcludeDfs:Z

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6e
    .catchall {:try_start_64 .. :try_end_6e} :catchall_87

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_79

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_75

    goto :goto_18

    .line 63
    :cond_75
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 60
    :cond_79
    :try_start_79
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->channel:I
    :try_end_7f
    .catchall {:try_start_79 .. :try_end_7f} :catchall_87

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_83

    goto :goto_18

    .line 63
    :cond_83
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_87
    move-exception p0

    goto :goto_91

    .line 50
    :cond_89
    :try_start_89
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_91
    .catchall {:try_start_89 .. :try_end_91} :catchall_87

    :goto_91
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_98

    .line 63
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_98
    add-int/2addr v0, v1

    .line 65
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 66
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 33
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 34
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 35
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->bandMask:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 36
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->acsChannelFreqRangesMhz:[Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 37
    iget-boolean p2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->enableAcs:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 38
    iget-boolean p2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->acsShouldExcludeDfs:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 39
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->channel:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 41
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 42
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 43
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
