.class public final Landroid/ranging/uwb/UwbRangingParams;
.super Ljava/lang/Object;
.source "UwbRangingParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

.field private final mConfigId:I

.field private final mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

.field private final mPeerAddress:Landroid/ranging/uwb/UwbAddress;

.field private final mRangingUpdateRate:I

.field private final mSessionId:I

.field private final mSessionKeyInfo:[B

.field private final mSlotDurationMillis:I

.field private final mSubSessionId:I

.field private final mSubSessionKeyInfo:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 62
    new-instance v0, Landroid/ranging/uwb/UwbRangingParams$1;

    invoke-direct {v0}, Landroid/ranging/uwb/UwbRangingParams$1;-><init>()V

    sput-object v0, Landroid/ranging/uwb/UwbRangingParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSessionId:I

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionId:I

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mConfigId:I

    .line 52
    const-class v0, Landroid/ranging/uwb/UwbAddress;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/ranging/uwb/UwbAddress;

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readBlob()[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSessionKeyInfo:[B

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->readBlob()[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionKeyInfo:[B

    .line 55
    const-class v0, Landroid/ranging/uwb/UwbComplexChannel;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/ranging/uwb/UwbComplexChannel;

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mRangingUpdateRate:I

    .line 57
    const-class v0, Landroid/ranging/uwb/UwbAddress;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/ranging/uwb/UwbAddress;

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mPeerAddress:Landroid/ranging/uwb/UwbAddress;

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Landroid/ranging/uwb/UwbRangingParams;->mSlotDurationMillis:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/uwb/UwbRangingParams-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/uwb/UwbRangingParams;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/uwb/UwbRangingParams$Builder;)V
    .registers 3

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 177
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingParams$Builder;->-$$Nest$fgetmSessionId(Landroid/ranging/uwb/UwbRangingParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSessionId:I

    .line 178
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingParams$Builder;->-$$Nest$fgetmSubSessionId(Landroid/ranging/uwb/UwbRangingParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionId:I

    .line 179
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingParams$Builder;->-$$Nest$fgetmConfigId(Landroid/ranging/uwb/UwbRangingParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mConfigId:I

    .line 180
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingParams$Builder;->-$$Nest$fgetmDeviceAddress(Landroid/ranging/uwb/UwbRangingParams$Builder;)Landroid/ranging/uwb/UwbAddress;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    .line 181
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingParams$Builder;->-$$Nest$fgetmSessionKeyInfo(Landroid/ranging/uwb/UwbRangingParams$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSessionKeyInfo:[B

    .line 182
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingParams$Builder;->-$$Nest$fgetmSubSessionKeyInfo(Landroid/ranging/uwb/UwbRangingParams$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionKeyInfo:[B

    .line 183
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingParams$Builder;->-$$Nest$fgetmComplexChannel(Landroid/ranging/uwb/UwbRangingParams$Builder;)Landroid/ranging/uwb/UwbComplexChannel;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    .line 184
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingParams$Builder;->-$$Nest$fgetmPeerAddress(Landroid/ranging/uwb/UwbRangingParams$Builder;)Landroid/ranging/uwb/UwbAddress;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mPeerAddress:Landroid/ranging/uwb/UwbAddress;

    .line 185
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingParams$Builder;->-$$Nest$fgetmRangingUpdateRate(Landroid/ranging/uwb/UwbRangingParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mRangingUpdateRate:I

    .line 186
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingParams$Builder;->-$$Nest$fgetmSlotDuration(Landroid/ranging/uwb/UwbRangingParams$Builder;)I

    move-result p1

    iput p1, p0, Landroid/ranging/uwb/UwbRangingParams;->mSlotDurationMillis:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/uwb/UwbRangingParams$Builder;Landroid/ranging/uwb/UwbRangingParams-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/uwb/UwbRangingParams;-><init>(Landroid/ranging/uwb/UwbRangingParams$Builder;)V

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

    .line 457
    :cond_4
    instance-of v1, p1, Landroid/ranging/uwb/UwbRangingParams;

    const/4 v2, 0x0

    if-eqz v1, :cond_5c

    check-cast p1, Landroid/ranging/uwb/UwbRangingParams;

    .line 458
    iget v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mSessionId:I

    iget v3, p1, Landroid/ranging/uwb/UwbRangingParams;->mSessionId:I

    if-ne v1, v3, :cond_5c

    iget v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionId:I

    iget v3, p1, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionId:I

    if-ne v1, v3, :cond_5c

    iget v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mConfigId:I

    iget v3, p1, Landroid/ranging/uwb/UwbRangingParams;->mConfigId:I

    if-ne v1, v3, :cond_5c

    iget v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mRangingUpdateRate:I

    iget v3, p1, Landroid/ranging/uwb/UwbRangingParams;->mRangingUpdateRate:I

    if-ne v1, v3, :cond_5c

    iget v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mSlotDurationMillis:I

    iget v3, p1, Landroid/ranging/uwb/UwbRangingParams;->mSlotDurationMillis:I

    if-ne v1, v3, :cond_5c

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    iget-object v3, p1, Landroid/ranging/uwb/UwbRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    .line 460
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5c

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mSessionKeyInfo:[B

    iget-object v3, p1, Landroid/ranging/uwb/UwbRangingParams;->mSessionKeyInfo:[B

    .line 461
    invoke-static {v1, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5c

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionKeyInfo:[B

    iget-object v3, p1, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionKeyInfo:[B

    .line 462
    invoke-static {v1, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5c

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    iget-object v3, p1, Landroid/ranging/uwb/UwbRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    .line 463
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5c

    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingParams;->mPeerAddress:Landroid/ranging/uwb/UwbAddress;

    iget-object p1, p1, Landroid/ranging/uwb/UwbRangingParams;->mPeerAddress:Landroid/ranging/uwb/UwbAddress;

    .line 464
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5c

    return v0

    :cond_5c
    return v2
.end method

.method public getComplexChannel()Landroid/ranging/uwb/UwbComplexChannel;
    .registers 1

    .line 256
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    return-object p0
.end method

.method public getConfigId()I
    .registers 1

    .line 214
    iget p0, p0, Landroid/ranging/uwb/UwbRangingParams;->mConfigId:I

    return p0
.end method

.method public getDeviceAddress()Landroid/ranging/uwb/UwbAddress;
    .registers 1

    .line 224
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    return-object p0
.end method

.method public getPeerAddress()Landroid/ranging/uwb/UwbAddress;
    .registers 1

    .line 266
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingParams;->mPeerAddress:Landroid/ranging/uwb/UwbAddress;

    return-object p0
.end method

.method public getRangingUpdateRate()I
    .registers 1

    .line 276
    iget p0, p0, Landroid/ranging/uwb/UwbRangingParams;->mRangingUpdateRate:I

    return p0
.end method

.method public getSessionId()I
    .registers 1

    .line 195
    iget p0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSessionId:I

    return p0
.end method

.method public getSessionKeyInfo()[B
    .registers 2

    .line 234
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSessionKeyInfo:[B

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

    .line 286
    iget p0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSlotDurationMillis:I

    return p0
.end method

.method public getSubSessionId()I
    .registers 1

    .line 204
    iget p0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionId:I

    return p0
.end method

.method public getSubSessionKeyInfo()[B
    .registers 2

    .line 245
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionKeyInfo:[B

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    :cond_6
    array-length v0, p0

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 12

    .line 472
    iget v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSessionId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mConfigId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Landroid/ranging/uwb/UwbRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    iget-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSessionKeyInfo:[B

    .line 473
    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionKeyInfo:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, p0, Landroid/ranging/uwb/UwbRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    iget-object v8, p0, Landroid/ranging/uwb/UwbRangingParams;->mPeerAddress:Landroid/ranging/uwb/UwbAddress;

    iget v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mRangingUpdateRate:I

    .line 475
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget p0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSlotDurationMillis:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array/range {v1 .. v10}, [Ljava/lang/Object;

    move-result-object p0

    .line 472
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public peerIgnoringEquals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 499
    :cond_4
    instance-of v1, p1, Landroid/ranging/uwb/UwbRangingParams;

    const/4 v2, 0x0

    if-eqz v1, :cond_76

    check-cast p1, Landroid/ranging/uwb/UwbRangingParams;

    .line 501
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getSessionId()I

    move-result v1

    invoke-virtual {p1}, Landroid/ranging/uwb/UwbRangingParams;->getSessionId()I

    move-result v3

    if-ne v1, v3, :cond_76

    .line 502
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getSubSessionId()I

    move-result v1

    invoke-virtual {p1}, Landroid/ranging/uwb/UwbRangingParams;->getSubSessionId()I

    move-result v3

    if-ne v1, v3, :cond_76

    .line 503
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getConfigId()I

    move-result v1

    invoke-virtual {p1}, Landroid/ranging/uwb/UwbRangingParams;->getConfigId()I

    move-result v3

    if-ne v1, v3, :cond_76

    .line 504
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getDeviceAddress()Landroid/ranging/uwb/UwbAddress;

    move-result-object v1

    invoke-virtual {p1}, Landroid/ranging/uwb/UwbRangingParams;->getDeviceAddress()Landroid/ranging/uwb/UwbAddress;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/ranging/uwb/UwbAddress;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_76

    .line 505
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getSessionKeyInfo()[B

    move-result-object v1

    invoke-virtual {p1}, Landroid/ranging/uwb/UwbRangingParams;->getSessionKeyInfo()[B

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_76

    .line 506
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getSubSessionKeyInfo()[B

    move-result-object v1

    invoke-virtual {p1}, Landroid/ranging/uwb/UwbRangingParams;->getSubSessionKeyInfo()[B

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_76

    .line 507
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getComplexChannel()Landroid/ranging/uwb/UwbComplexChannel;

    move-result-object v1

    invoke-virtual {p1}, Landroid/ranging/uwb/UwbRangingParams;->getComplexChannel()Landroid/ranging/uwb/UwbComplexChannel;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/ranging/uwb/UwbComplexChannel;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_76

    .line 508
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getRangingUpdateRate()I

    move-result v1

    invoke-virtual {p1}, Landroid/ranging/uwb/UwbRangingParams;->getRangingUpdateRate()I

    move-result v3

    if-ne v1, v3, :cond_76

    .line 509
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getSlotDuration()I

    move-result p0

    invoke-virtual {p1}, Landroid/ranging/uwb/UwbRangingParams;->getSlotDuration()I

    move-result p1

    if-ne p0, p1, :cond_76

    return v0

    :cond_76
    return v2
.end method

.method public peerIgnoringHashCode()I
    .registers 11

    .line 483
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getSessionId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 484
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getSubSessionId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 485
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getConfigId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 486
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getDeviceAddress()Landroid/ranging/uwb/UwbAddress;

    move-result-object v4

    .line 487
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getSessionKeyInfo()[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 488
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getSubSessionKeyInfo()[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 489
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getComplexChannel()Landroid/ranging/uwb/UwbComplexChannel;

    move-result-object v7

    .line 490
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getRangingUpdateRate()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 491
    invoke-virtual {p0}, Landroid/ranging/uwb/UwbRangingParams;->getSlotDuration()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array/range {v1 .. v9}, [Ljava/lang/Object;

    move-result-object p0

    .line 482
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 427
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbRangingParams{ mSessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mSessionId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mSubSessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mConfigId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mConfigId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mDeviceAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSessionKeyInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mSessionKeyInfo:[B

    .line 437
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSubSessionKeyInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionKeyInfo:[B

    .line 439
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mComplexChannel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mPeerAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mPeerAddress:Landroid/ranging/uwb/UwbAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingUpdateRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/uwb/UwbRangingParams;->mRangingUpdateRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mSlotDurationMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSlotDurationMillis:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 81
    iget v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSessionId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 82
    iget v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 83
    iget v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mConfigId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 84
    iget-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 85
    iget-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSessionKeyInfo:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBlob([B)V

    .line 86
    iget-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSubSessionKeyInfo:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBlob([B)V

    .line 87
    iget-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 88
    iget v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mRangingUpdateRate:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 89
    iget-object v0, p0, Landroid/ranging/uwb/UwbRangingParams;->mPeerAddress:Landroid/ranging/uwb/UwbAddress;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 90
    iget p0, p0, Landroid/ranging/uwb/UwbRangingParams;->mSlotDurationMillis:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
