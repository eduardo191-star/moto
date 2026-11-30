.class public final Landroid/ranging/ble/cs/BleCsRangingParams;
.super Ljava/lang/Object;
.source "BleCsRangingParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mLocationType:I

.field private final mPeerBluetoothAddress:Ljava/lang/String;

.field private final mRangingUpdateRate:I

.field private final mSecurityLevel:I

.field private final mSightType:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 127
    new-instance v0, Landroid/ranging/ble/cs/BleCsRangingParams$1;

    invoke-direct {v0}, Landroid/ranging/ble/cs/BleCsRangingParams$1;-><init>()V

    sput-object v0, Landroid/ranging/ble/cs/BleCsRangingParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mPeerBluetoothAddress:Ljava/lang/String;

    .line 111
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mRangingUpdateRate:I

    .line 112
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mSightType:I

    .line 113
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mLocationType:I

    .line 114
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mSecurityLevel:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/ble/cs/BleCsRangingParams-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/ble/cs/BleCsRangingParams;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/ble/cs/BleCsRangingParams$Builder;)V
    .registers 3

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    invoke-static {p1}, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->-$$Nest$fgetmPeerBluetoothAddress(Landroid/ranging/ble/cs/BleCsRangingParams$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mPeerBluetoothAddress:Ljava/lang/String;

    .line 103
    invoke-static {p1}, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->-$$Nest$fgetmRangingUpdateRate(Landroid/ranging/ble/cs/BleCsRangingParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mRangingUpdateRate:I

    .line 104
    invoke-static {p1}, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->-$$Nest$fgetmSightType(Landroid/ranging/ble/cs/BleCsRangingParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mSightType:I

    .line 105
    invoke-static {p1}, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->-$$Nest$fgetmLocationType(Landroid/ranging/ble/cs/BleCsRangingParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mLocationType:I

    .line 106
    invoke-static {p1}, Landroid/ranging/ble/cs/BleCsRangingParams$Builder;->-$$Nest$fgetmSecurityLevel(Landroid/ranging/ble/cs/BleCsRangingParams$Builder;)I

    move-result p1

    iput p1, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mSecurityLevel:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/ble/cs/BleCsRangingParams$Builder;Landroid/ranging/ble/cs/BleCsRangingParams-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/ble/cs/BleCsRangingParams;-><init>(Landroid/ranging/ble/cs/BleCsRangingParams$Builder;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 301
    :cond_4
    instance-of v1, p1, Landroid/ranging/ble/cs/BleCsRangingParams;

    const/4 v2, 0x0

    if-eqz v1, :cond_2e

    check-cast p1, Landroid/ranging/ble/cs/BleCsRangingParams;

    .line 302
    iget v1, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mRangingUpdateRate:I

    iget v3, p1, Landroid/ranging/ble/cs/BleCsRangingParams;->mRangingUpdateRate:I

    if-ne v1, v3, :cond_2e

    iget v1, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mSightType:I

    iget v3, p1, Landroid/ranging/ble/cs/BleCsRangingParams;->mSightType:I

    if-ne v1, v3, :cond_2e

    iget v1, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mLocationType:I

    iget v3, p1, Landroid/ranging/ble/cs/BleCsRangingParams;->mLocationType:I

    if-ne v1, v3, :cond_2e

    iget v1, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mSecurityLevel:I

    iget v3, p1, Landroid/ranging/ble/cs/BleCsRangingParams;->mSecurityLevel:I

    if-ne v1, v3, :cond_2e

    iget-object p0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mPeerBluetoothAddress:Ljava/lang/String;

    iget-object p1, p1, Landroid/ranging/ble/cs/BleCsRangingParams;->mPeerBluetoothAddress:Ljava/lang/String;

    .line 304
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2e

    return v0

    :cond_2e
    return v2
.end method

.method public getLocationType()I
    .registers 1

    .line 177
    iget p0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mLocationType:I

    return p0
.end method

.method public getPeerBluetoothAddress()Ljava/lang/String;
    .registers 1

    .line 147
    iget-object p0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mPeerBluetoothAddress:Ljava/lang/String;

    return-object p0
.end method

.method public getRangingUpdateRate()I
    .registers 1

    .line 157
    iget p0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mRangingUpdateRate:I

    return p0
.end method

.method public getSecurityLevel()I
    .registers 1

    .line 187
    iget p0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mSecurityLevel:I

    return p0
.end method

.method public getSightType()I
    .registers 1

    .line 167
    iget p0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mSightType:I

    return p0
.end method

.method public hashCode()I
    .registers 5

    .line 312
    iget-object v0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mPeerBluetoothAddress:Ljava/lang/String;

    iget v1, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mRangingUpdateRate:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mSightType:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mLocationType:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget p0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mSecurityLevel:I

    .line 313
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 312
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 119
    iget-object p2, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mPeerBluetoothAddress:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 120
    iget p2, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mRangingUpdateRate:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 121
    iget p2, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mSightType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 122
    iget p2, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mLocationType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 123
    iget p0, p0, Landroid/ranging/ble/cs/BleCsRangingParams;->mSecurityLevel:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
