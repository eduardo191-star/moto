.class public final Landroid/ranging/uwb/DlTdoaRangingParams;
.super Ljava/lang/Object;
.source "DlTdoaRangingParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

.field private final mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

.field private final mRangingIntervalMs:I

.field private final mRangingRoundIndexes:[B

.field private final mSessionId:I

.field private final mSessionKeyInfo:[B

.field private final mSlotDuration:I

.field private final mSlotsPerRangingRound:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 96
    new-instance v0, Landroid/ranging/uwb/DlTdoaRangingParams$1;

    invoke-direct {v0}, Landroid/ranging/uwb/DlTdoaRangingParams$1;-><init>()V

    sput-object v0, Landroid/ranging/uwb/DlTdoaRangingParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    .line 85
    const-class v0, Landroid/ranging/uwb/UwbAddress;

    .line 86
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/uwb/UwbAddress;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/uwb/UwbAddress;

    .line 85
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroid/ranging/uwb/UwbAddress;

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    .line 88
    const-class v0, Landroid/ranging/uwb/UwbComplexChannel;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/uwb/UwbComplexChannel;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/uwb/UwbComplexChannel;

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p1

    iput-object p1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/uwb/DlTdoaRangingParams-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/uwb/DlTdoaRangingParams;-><init>(Landroid/os/Parcel;)V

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

    .line 415
    :cond_4
    instance-of v1, p1, Landroid/ranging/uwb/DlTdoaRangingParams;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 416
    :cond_a
    check-cast p1, Landroid/ranging/uwb/DlTdoaRangingParams;

    .line 417
    iget v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    iget v3, p1, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    if-ne v1, v3, :cond_4d

    iget v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    iget v3, p1, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    if-ne v1, v3, :cond_4d

    iget v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    iget v3, p1, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    if-ne v1, v3, :cond_4d

    iget v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    iget v3, p1, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    if-ne v1, v3, :cond_4d

    iget-object v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    iget-object v3, p1, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    .line 421
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    iget-object v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    iget-object v3, p1, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    .line 422
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_4d

    iget-object v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    iget-object v3, p1, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    .line 423
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    iget-object p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    iget-object p1, p1, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    .line 424
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_4d

    return v0

    :cond_4d
    return v2
.end method

.method public getComplexChannel()Landroid/ranging/uwb/UwbComplexChannel;
    .registers 1

    .line 355
    iget-object p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    return-object p0
.end method

.method public getDeviceAddress()Landroid/ranging/uwb/UwbAddress;
    .registers 1

    .line 334
    iget-object p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    return-object p0
.end method

.method public getRangingIntervalMillis()I
    .registers 1

    .line 364
    iget p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    return p0
.end method

.method public getRangingRoundIndexes()[B
    .registers 2

    .line 391
    iget-object p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    :cond_6
    array-length v0, p0

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    return-object p0
.end method

.method public getSessionId()I
    .registers 1

    .line 324
    iget p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    return p0
.end method

.method public getSessionKeyInfo()[B
    .registers 2

    .line 344
    iget-object p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    :cond_6
    array-length v0, p0

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    return-object p0
.end method

.method public getSlotDuration()I
    .registers 1

    .line 374
    iget p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    return p0
.end method

.method public getSlotsPerRangingRound()I
    .registers 1

    .line 383
    iget p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    return p0
.end method

.method public hashCode()I
    .registers 8

    .line 429
    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    iget-object v3, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    .line 430
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 429
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 431
    iget-object v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 432
    iget-object p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 438
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DlTdoaRangingParams{mSessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mDeviceAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSessionKeyInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    .line 441
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mComplexChannel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingIntervalMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mSlotDuration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mSlotsPerRangingRound="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingRoundIndexes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    .line 446
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 402
    iget v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 403
    iget-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 404
    iget-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSessionKeyInfo:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 405
    iget-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 406
    iget p2, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingIntervalMs:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 407
    iget p2, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotDuration:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 408
    iget p2, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mSlotsPerRangingRound:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 409
    iget-object p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams;->mRangingRoundIndexes:[B

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeByteArray([B)V

    return-void
.end method
