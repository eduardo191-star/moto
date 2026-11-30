.class public Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;
.super Ljava/lang/Object;
.source "StaPeerInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public chanUtil:C

.field public rateStats:[Lcom/android/wifi/x/android/hardware/wifi/StaRateStat;

.field public staCount:C


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 28
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->staCount:C

    .line 23
    iput-char v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->chanUtil:C

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 79
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 81
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 82
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 86
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 87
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

    .line 74
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->rateStats:[Lcom/android/wifi/x/android/hardware/wifi/StaRateStat;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->describeContents(Ljava/lang/Object;)I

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

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_61

    .line 58
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_5f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 68
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 66
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 59
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v2, v2

    iput-char v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->staCount:C

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2c
    .catchall {:try_start_21 .. :try_end_2c} :catchall_5f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_37

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_33

    goto :goto_18

    .line 66
    :cond_33
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 61
    :cond_37
    :try_start_37
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-char v2, v2

    iput-char v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->chanUtil:C

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_42
    .catchall {:try_start_37 .. :try_end_42} :catchall_5f

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4d

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_49

    goto :goto_18

    .line 66
    :cond_49
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 63
    :cond_4d
    :try_start_4d
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/StaRateStat;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/StaRateStat;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->rateStats:[Lcom/android/wifi/x/android/hardware/wifi/StaRateStat;
    :try_end_57
    .catchall {:try_start_4d .. :try_end_57} :catchall_5f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5b

    goto :goto_18

    .line 66
    :cond_5b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_5f
    move-exception p0

    goto :goto_69

    .line 57
    :cond_61
    :try_start_61
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_69
    .catchall {:try_start_61 .. :try_end_69} :catchall_5f

    :goto_69
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_70

    .line 66
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_70
    add-int/2addr v0, v1

    .line 68
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 69
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 42
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 43
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 44
    iget-char v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->staCount:C

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 45
    iget-char v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->chanUtil:C

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 46
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaPeerInfo;->rateStats:[Lcom/android/wifi/x/android/hardware/wifi/StaRateStat;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 48
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 49
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 50
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
