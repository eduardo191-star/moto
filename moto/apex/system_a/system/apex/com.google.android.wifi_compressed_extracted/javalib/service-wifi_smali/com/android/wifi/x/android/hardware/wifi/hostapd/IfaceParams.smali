.class public Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;
.super Ljava/lang/Object;
.source "IfaceParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public channelParams:[Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;

.field public hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;

.field public instanceIdentities:[Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public usesMlo:Z

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 20
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->usesMlo:Z

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 82
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 84
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 85
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 89
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 90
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

    .line 75
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 76
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->channelParams:[Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 77
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->describeContents(Ljava/lang/Object;)I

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
    .registers 6

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_a7

    .line 53
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 69
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 67
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 54
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->name:Ljava/lang/String;

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 67
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 56
    :cond_36
    :try_start_36
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_44
    .catchall {:try_start_36 .. :try_end_44} :catchall_a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_4b

    goto :goto_18

    .line 67
    :cond_4b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 58
    :cond_4f
    :try_start_4f
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->channelParams:[Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_5d
    .catchall {:try_start_4f .. :try_end_5d} :catchall_a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_68

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_64

    goto :goto_18

    .line 67
    :cond_64
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 60
    :cond_68
    :try_start_68
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_76
    .catchall {:try_start_68 .. :try_end_76} :catchall_a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_81

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_7d

    goto :goto_18

    .line 67
    :cond_7d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 62
    :cond_81
    :try_start_81
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->instanceIdentities:[Ljava/lang/String;

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_8b
    .catchall {:try_start_81 .. :try_end_8b} :catchall_a5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_96

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_92

    goto :goto_18

    .line 67
    :cond_92
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 64
    :cond_96
    :try_start_96
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->usesMlo:Z
    :try_end_9c
    .catchall {:try_start_96 .. :try_end_9c} :catchall_a5

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_a1

    goto/16 :goto_18

    .line 67
    :cond_a1
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_a5
    move-exception p0

    goto :goto_af

    .line 52
    :cond_a7
    :try_start_a7
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_af
    .catchall {:try_start_a7 .. :try_end_af} :catchall_a5

    :goto_af
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_b6

    .line 67
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_b6
    add-int/2addr v0, v1

    .line 69
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 70
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 34
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 35
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 36
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->name:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 37
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 38
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->channelParams:[Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 39
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 40
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->instanceIdentities:[Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 41
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->usesMlo:Z

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 42
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 43
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 44
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 45
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
