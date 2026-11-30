.class public final Landroid/ranging/uwb/DlTdoaRangingParams$Builder;
.super Ljava/lang/Object;
.source "DlTdoaRangingParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/uwb/DlTdoaRangingParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

.field private blacklist mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

.field private blacklist mRangingIntervalMs:I

.field private blacklist mRangingRoundIndexes:[B

.field private final blacklist mSessionId:I

.field private blacklist mSessionKeyInfo:[B

.field private blacklist mSlotDuration:I

.field private blacklist mSlotsPerRangingRound:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmComplexChannel(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)Landroid/ranging/uwb/UwbComplexChannel;
    .registers 1

    iget-object p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDeviceAddress(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)Landroid/ranging/uwb/UwbAddress;
    .registers 1

    iget-object p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRangingIntervalMs(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mRangingIntervalMs:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRangingRoundIndexes(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mRangingRoundIndexes:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSessionId(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mSessionId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSessionKeyInfo(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mSessionKeyInfo:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSlotDuration(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mSlotDuration:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSlotsPerRangingRound(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mSlotsPerRangingRound:I

    return p0
.end method

.method public constructor blacklist <init>(I)V
    .registers 4
    .param p1, "sessionId"    # I

    .line 473
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 455
    invoke-static {}, Landroid/ranging/uwb/UwbAddress;->createRandomShortAddress()Landroid/ranging/uwb/UwbAddress;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    .line 456
    sget-object v0, Landroid/ranging/uwb/UwbConstants;->DEFAULT_DLTDOA_SESSION_KEY_INFO:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mSessionKeyInfo:[B

    .line 457
    new-instance v0, Landroid/ranging/uwb/UwbComplexChannel$Builder;

    invoke-direct {v0}, Landroid/ranging/uwb/UwbComplexChannel$Builder;-><init>()V

    .line 459
    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->setChannel(I)Landroid/ranging/uwb/UwbComplexChannel$Builder;

    move-result-object v0

    .line 460
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->setPreambleIndex(I)Landroid/ranging/uwb/UwbComplexChannel$Builder;

    move-result-object v0

    .line 461
    invoke-virtual {v0}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->build()Landroid/ranging/uwb/UwbComplexChannel;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    .line 462
    const/16 v0, 0xc8

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mRangingIntervalMs:I

    .line 463
    const/4 v0, 0x2

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mSlotDuration:I

    .line 465
    const/16 v0, 0x19

    iput v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mSlotsPerRangingRound:I

    .line 466
    sget-object v0, Landroid/ranging/uwb/UwbConstants;->DEFAULT_DLTDOA_RANGING_ROUND_INDEXES:[B

    .line 467
    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mRangingRoundIndexes:[B

    .line 474
    iput p1, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mSessionId:I

    .line 475
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/ranging/uwb/DlTdoaRangingParams;
    .registers 3

    .line 591
    new-instance v0, Landroid/ranging/uwb/DlTdoaRangingParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/uwb/DlTdoaRangingParams;-><init>(Landroid/ranging/uwb/DlTdoaRangingParams$Builder;Landroid/ranging/uwb/DlTdoaRangingParams-IA;)V

    return-object v0
.end method

.method public blacklist setComplexChannel(Landroid/ranging/uwb/UwbComplexChannel;)Landroid/ranging/uwb/DlTdoaRangingParams$Builder;
    .registers 3
    .param p1, "complexChannel"    # Landroid/ranging/uwb/UwbComplexChannel;

    .line 516
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/uwb/UwbComplexChannel;

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mComplexChannel:Landroid/ranging/uwb/UwbComplexChannel;

    .line 517
    return-object p0
.end method

.method public blacklist setDeviceAddress(Landroid/ranging/uwb/UwbAddress;)Landroid/ranging/uwb/DlTdoaRangingParams$Builder;
    .registers 2
    .param p1, "deviceAddress"    # Landroid/ranging/uwb/UwbAddress;

    .line 487
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 488
    iput-object p1, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mDeviceAddress:Landroid/ranging/uwb/UwbAddress;

    .line 489
    return-object p0
.end method

.method public blacklist setRangingIntervalMillis(I)Landroid/ranging/uwb/DlTdoaRangingParams$Builder;
    .registers 4
    .param p1, "rangingIntervalMs"    # I

    .line 531
    if-lez p1, :cond_5

    .line 534
    iput p1, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mRangingIntervalMs:I

    .line 535
    return-object p0

    .line 532
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Ranging interval must be positive."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setRangingRoundIndexes([B)Landroid/ranging/uwb/DlTdoaRangingParams$Builder;
    .registers 3
    .param p1, "rangingRoundIndexes"    # [B

    .line 580
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mRangingRoundIndexes:[B

    .line 581
    return-object p0
.end method

.method public blacklist setSessionKeyInfo([B)Landroid/ranging/uwb/DlTdoaRangingParams$Builder;
    .registers 3
    .param p1, "sessionKeyInfo"    # [B

    .line 502
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mSessionKeyInfo:[B

    .line 503
    return-object p0
.end method

.method public blacklist setSlotDuration(I)Landroid/ranging/uwb/DlTdoaRangingParams$Builder;
    .registers 2
    .param p1, "slotDuration"    # I

    .line 548
    iput p1, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mSlotDuration:I

    .line 549
    return-object p0
.end method

.method public blacklist setSlotsPerRangingRound(I)Landroid/ranging/uwb/DlTdoaRangingParams$Builder;
    .registers 4
    .param p1, "slotsPerRangingRound"    # I

    .line 563
    if-lez p1, :cond_5

    .line 566
    iput p1, p0, Landroid/ranging/uwb/DlTdoaRangingParams$Builder;->mSlotsPerRangingRound:I

    .line 567
    return-object p0

    .line 564
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Slots per ranging round must be positive."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
