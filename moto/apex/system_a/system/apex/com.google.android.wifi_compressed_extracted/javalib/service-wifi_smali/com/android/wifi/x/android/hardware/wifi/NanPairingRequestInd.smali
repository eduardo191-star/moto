.class public Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;
.super Ljava/lang/Object;
.source "NanPairingRequestInd.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public discoverySessionId:B

.field public enablePairingCache:Z

.field public pairingInstanceId:I

.field public peerDiscMacAddr:[B

.field public peerId:I

.field public peerNira:Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;

.field public requestType:I

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 48
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->discoverySessionId:B

    .line 27
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->peerId:I

    .line 34
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->pairingInstanceId:I

    .line 38
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->enablePairingCache:Z

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 115
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 117
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 118
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 122
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 123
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

    .line 109
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->peerNira:Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 110
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->describeContents(Ljava/lang/Object;)I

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

    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_d8

    .line 83
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_d6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 103
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 101
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 84
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->discoverySessionId:B

    .line 85
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_d6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 101
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 86
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->peerId:I

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_d6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 101
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 88
    :cond_4b
    :try_start_4b
    const-class v2, [B

    const/4 v4, 0x6

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->peerDiscMacAddr:[B

    .line 89
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_5e
    .catchall {:try_start_4b .. :try_end_5e} :catchall_d6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_69

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_65

    goto :goto_18

    .line 101
    :cond_65
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 90
    :cond_69
    :try_start_69
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->pairingInstanceId:I

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_73
    .catchall {:try_start_69 .. :try_end_73} :catchall_d6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_7e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_7a

    goto :goto_18

    .line 101
    :cond_7a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 92
    :cond_7e
    :try_start_7e
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->requestType:I

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_88
    .catchall {:try_start_7e .. :try_end_88} :catchall_d6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_93

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_8f

    goto :goto_18

    .line 101
    :cond_8f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 94
    :cond_93
    :try_start_93
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->enablePairingCache:Z

    .line 95
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_9d
    .catchall {:try_start_93 .. :try_end_9d} :catchall_d6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a9

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_a5

    goto/16 :goto_18

    .line 101
    :cond_a5
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 96
    :cond_a9
    :try_start_a9
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->peerNira:Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;

    .line 97
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_b7
    .catchall {:try_start_a9 .. :try_end_b7} :catchall_d6

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_c3

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_bf

    goto/16 :goto_18

    .line 101
    :cond_bf
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 98
    :cond_c3
    :try_start_c3
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;
    :try_end_cd
    .catchall {:try_start_c3 .. :try_end_cd} :catchall_d6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_d2

    goto/16 :goto_18

    .line 101
    :cond_d2
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_d6
    move-exception p0

    goto :goto_e0

    .line 82
    :cond_d8
    :try_start_d8
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_e0
    .catchall {:try_start_d8 .. :try_end_e0} :catchall_d6

    :goto_e0
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_e7

    .line 101
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_e7
    add-int/2addr v0, v1

    .line 103
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 104
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 63
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 64
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->discoverySessionId:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 65
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->peerId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 66
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->peerDiscMacAddr:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 67
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->pairingInstanceId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 68
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->requestType:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 69
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->enablePairingCache:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 70
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->peerNira:Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 71
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 73
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 74
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 75
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
