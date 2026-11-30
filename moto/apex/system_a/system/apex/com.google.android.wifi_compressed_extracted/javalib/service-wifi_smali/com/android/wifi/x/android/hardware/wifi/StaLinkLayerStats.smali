.class public Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;
.super Ljava/lang/Object;
.source "StaLinkLayerStats.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public iface:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceStats;

.field public radios:[Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;

.field public timeStampInMs:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 22
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 19
    iput-wide v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->timeStampInMs:J

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 74
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 76
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 77
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 81
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 82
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

    .line 68
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->iface:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceStats;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 69
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->radios:[Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->describeContents(Ljava/lang/Object;)I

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

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_63

    .line 52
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

    .line 62
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 60
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 53
    :cond_21
    :try_start_21
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceStats;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceStats;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->iface:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceStats;

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_61

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_3a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_36

    goto :goto_18

    .line 60
    :cond_36
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 55
    :cond_3a
    :try_start_3a
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->radios:[Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_48
    .catchall {:try_start_3a .. :try_end_48} :catchall_61

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_53

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_4f

    goto :goto_18

    .line 60
    :cond_4f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 57
    :cond_53
    :try_start_53
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->timeStampInMs:J
    :try_end_59
    .catchall {:try_start_53 .. :try_end_59} :catchall_61

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5d

    goto :goto_18

    .line 60
    :cond_5d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_61
    move-exception p0

    goto :goto_6b

    .line 51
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

    .line 60
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_72
    add-int/2addr v0, v1

    .line 62
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 63
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 36
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 37
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 38
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->iface:Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerIfaceStats;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 39
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->radios:[Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerRadioStats;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 40
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/StaLinkLayerStats;->timeStampInMs:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 42
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 43
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 44
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
