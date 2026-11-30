.class public Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;
.super Ljava/lang/Object;
.source "NanPairingRequest.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public enablePairingCache:Z

.field public pairingIdentityKey:[B

.field public peerDiscMacAddr:[B

.field public peerId:I

.field public requestType:I

.field public securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 44
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->peerId:I

    .line 32
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->enablePairingCache:Z

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 108
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 110
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 111
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 115
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 116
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

    .line 102
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 103
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->describeContents(Ljava/lang/Object;)I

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

    .line 74
    const-class v0, [B

    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_ca

    .line 78
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_c8

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_23

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_1f

    :goto_1a
    add-int/2addr v1, v2

    .line 96
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 94
    :cond_1f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 79
    :cond_23
    :try_start_23
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->peerId:I

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_2d
    .catchall {:try_start_23 .. :try_end_2d} :catchall_c8

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_38

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_34

    goto :goto_1a

    .line 94
    :cond_34
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_38
    const/4 v3, 0x6

    .line 81
    :try_start_39
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->peerDiscMacAddr:[B

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_49
    .catchall {:try_start_39 .. :try_end_49} :catchall_c8

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_54

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_50

    goto :goto_1a

    .line 94
    :cond_50
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 83
    :cond_54
    :try_start_54
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->requestType:I

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_5e
    .catchall {:try_start_54 .. :try_end_5e} :catchall_c8

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_69

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_65

    goto :goto_1a

    .line 94
    :cond_65
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 85
    :cond_69
    :try_start_69
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->enablePairingCache:Z

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_73
    .catchall {:try_start_69 .. :try_end_73} :catchall_c8

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_7e

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_7a

    goto :goto_1a

    .line 94
    :cond_7a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_7e
    const/16 v3, 0x10

    .line 87
    :try_start_80
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->pairingIdentityKey:[B

    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_90
    .catchall {:try_start_80 .. :try_end_90} :catchall_c8

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_9b

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_97

    goto :goto_1a

    .line 94
    :cond_97
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 89
    :cond_9b
    :try_start_9b
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_a9
    .catchall {:try_start_9b .. :try_end_a9} :catchall_c8

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_b5

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_b1

    goto/16 :goto_1a

    .line 94
    :cond_b1
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 91
    :cond_b5
    :try_start_b5
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;
    :try_end_bf
    .catchall {:try_start_b5 .. :try_end_bf} :catchall_c8

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_c4

    goto/16 :goto_1a

    .line 94
    :cond_c4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_c8
    move-exception p0

    goto :goto_d2

    .line 77
    :cond_ca
    :try_start_ca
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v0, "Parcelable too small"

    invoke-direct {p0, v0}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_d2
    .catchall {:try_start_ca .. :try_end_d2} :catchall_c8

    :goto_d2
    sub-int/2addr v4, v2

    if-le v1, v4, :cond_d9

    .line 94
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_d9
    add-int/2addr v1, v2

    .line 96
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 97
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 59
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 60
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->peerId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 61
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->peerDiscMacAddr:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 62
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->requestType:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 63
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->enablePairingCache:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 64
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->pairingIdentityKey:[B

    const/16 v2, 0x10

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 65
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 66
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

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
