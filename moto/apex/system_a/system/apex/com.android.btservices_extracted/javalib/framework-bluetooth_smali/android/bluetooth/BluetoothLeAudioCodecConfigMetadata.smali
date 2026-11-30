.class public final Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;
.super Ljava/lang/Object;
.source "BluetoothLeAudioCodecConfigMetadata.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata$Builder;
    }
.end annotation


# static fields
.field private static final blacklist AUDIO_CHANNEL_LOCATION_TYPE:I = 0x3

.field private static final blacklist CONFIG_FRAME_DURATION_10000:I = 0x1

.field private static final blacklist CONFIG_FRAME_DURATION_7500:I = 0x0

.field private static final blacklist CONFIG_FRAME_DURATION_UNKNOWN:I = -0x1

.field private static final blacklist CONFIG_SAMPLING_FREQUENCY_11025:I = 0x9

.field private static final blacklist CONFIG_SAMPLING_FREQUENCY_16000:I = 0x3

.field private static final blacklist CONFIG_SAMPLING_FREQUENCY_176400:I = 0xd

.field private static final blacklist CONFIG_SAMPLING_FREQUENCY_192000:I = 0xe

.field private static final blacklist CONFIG_SAMPLING_FREQUENCY_22050:I = 0xa

.field private static final blacklist CONFIG_SAMPLING_FREQUENCY_24000:I = 0x5

.field private static final blacklist CONFIG_SAMPLING_FREQUENCY_32000:I = 0x6

.field private static final blacklist CONFIG_SAMPLING_FREQUENCY_384000:I = 0xf

.field private static final blacklist CONFIG_SAMPLING_FREQUENCY_44100:I = 0x7

.field private static final blacklist CONFIG_SAMPLING_FREQUENCY_48000:I = 0x8

.field private static final blacklist CONFIG_SAMPLING_FREQUENCY_8000:I = 0x1

.field private static final blacklist CONFIG_SAMPLING_FREQUENCY_88200:I = 0xb

.field private static final blacklist CONFIG_SAMPLING_FREQUENCY_96000:I = 0xc

.field private static final blacklist CONFIG_SAMPLING_FREQUENCY_UNKNOWN:I = 0x0

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist FRAME_DURATION_TYPE:I = 0x2

.field private static final blacklist OCTETS_PER_FRAME_TYPE:I = 0x4

.field private static final blacklist SAMPLING_FREQUENCY_TYPE:I = 0x1


# instance fields
.field private final blacklist mAudioLocation:J

.field private final blacklist mFrameDuration:I

.field private final blacklist mOctetsPerFrame:I

