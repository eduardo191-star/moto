.class public Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;
.super Ljava/lang/Object;
.source "P2pPeerClientJoinedEventParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public clientDeviceAddress:[B

.field public clientInterfaceAddress:[B

.field public clientIpAddress:I

.field public connectionCapabilities:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;

.field public groupInterfaceName:Ljava/lang/String;

.field public keyMgmtMask:I

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 42
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->clientIpAddress:I

    .line 37
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->keyMgmtMask:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 110
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 112
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 113
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 117
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 118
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

    .line 104
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 105
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->connectionCapabilities:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->describeContents(Ljava/lang/Object;)I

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

    .line 74
    const-class v0, [B

    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_be

    .line 78
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_bc

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_23

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_1f

    :goto_1a
    add-int/2addr v1, v2

    .line 98
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 96
    :cond_1f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 79
    :cond_23
    :try_start_23
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->groupInterfaceName:Ljava/lang/String;

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_2d
    .catchall {:try_start_23 .. :try_end_2d} :catchall_bc

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_38

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_34

    goto :goto_1a

    .line 96
    :cond_34
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_38
    const/4 v3, 0x6

    .line 81
    :try_start_39
    filled-new-array {v3}, [I

    move-result-object v5

    invoke-virtual {p1, v0, v5}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    iput-object v5, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->clientInterfaceAddress:[B

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5
    :try_end_49
    .catchall {:try_start_39 .. :try_end_49} :catchall_bc

    sub-int/2addr v5, v1

    if-lt v5, v2, :cond_54

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_50

    goto :goto_1a

    .line 96
    :cond_50
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 83
    :cond_54
    :try_start_54
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->clientDeviceAddress:[B

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_64
    .catchall {:try_start_54 .. :try_end_64} :catchall_bc

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_6f

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_6b

    goto :goto_1a

    .line 96
    :cond_6b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 85
    :cond_6f
    :try_start_6f
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->clientIpAddress:I

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_79
    .catchall {:try_start_6f .. :try_end_79} :catchall_bc

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_84

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_80

    goto :goto_1a

    .line 96
    :cond_80
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 87
    :cond_84
    :try_start_84
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_92
    .catchall {:try_start_84 .. :try_end_92} :catchall_bc

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_9d

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_99

    goto :goto_1a

    .line 96
    :cond_99
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 89
    :cond_9d
    :try_start_9d
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->keyMgmtMask:I

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0
    :try_end_a7
    .catchall {:try_start_9d .. :try_end_a7} :catchall_bc

    sub-int/2addr p0, v1

    if-lt p0, v2, :cond_b3

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_af

    goto/16 :goto_1a

    .line 96
    :cond_af
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_b3
    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_b8

    goto/16 :goto_1a

    :cond_b8
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_bc
    move-exception p0

    goto :goto_c6

    .line 77
    :cond_be
    :try_start_be
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v0, "Parcelable too small"

    invoke-direct {p0, v0}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_c6
    .catchall {:try_start_be .. :try_end_c6} :catchall_bc

    :goto_c6
    sub-int/2addr v4, v2

    if-le v1, v4, :cond_cd

    .line 96
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_cd
    add-int/2addr v1, v2

    .line 98
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 99
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 7

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 57
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 58
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->groupInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 59
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->clientInterfaceAddress:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v3

    invoke-virtual {p1, v1, p2, v3}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 60
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->clientDeviceAddress:[B

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 61
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->clientIpAddress:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 62
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 63
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->keyMgmtMask:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 68
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 69
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 70
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
