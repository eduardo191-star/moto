.class public final Landroid/ranging/uwb/UwbRangingParams$Builder;
.super Ljava/lang/Object;
.source "UwbRangingParams.java"


# instance fields
.field private mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

.field private mConfigId:I

.field private mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

.field private mPeerAddress:Landroid/ranging/uwb/UwbAddress;

.field private mRangingUpdateRate:I

.field private mSessionId:I

.field private mSessionKeyInfo:[B

.field private mSlotDuration:I

.field private mSubSessionId:I

.field private mSubSessionKeyInfo:[B


# direct methods
.method static bridge synthetic -$$Nest$fgetmComplexChannel(Landroid/ranging/uwb/UwbRangingParams$Builder;)Landroid/ranging/uwb/UwbComplexChannel;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConfigId(Landroid/ranging/uwb/UwbRangingParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mConfigId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceAddress(Landroid/ranging/uwb/UwbRangingParams$Builder;)Landroid/ranging/uwb/UwbAddress;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeerAddress(Landroid/ranging/uwb/UwbRangingParams$Builder;)Landroid/ranging/uwb/UwbAddress;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mPeerAddress:Landroid/ranging/uwb/UwbAddress;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingUpdateRate(Landroid/ranging/uwb/UwbRangingParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mRangingUpdateRate:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionId(Landroid/ranging/uwb/UwbRangingParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mSessionId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionKeyInfo(Landroid/ranging/uwb/UwbRangingParams$Builder;)[B
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mSessionKeyInfo:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSlotDuration(Landroid/ranging/uwb/UwbRangingParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mSlotDuration:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubSessionId(Landroid/ranging/uwb/UwbRangingParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mSubSessionId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubSessionKeyInfo(Landroid/ranging/uwb/UwbRangingParams$Builder;)[B
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mSubSessionKeyInfo:[B

    return-object p0
.end method

.method public constructor <init>(IILandroid/ranging/uwb/UwbAddress;Landroid/ranging/uwb/UwbAddress;)V
    .registers 7

    .line 320
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 295
    iput v0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mSubSessionId:I

    const/4 v0, 0x0

    .line 297
    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    .line 298
    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mSessionKeyInfo:[B

    .line 299
    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mSubSessionKeyInfo:[B

    .line 300
    new-instance v1, Landroid/ranging/uwb/UwbComplexChannel$Builder;

    invoke-direct {v1}, Landroid/ranging/uwb/UwbComplexChannel$Builder;-><init>()V

    invoke-virtual {v1}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->build()Landroid/ranging/uwb/UwbComplexChannel;

    move-result-object v1

    iput-object v1, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    .line 301
    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mPeerAddress:Landroid/ranging/uwb/UwbAddress;

    const/4 v0, 0x1

    .line 302
    iput v0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mRangingUpdateRate:I

    const/4 v0, 0x2

    .line 304
    iput v0, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mSlotDuration:I

    .line 321
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 322
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 323
    iput p1, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mSessionId:I

    .line 324
    iput p2, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mConfigId:I

    .line 325
    iput-object p3, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    .line 326
    iput-object p4, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mPeerAddress:Landroid/ranging/uwb/UwbAddress;

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/uwb/UwbRangingParams;
    .registers 3

    .line 421
    new-instance v0, Landroid/ranging/uwb/UwbRangingParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/uwb/UwbRangingParams;-><init>(Landroid/ranging/uwb/UwbRangingParams$Builder;Landroid/ranging/uwb/UwbRangingParams-IA;)V

    return-object v0
.end method

.method public setComplexChannel(Landroid/ranging/uwb/UwbComplexChannel;)Landroid/ranging/uwb/UwbRangingParams$Builder;
    .registers 2

    .line 381
    iput-object p1, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    return-object p0
.end method

.method public setRangingUpdateRate(I)Landroid/ranging/uwb/UwbRangingParams$Builder;
    .registers 2

    .line 395
    iput p1, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mRangingUpdateRate:I

    return-object p0
.end method

.method public setSessionKeyInfo([B)Landroid/ranging/uwb/UwbRangingParams$Builder;
    .registers 3

    .line 351
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    array-length v0, p1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    iput-object p1, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mSessionKeyInfo:[B

    return-object p0
.end method

.method public setSlotDuration(I)Landroid/ranging/uwb/UwbRangingParams$Builder;
    .registers 2

    .line 409
    iput p1, p0, Landroid/ranging/uwb/UwbRangingParams$Builder;->mSlotDuration:I

    return-object p0
.end method
