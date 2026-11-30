.class public Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;
.super Ljava/lang/Object;
.source "UsdServiceDiscoveryInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public isFsd:Z

.field public matchFilter:[B

.field public ownId:I

.field public peerDevIk:Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

.field public peerId:I

.field public peerMacAddress:[B

.field public prInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;

.field public protoType:I

.field public serviceSpecificInfo:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 45
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->ownId:I

    .line 16
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->peerId:I

    .line 30
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->isFsd:Z

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 123
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 124
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 3

    .line 117
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->prInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 118
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->peerDevIk:Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->describeContents(Ljava/lang/Object;)I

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
    .registers 7

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_da

    .line 85
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_d8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 111
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 109
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 86
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->ownId:I

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_d8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 109
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 88
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->peerId:I

    .line 89
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_d8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 109
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 90
    :cond_4b
    :try_start_4b
    const-class v2, [B

    const/4 v4, 0x6

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->peerMacAddress:[B

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_5e
    .catchall {:try_start_4b .. :try_end_5e} :catchall_d8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_69

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_65

    goto :goto_18

    .line 109
    :cond_65
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 92
    :cond_69
    :try_start_69
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->matchFilter:[B

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_73
    .catchall {:try_start_69 .. :try_end_73} :catchall_d8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_7e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_7a

    goto :goto_18

    .line 109
    :cond_7a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 94
    :cond_7e
    :try_start_7e
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->protoType:I

    .line 95
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_88
    .catchall {:try_start_7e .. :try_end_88} :catchall_d8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_93

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_8f

    goto :goto_18

    .line 109
    :cond_8f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 96
    :cond_93
    :try_start_93
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->serviceSpecificInfo:[B

    .line 97
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_9d
    .catchall {:try_start_93 .. :try_end_9d} :catchall_d8

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a9

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_a5

    goto/16 :goto_18

    .line 109
    :cond_a5
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 98
    :cond_a9
    :try_start_a9
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->isFsd:Z

    .line 99
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0
    :try_end_b3
    .catchall {:try_start_a9 .. :try_end_b3} :catchall_d8

    sub-int/2addr p0, v0

    if-lt p0, v1, :cond_bf

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_bb

    goto/16 :goto_18

    .line 109
    :cond_bb
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 103
    :cond_bf
    :try_start_bf
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0
    :try_end_c3
    .catchall {:try_start_bf .. :try_end_c3} :catchall_d8

    sub-int/2addr p0, v0

    if-lt p0, v1, :cond_cf

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_cb

    goto/16 :goto_18

    .line 109
    :cond_cb
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_cf
    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_d4

    goto/16 :goto_18

    :cond_d4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_d8
    move-exception p0

    goto :goto_e2

    .line 84
    :cond_da
    :try_start_da
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_e2
    .catchall {:try_start_da .. :try_end_e2} :catchall_d8

    :goto_e2
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_e9

    .line 109
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_e9
    add-int/2addr v0, v1

    .line 111
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 112
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 60
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 61
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->ownId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 62
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->peerId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 63
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->peerMacAddress:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 64
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->matchFilter:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 65
    iget p2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->protoType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 66
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->serviceSpecificInfo:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 67
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->isFsd:Z

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 75
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 76
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 77
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
