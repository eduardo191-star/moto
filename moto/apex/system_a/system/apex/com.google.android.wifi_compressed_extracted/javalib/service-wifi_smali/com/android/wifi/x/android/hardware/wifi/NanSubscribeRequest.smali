.class public Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;
.super Ljava/lang/Object;
.source "NanSubscribeRequest.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

.field public identityKey:[B

.field public intfAddr:[Lcom/android/wifi/x/android/hardware/wifi/MacAddress;

.field public isSsiRequiredForMatch:Z

.field public pairingConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

.field public shouldUseSrf:Z

.field public srfRespondIfInAddressSet:Z

.field public srfType:I

.field public subscribeType:I

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 61
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->srfRespondIfInAddressSet:Z

    .line 36
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->shouldUseSrf:Z

    .line 43
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->isSsiRequiredForMatch:Z

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 136
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 138
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 139
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 143
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 144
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

    .line 128
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 129
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->intfAddr:[Lcom/android/wifi/x/android/hardware/wifi/MacAddress;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 130
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->pairingConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 131
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->describeContents(Ljava/lang/Object;)I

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

    .line 94
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 95
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_10d

    .line 98
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_10b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 122
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 120
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 99
    :cond_21
    :try_start_21
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    .line 100
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_10b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_3a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_36

    goto :goto_18

    .line 120
    :cond_36
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 101
    :cond_3a
    :try_start_3a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->subscribeType:I

    .line 102
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_44
    .catchall {:try_start_3a .. :try_end_44} :catchall_10b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_4b

    goto :goto_18

    .line 120
    :cond_4b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 103
    :cond_4f
    :try_start_4f
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->srfType:I

    .line 104
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_59
    .catchall {:try_start_4f .. :try_end_59} :catchall_10b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_64

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_60

    goto :goto_18

    .line 120
    :cond_60
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 105
    :cond_64
    :try_start_64
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->srfRespondIfInAddressSet:Z

    .line 106
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6e
    .catchall {:try_start_64 .. :try_end_6e} :catchall_10b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_79

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_75

    goto :goto_18

    .line 120
    :cond_75
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 107
    :cond_79
    :try_start_79
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->shouldUseSrf:Z

    .line 108
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_83
    .catchall {:try_start_79 .. :try_end_83} :catchall_10b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_8a

    goto :goto_18

    .line 120
    :cond_8a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 109
    :cond_8e
    :try_start_8e
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->isSsiRequiredForMatch:Z

    .line 110
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_98
    .catchall {:try_start_8e .. :try_end_98} :catchall_10b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a4

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_a0

    goto/16 :goto_18

    .line 120
    :cond_a0
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 111
    :cond_a4
    :try_start_a4
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/MacAddress;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/MacAddress;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->intfAddr:[Lcom/android/wifi/x/android/hardware/wifi/MacAddress;

    .line 112
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_b2
    .catchall {:try_start_a4 .. :try_end_b2} :catchall_10b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_be

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_ba

    goto/16 :goto_18

    .line 120
    :cond_ba
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 113
    :cond_be
    :try_start_be
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->pairingConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

    .line 114
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_cc
    .catchall {:try_start_be .. :try_end_cc} :catchall_10b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_d8

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_d4

    goto/16 :goto_18

    .line 120
    :cond_d4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 115
    :cond_d8
    :try_start_d8
    const-class v2, [B

    const/16 v4, 0x10

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->identityKey:[B

    .line 116
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_ec
    .catchall {:try_start_d8 .. :try_end_ec} :catchall_10b

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_f8

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_f4

    goto/16 :goto_18

    .line 120
    :cond_f4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 117
    :cond_f8
    :try_start_f8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;
    :try_end_102
    .catchall {:try_start_f8 .. :try_end_102} :catchall_10b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_107

    goto/16 :goto_18

    .line 120
    :cond_107
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_10b
    move-exception p0

    goto :goto_115

    .line 97
    :cond_10d
    :try_start_10d
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_115
    .catchall {:try_start_10d .. :try_end_115} :catchall_10b

    :goto_115
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_11c

    .line 120
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_11c
    add-int/2addr v0, v1

    .line 122
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 123
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 76
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 77
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/NanDiscoveryCommonConfig;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 78
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->subscribeType:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 79
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->srfType:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 80
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->srfRespondIfInAddressSet:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 81
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->shouldUseSrf:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 82
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->isSsiRequiredForMatch:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 83
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->intfAddr:[Lcom/android/wifi/x/android/hardware/wifi/MacAddress;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 84
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->pairingConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfig;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 85
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->identityKey:[B

    const/16 v2, 0x10

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 86
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanSubscribeRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 88
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 89
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 90
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
