.class public Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;
.super Ljava/lang/Object;
.source "NanPairingConfirmInd.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public enablePairingCache:Z

.field public npksa:Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;

.field public pairingInstanceId:I

.field public pairingSuccess:Z

.field public requestType:I

.field public status:Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 36
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->pairingInstanceId:I

    .line 20
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->pairingSuccess:Z

    .line 26
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->enablePairingCache:Z

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 101
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 103
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 104
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 108
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 109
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

    .line 94
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 95
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->npksa:Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 96
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->describeContents(Ljava/lang/Object;)I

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

    .line 66
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_bd

    .line 70
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_bb

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 88
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 86
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 71
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->pairingInstanceId:I

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_bb

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 86
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 73
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->pairingSuccess:Z

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_bb

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 86
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 75
    :cond_4b
    :try_start_4b
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_59
    .catchall {:try_start_4b .. :try_end_59} :catchall_bb

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_64

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_60

    goto :goto_18

    .line 86
    :cond_60
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 77
    :cond_64
    :try_start_64
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->requestType:I

    .line 78
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6e
    .catchall {:try_start_64 .. :try_end_6e} :catchall_bb

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_79

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_75

    goto :goto_18

    .line 86
    :cond_75
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 79
    :cond_79
    :try_start_79
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->enablePairingCache:Z

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_83
    .catchall {:try_start_79 .. :try_end_83} :catchall_bb

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_8a

    goto :goto_18

    .line 86
    :cond_8a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 81
    :cond_8e
    :try_start_8e
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->npksa:Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_9c
    .catchall {:try_start_8e .. :try_end_9c} :catchall_bb

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a8

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_a4

    goto/16 :goto_18

    .line 86
    :cond_a4
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 83
    :cond_a8
    :try_start_a8
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;
    :try_end_b2
    .catchall {:try_start_a8 .. :try_end_b2} :catchall_bb

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b7

    goto/16 :goto_18

    .line 86
    :cond_b7
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_bb
    move-exception p0

    goto :goto_c5

    .line 69
    :cond_bd
    :try_start_bd
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_c5
    .catchall {:try_start_bd .. :try_end_c5} :catchall_bb

    :goto_c5
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_cc

    .line 86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_cc
    add-int/2addr v0, v1

    .line 88
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 89
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 51
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->pairingInstanceId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 53
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->pairingSuccess:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 54
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/NanStatus;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 55
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->requestType:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 56
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->enablePairingCache:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 57
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->npksa:Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 58
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 60
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 61
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 62
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