.field private final blacklist mRawMetadata:[B

.field private final blacklist mSampleRate:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$smconvertToFrameDurationValue(I)I
    .registers 1

    invoke-static {p0}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->convertToFrameDurationValue(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smconvertToSamplingFrequencyValue(I)I
    .registers 1

    invoke-static {p0}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->convertToSamplingFrequencyValue(I)I

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 233
    new-instance v0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata$1;

    invoke-direct {v0}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata$1;-><init>()V

    sput-object v0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(JIII[B)V
    .registers 7
    .param p1, "audioLocation"    # J
    .param p3, "sampleRate"    # I
    .param p4, "frameDuration"    # I
    .param p5, "octetsPerFrame"    # I
    .param p6, "rawMetadata"    # [B

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    iput-wide p1, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mAudioLocation:J

    .line 99
    iput p3, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mSampleRate:I

    .line 100
    iput p4, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mFrameDuration:I

    .line 101
    iput p5, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mOctetsPerFrame:I

    .line 102
    iput-object p6, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mRawMetadata:[B

    .line 103
    return-void
.end method

.method synthetic constructor blacklist <init>(JIII[BLandroid/bluetooth/BluetoothLeAudioCodecConfigMetadata-IA;)V
    .registers 8

    invoke-direct/range {p0 .. p6}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;-><init>(JIII[B)V

    return-void
.end method

.method private static blacklist convertToFrameDurationBitset(I)I
    .registers 2
    .param p0, "frameDurationValue"    # I

    .line 592
    packed-switch p0, :pswitch_data_a

    .line 598
    const/4 v0, 0x0

    return v0

    .line 596
    :pswitch_5
    const/4 v0, 0x2

    return v0

    .line 594
    :pswitch_7
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_a
    .packed-switch 0x0
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private static blacklist convertToFrameDurationValue(I)I
    .registers 2
    .param p0, "frameDurationBitset"    # I

    .line 603
    packed-switch p0, :pswitch_data_a

    .line 609
    const/4 v0, -0x1

    return v0

    .line 607
    :pswitch_5
    const/4 v0, 0x1

    return v0

    .line 605
    :pswitch_7
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_a
    .packed-switch 0x1
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private static blacklist convertToSampleRateBitset(I)I
    .registers 2
    .param p0, "samplingFrequencyValue"    # I

    .line 518
    packed-switch p0, :pswitch_data_34

    .line 532
    :pswitch_3
    invoke-static {}, Lcom/android/bluetooth/flags/Flags;->leaudioAddSamplingFrequencies()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 533
    packed-switch p0, :pswitch_data_48

    goto :goto_31

    .line 530
    :pswitch_d
    const/16 v0, 0x80

    return v0

    .line 528
    :pswitch_10
    const/16 v0, 0x40

    return v0

    .line 526
    :pswitch_13
    const/16 v0, 0x20

    return v0

    .line 524
    :pswitch_16
    const/16 v0, 0x10

    return v0

    .line 522
    :pswitch_19
    const/4 v0, 0x4

    return v0

    .line 520
    :pswitch_1b
    const/4 v0, 0x1

    return v0

    .line 547
    :pswitch_1d
    const/16 v0, 0x1000

    return v0

    .line 545
    :pswitch_20
    const/16 v0, 0x800

    return v0

    .line 543
    :pswitch_23
    const/16 v0, 0x400

    return v0

    .line 541
    :pswitch_26
    const/16 v0, 0x200

    return v0

    .line 539
    :pswitch_29
    const/16 v0, 0x100

    return v0

    .line 537
    :pswitch_2c
    const/16 v0, 0x8

    return v0

    .line 535
    :pswitch_2f
    const/4 v0, 0x2

    return v0

    .line 550
    :cond_31
    :goto_31
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_34
    .packed-switch 0x1
        :pswitch_1b
        :pswitch_3
        :pswitch_19
        :pswitch_3
        :pswitch_16
        :pswitch_13
        :pswitch_10
        :pswitch_d
    .end packed-switch

    :pswitch_data_48
    .packed-switch 0x9
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
    .end packed-switch
.end method

.method private static blacklist convertToSamplingFrequencyValue(I)I
    .registers 2
    .param p0, "sampleRateBitSet"    # I

    .line 555
    sparse-switch p0, :sswitch_data_32

    .line 569
    invoke-static {}, Lcom/android/bluetooth/flags/Flags;->leaudioAddSamplingFrequencies()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 570
    sparse-switch p0, :sswitch_data_4c

    goto :goto_2f

    .line 567
    :sswitch_d
    const/16 v0, 0x8

    return v0

    .line 565
    :sswitch_10
    const/4 v0, 0x7

    return v0

    .line 563
    :sswitch_12
    const/4 v0, 0x6

    return v0

    .line 561
    :sswitch_14
    const/4 v0, 0x5

    return v0

    .line 559
    :sswitch_16
    const/4 v0, 0x3

    return v0

    .line 557
    :sswitch_18
    const/4 v0, 0x1

    return v0

    .line 584
    :sswitch_1a
    const/16 v0, 0xf

    return v0

    .line 582
    :sswitch_1d
    const/16 v0, 0xe

    return v0

    .line 580
    :sswitch_20
    const/16 v0, 0xd

    return v0

    .line 578
    :sswitch_23
    const/16 v0, 0xc

    return v0

    .line 576
    :sswitch_26
    const/16 v0, 0xb

    return v0

    .line 574
    :sswitch_29
    const/16 v0, 0xa

    return v0

    .line 572
    :sswitch_2c
    const/16 v0, 0x9

    return v0

    .line 587
    :cond_2f
    :goto_2f
    const/4 v0, 0x0

    return v0

    nop

    :sswitch_data_32
    .sparse-switch
        0x1 -> :sswitch_18
        0x4 -> :sswitch_16
        0x10 -> :sswitch_14
        0x20 -> :sswitch_12
        0x40 -> :sswitch_10
        0x80 -> :sswitch_d
    .end sparse-switch

    :sswitch_data_4c
    .sparse-switch
        0x2 -> :sswitch_2c
        0x8 -> :sswitch_29
        0x100 -> :sswitch_26
        0x200 -> :sswitch_23
        0x400 -> :sswitch_20
        0x800 -> :sswitch_1d
        0x1000 -> :sswitch_1a
    .end sparse-switch
.end method

.method public static whitelist fromRawBytes([B)Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;
    .registers 16
    .param p0, "rawBytes"    # [B
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 275
    if-eqz p0, :cond_bb

    .line 278
    invoke-static {p0}, Landroid/bluetooth/BluetoothUtils;->parseLengthTypeValueBytes([B)Ljava/util/List;

    move-result-object v0

    .line 279
    .local v0, "entries":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothUtils$TypeValueEntry;>;"
    array-length v1, p0

    const/4 v2, 0x0

    if-lez v1, :cond_2f

    aget-byte v1, p0, v2

    if-lez v1, :cond_2f

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_2f

    .line 280
    :cond_15
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No LTV entries are found from rawBytes of size "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, p0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 283
    :cond_2f
    :goto_2f
    const-wide/16 v3, 0x0

    .line 284
    .local v3, "audioLocation":J
    const/4 v1, 0x0

    .line 285
    .local v1, "samplingFrequency":I
    const/4 v5, -0x1

    .line 286
    .local v5, "frameDuration":I
    const/4 v6, 0x0

    .line 287
    .local v6, "octetsPerFrame":I
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_38
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a9

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;

    .line 288
    .local v8, "entry":Landroid/bluetooth/BluetoothUtils$TypeValueEntry;
    invoke-virtual {v8}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getType()I

    move-result v9

    const/4 v10, 0x2

    const/4 v11, 0x3

    const/4 v12, 0x1

    if-ne v9, v11, :cond_70

    .line 289
    invoke-virtual {v8}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getValue()[B

    move-result-object v9

    .line 291
    .local v9, "bytes":[B
    aget-byte v13, v9, v2

    and-int/lit16 v13, v13, 0xff

    shl-int/2addr v13, v2

    aget-byte v12, v9, v12

    and-int/lit16 v12, v12, 0xff

    shl-int/lit8 v12, v12, 0x8

    or-int/2addr v12, v13

    aget-byte v10, v9, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x10

    or-int/2addr v10, v12

    int-to-long v12, v10

    aget-byte v10, v9, v11

    and-int/lit16 v10, v10, 0xff

    int-to-long v10, v10

    const/16 v14, 0x18

    shl-long/2addr v10, v14

    or-long v3, v12, v10

    .line 296
    .end local v9    # "bytes":[B
    goto :goto_a8

    :cond_70
    invoke-virtual {v8}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getType()I

    move-result v9

    if-ne v9, v12, :cond_7f

    .line 297
    invoke-virtual {v8}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getValue()[B

    move-result-object v9

    .line 299
    .restart local v9    # "bytes":[B
    aget-byte v10, v9, v2

    and-int/lit16 v1, v10, 0xff

    .line 300
    .end local v9    # "bytes":[B
    goto :goto_a8

    :cond_7f
    invoke-virtual {v8}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getType()I

    move-result v9

    if-ne v9, v10, :cond_8e

    .line 301
    invoke-virtual {v8}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getValue()[B

    move-result-object v9

    .line 303
    .restart local v9    # "bytes":[B
    aget-byte v10, v9, v2

    and-int/lit16 v5, v10, 0xff

    .end local v9    # "bytes":[B
    goto :goto_a7

    .line 304
    :cond_8e
    invoke-virtual {v8}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getType()I

    move-result v9

    const/4 v10, 0x4

    if-ne v9, v10, :cond_a7

    .line 305
    invoke-virtual {v8}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getValue()[B

    move-result-object v9

    .line 307
    .restart local v9    # "bytes":[B
    aget-byte v10, v9, v2

    and-int/lit16 v10, v10, 0xff

    shl-int/2addr v10, v2

    aget-byte v11, v9, v12

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x8

    or-int v6, v10, v11

    goto :goto_a8

    .line 304
    .end local v9    # "bytes":[B
    :cond_a7
    :goto_a7
    nop

    .line 309
    .end local v8    # "entry":Landroid/bluetooth/BluetoothUtils$TypeValueEntry;
    :goto_a8
    goto :goto_38

    .line 310
    :cond_a9
    new-instance v2, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;

    .line 312
    invoke-static {v1}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->convertToSampleRateBitset(I)I

    move-result v11

    .line 313
    invoke-static {v5}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->convertToFrameDurationBitset(I)I

    move-result v12

    move-object v8, v2

    move-wide v9, v3

    move v13, v6

    move-object v14, p0

    invoke-direct/range {v8 .. v14}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;-><init>(JIII[B)V

    .line 310
    return-object v2

    .line 276
    .end local v0    # "entries":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothUtils$TypeValueEntry;>;"
    .end local v1    # "samplingFrequency":I
    .end local v3    # "audioLocation":J
    .end local v5    # "frameDuration":I
    .end local v6    # "octetsPerFrame":I
    :cond_bb
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Raw bytes cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 204
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 8
    .param p1, "o"    # Ljava/lang/Object;

    .line 107
    const/4 v0, 0x0

    if-eqz p1, :cond_3c

    instance-of v1, p1, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;

    if-eqz v1, :cond_3c

    .line 108
    move-object v1, p1

    check-cast v1, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;

    .line 109
    .local v1, "oth":Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;
    iget-wide v2, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mAudioLocation:J

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->getAudioLocation()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_3a

    iget v2, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mSampleRate:I

    .line 110
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->getSampleRate()I

    move-result v3

    if-ne v2, v3, :cond_3a

    iget v2, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mFrameDuration:I

    .line 111
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->getFrameDuration()I

    move-result v3

    if-ne v2, v3, :cond_3a

    iget v2, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mOctetsPerFrame:I

    .line 112
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->getOctetsPerFrame()I

    move-result v3

    if-ne v2, v3, :cond_3a

    iget-object v2, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mRawMetadata:[B

    .line 113
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->getRawMetadata()[B

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_3a

    const/4 v0, 0x1

    goto :goto_3b

    :cond_3a
    nop

    .line 109
    :goto_3b
    return v0

    .line 115
    .end local v1    # "oth":Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;
    :cond_3c
    return v0
.end method

.method public whitelist getAudioLocation()J
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 137
    iget-wide v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mAudioLocation:J

    return-wide v0
.end method

.method public whitelist getFrameDuration()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 167
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mFrameDuration:I

    return v0
.end method

.method public whitelist getOctetsPerFrame()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 179
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mOctetsPerFrame:I

    return v0
.end method

.method public whitelist getRawMetadata()[B
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 194
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mRawMetadata:[B

    return-object v0
.end method

.method public whitelist getSampleRate()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 152
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mSampleRate:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 6

    .line 120
    iget-wide v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mAudioLocation:J

    .line 121
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mSampleRate:I

    .line 122
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mFrameDuration:I

    .line 123
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mOctetsPerFrame:I

    .line 124
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mRawMetadata:[B

    .line 125
    invoke-static {v4}, Ljava/util/Arrays;->hashCode([B)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    .line 120
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 214
    iget-wide v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mAudioLocation:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 215
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mRawMetadata:[B

    if-eqz v0, :cond_15

    .line 216
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mRawMetadata:[B

    array-length v0, v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 217
    iget-object v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mRawMetadata:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    goto :goto_19

    .line 219
    :cond_15
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 221
    :goto_19
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mSampleRate:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 222
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mFrameDuration:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 223
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfigMetadata;->mOctetsPerFrame:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 224
    return-void
.end method
