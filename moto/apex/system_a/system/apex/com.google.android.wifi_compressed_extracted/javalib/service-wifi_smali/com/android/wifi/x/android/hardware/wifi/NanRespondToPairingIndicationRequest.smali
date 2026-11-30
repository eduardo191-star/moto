.class public Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;
.super Ljava/lang/Object;
.source "NanRespondToPairingIndicationRequest.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public acceptRequest:Z

.field public enablePairingCache:Z

.field public pairingIdentityKey:[B

.field public pairingInstanceId:I

.field public requestType:I

.field public securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 41
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->acceptRequest:Z

    .line 25
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->pairingInstanceId:I

    .line 29
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->enablePairingCache:Z

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 105
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 107
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 108
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 112
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 113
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

    .line 99
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 100
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->describeContents(Ljava/lang/Object;)I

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

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_c3

    .line 75
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_c1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 93
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 91
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 76
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->acceptRequest:Z

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_c1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 91
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 78
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->pairingInstanceId:I

    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_c1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 91
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 80
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->requestType:I

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_c1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 91
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 82
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->enablePairingCache:Z

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_c1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 91
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 84
    :cond_75
    :try_start_75
    const-class v2, [B

    const/16 v4, 0x10

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->pairingIdentityKey:[B

    .line 85
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_89
    .catchall {:try_start_75 .. :try_end_89} :catchall_c1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_94

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_90

    goto :goto_18

    .line 91
    :cond_90
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 86
    :cond_94
    :try_start_94
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_a2
    .catchall {:try_start_94 .. :try_end_a2} :catchall_c1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ae

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_aa

    goto/16 :goto_18

    .line 91
    :cond_aa
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 88
    :cond_ae
    :try_start_ae
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;
    :try_end_b8
    .catchall {:try_start_ae .. :try_end_b8} :catchall_c1

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_bd

    goto/16 :goto_18

    .line 91
    :cond_bd
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_c1
    move-exception p0

    goto :goto_cb

    .line 74
    :cond_c3
    :try_start_c3
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_cb
    .catchall {:try_start_c3 .. :try_end_cb} :catchall_c1

    :goto_cb
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_d2

    .line 91
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_d2
    add-int/2addr v0, v1

    .line 93
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 94
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 56
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 57
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->acceptRequest:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 58
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->pairingInstanceId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 59
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->requestType:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 60
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->enablePairingCache:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 61
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->pairingIdentityKey:[B

    const/16 v2, 0x10

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 62
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 63
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToPairingIndicationRequest;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 65
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 66
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 67
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
