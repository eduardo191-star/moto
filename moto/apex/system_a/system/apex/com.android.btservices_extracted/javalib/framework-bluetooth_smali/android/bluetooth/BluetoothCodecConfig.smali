.class public final Landroid/bluetooth/BluetoothCodecConfig;
.super Ljava/lang/Object;
.source "BluetoothCodecConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/bluetooth/BluetoothCodecConfig$Builder;,
        Landroid/bluetooth/BluetoothCodecConfig$ChannelMode;,
        Landroid/bluetooth/BluetoothCodecConfig$BitsPerSample;,
        Landroid/bluetooth/BluetoothCodecConfig$SampleRate;,
        Landroid/bluetooth/BluetoothCodecConfig$CodecPriority;,
        Landroid/bluetooth/BluetoothCodecConfig$SourceCodecType;
    }
.end annotation


# static fields
.field public static final whitelist BITS_PER_SAMPLE_16:I = 0x1

.field public static final whitelist BITS_PER_SAMPLE_24:I = 0x2

.field public static final whitelist BITS_PER_SAMPLE_32:I = 0x4

.field public static final whitelist BITS_PER_SAMPLE_NONE:I = 0x0

.field public static final whitelist CHANNEL_MODE_MONO:I = 0x1

.field public static final whitelist CHANNEL_MODE_NONE:I = 0x0

.field public static final whitelist CHANNEL_MODE_STEREO:I = 0x2

.field public static final whitelist CODEC_PRIORITY_DEFAULT:I = 0x0

.field public static final whitelist CODEC_PRIORITY_DISABLED:I = -0x1

.field public static final whitelist CODEC_PRIORITY_HIGHEST:I = 0xf4240

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/bluetooth/BluetoothCodecConfig;",
            ">;"
        }
    .end annotation
.end field

.field public static final whitelist SAMPLE_RATE_176400:I = 0x10

.field public static final whitelist SAMPLE_RATE_192000:I = 0x20

.field public static final whitelist SAMPLE_RATE_44100:I = 0x1

.field public static final whitelist SAMPLE_RATE_48000:I = 0x2

.field public static final whitelist SAMPLE_RATE_88200:I = 0x4

.field public static final whitelist SAMPLE_RATE_96000:I = 0x8

.field public static final whitelist SAMPLE_RATE_NONE:I = 0x0

.field public static final whitelist SOURCE_CODEC_TYPE_AAC:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist SOURCE_CODEC_TYPE_APTX:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist SOURCE_CODEC_TYPE_APTX_HD:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist SOURCE_CODEC_TYPE_INVALID:I = 0xf4240
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist SOURCE_CODEC_TYPE_LC3:I = 0x5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist SOURCE_CODEC_TYPE_LDAC:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist SOURCE_CODEC_TYPE_LHDCV3:I = 0x7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist SOURCE_CODEC_TYPE_LHDCV5:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist SOURCE_CODEC_TYPE_LHDC_LEA:I = 0x9
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field static final blacklist SOURCE_CODEC_TYPE_MAX:I = 0xa

.field public static final whitelist SOURCE_CODEC_TYPE_OPUS:I = 0x6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist SOURCE_CODEC_TYPE_SBC:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final greylist-max-o mBitsPerSample:I

.field private final greylist-max-o mChannelMode:I

.field private greylist-max-o mCodecPriority:I

.field private final greylist-max-o mCodecSpecific1:J

.field private final greylist-max-o mCodecSpecific2:J

.field private final greylist-max-o mCodecSpecific3:J

.field private final greylist-max-o mCodecSpecific4:J

.field private final blacklist mCodecType:Landroid/bluetooth/BluetoothCodecType;

.field private final greylist-max-o mSampleRate:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 508
    new-instance v0, Landroid/bluetooth/BluetoothCodecConfig$1;

    invoke-direct {v0}, Landroid/bluetooth/BluetoothCodecConfig$1;-><init>()V

    sput-object v0, Landroid/bluetooth/BluetoothCodecConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(I)V
    .registers 16
    .param p1, "codecType"    # I

    .line 345
    nop

    .line 346
    invoke-static {p1}, Landroid/bluetooth/BluetoothCodecType;->createFromType(I)Landroid/bluetooth/BluetoothCodecType;

    move-result-object v1

    .line 345
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v13}, Landroid/bluetooth/BluetoothCodecConfig;-><init>(Landroid/bluetooth/BluetoothCodecType;IIIIJJJJ)V

    .line 355
    return-void
.end method

.method public constructor greylist <init>(IIIIIJJJJ)V
    .registers 28
    .param p1, "codecType"    # I
    .param p2, "codecPriority"    # I
    .param p3, "sampleRate"    # I
    .param p4, "bitsPerSample"    # I
    .param p5, "channelMode"    # I
    .param p6, "codecSpecific1"    # J
    .param p8, "codecSpecific2"    # J
    .param p10, "codecSpecific3"    # J
    .param p12, "codecSpecific4"    # J

    .line 285
    nop

    .line 286
    invoke-static {p1}, Landroid/bluetooth/BluetoothCodecType;->createFromType(I)Landroid/bluetooth/BluetoothCodecType;

    move-result-object v1

    .line 285
    move-object v0, p0

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    move-wide/from16 v10, p10

    move-wide/from16 v12, p12

    invoke-direct/range {v0 .. v13}, Landroid/bluetooth/BluetoothCodecConfig;-><init>(Landroid/bluetooth/BluetoothCodecType;IIIIJJJJ)V

    .line 295
    return-void
.end method

.method public constructor blacklist <init>(Landroid/bluetooth/BluetoothCodecType;IIIIJJJJ)V
    .registers 14
    .param p1, "codecType"    # Landroid/bluetooth/BluetoothCodecType;
    .param p2, "codecPriority"    # I
    .param p3, "sampleRate"    # I
    .param p4, "bitsPerSample"    # I
    .param p5, "channelMode"    # I
    .param p6, "codecSpecific1"    # J
    .param p8, "codecSpecific2"    # J
    .param p10, "codecSpecific3"    # J
    .param p12, "codecSpecific4"    # J

    .line 320
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 321
    iput-object p1, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    .line 322
    iput p2, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecPriority:I

    .line 323
    iput p3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    .line 324
    iput p4, p0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    .line 325
    iput p5, p0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    .line 326
    iput-wide p6, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific1:J

    .line 327
    iput-wide p8, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific2:J

    .line 328
    iput-wide p10, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific3:J

    .line 329
    iput-wide p12, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific4:J

    .line 330
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 357
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 358
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Landroid/bluetooth/BluetoothCodecType;->createFromType(I)Landroid/bluetooth/BluetoothCodecType;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    .line 359
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecPriority:I

    .line 360
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    .line 361
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    .line 362
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    .line 363
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific1:J

    .line 364
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific2:J

    .line 365
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific3:J

    .line 366
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific4:J

    .line 367
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/bluetooth/BluetoothCodecConfig-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothCodecConfig;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private static greylist-max-o appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "prevStr"    # Ljava/lang/String;
    .param p1, "capStr"    # Ljava/lang/String;

    .line 412
    if-nez p0, :cond_3

    .line 413
    return-object p1

    .line 415
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getCodecName(I)Ljava/lang/String;
    .registers 3
    .param p0, "codecType"    # I

    .line 545
    sparse-switch p0, :sswitch_data_3e

    .line 571
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN CODEC("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 567
    :sswitch_1d
    const-string v0, "INVALID CODEC"

    return-object v0

    .line 565
    :sswitch_20
    const-string v0, "LHDC LEA"

    return-object v0

    .line 563
    :sswitch_23
    const-string v0, "LHDC V5"

    return-object v0

    .line 561
    :sswitch_26
    const-string v0, "LHDC V3"

    return-object v0

    .line 559
    :sswitch_29
    const-string v0, "Opus"

    return-object v0

    .line 557
    :sswitch_2c
    const-string v0, "LC3"

    return-object v0

    .line 555
    :sswitch_2f
    const-string v0, "LDAC"

    return-object v0

    .line 553
    :sswitch_32
    const-string v0, "aptX HD"

    return-object v0

    .line 551
    :sswitch_35
    const-string v0, "aptX"

    return-object v0

    .line 549
    :sswitch_38
    const-string v0, "AAC"

    return-object v0

    .line 547
    :sswitch_3b
    const-string v0, "SBC"

    return-object v0

    :sswitch_data_3e
    .sparse-switch
        0x0 -> :sswitch_3b
        0x1 -> :sswitch_38
        0x2 -> :sswitch_35
        0x3 -> :sswitch_32
        0x4 -> :sswitch_2f
        0x5 -> :sswitch_2c
        0x6 -> :sswitch_29
        0x7 -> :sswitch_26
        0x8 -> :sswitch_23
        0x9 -> :sswitch_20
        0xf4240 -> :sswitch_1d
    .end sparse-switch
.end method

.method private static blacklist hasSingleBit(I)Z
    .registers 2
    .param p0, "valueSet"    # I

    .line 748
    if-eqz p0, :cond_a

    add-int/lit8 v0, p0, -0x1

    and-int/2addr v0, p0

    if-nez v0, :cond_8

    goto :goto_a

    :cond_8
    const/4 v0, 0x0

    goto :goto_b

    :cond_a
    :goto_a
    const/4 v0, 0x1

    :goto_b
    return v0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 505
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 8
    .param p1, "o"    # Ljava/lang/Object;

    .line 371
    instance-of v0, p1, Landroid/bluetooth/BluetoothCodecConfig;

    const/4 v1, 0x0

    if-eqz v0, :cond_4c

    .line 372
    move-object v0, p1

    check-cast v0, Landroid/bluetooth/BluetoothCodecConfig;

    .line 373
    .local v0, "other":Landroid/bluetooth/BluetoothCodecConfig;
    iget-object v2, v0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    iget-object v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4b

    iget v2, v0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecPriority:I

    iget v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecPriority:I

    if-ne v2, v3, :cond_4b

    iget v2, v0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    iget v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    if-ne v2, v3, :cond_4b

    iget v2, v0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    iget v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    if-ne v2, v3, :cond_4b

    iget v2, v0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    iget v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    if-ne v2, v3, :cond_4b

    iget-wide v2, v0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific1:J

    iget-wide v4, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific1:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_4b

    iget-wide v2, v0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific2:J

    iget-wide v4, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific2:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_4b

    iget-wide v2, v0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific3:J

    iget-wide v4, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific3:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_4b

    iget-wide v2, v0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific4:J

    iget-wide v4, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific4:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_4b

    const/4 v1, 0x1

    :cond_4b
    return v1

    .line 383
    .end local v0    # "other":Landroid/bluetooth/BluetoothCodecConfig;
    :cond_4c
    return v1
.end method

.method public whitelist getBitsPerSample()I
    .registers 2

    .line 638
    iget v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    return v0
.end method

.method public whitelist getChannelMode()I
    .registers 2

    .line 645
    iget v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    return v0
.end method

.method public whitelist getCodecPriority()I
    .registers 2

    .line 610
    iget v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecPriority:I

    return v0
.end method

.method public whitelist getCodecSpecific1()J
    .registers 3

    .line 668
    iget-wide v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific1:J

    return-wide v0
.end method

.method public whitelist getCodecSpecific2()J
    .registers 3

    .line 691
    iget-wide v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific2:J

    return-wide v0
.end method

.method public whitelist getCodecSpecific3()J
    .registers 3

    .line 714
    iget-wide v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific3:J

    return-wide v0
.end method

.method public whitelist getCodecSpecific4()J
    .registers 3

    .line 737
    iget-wide v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific4:J

    return-wide v0
.end method

.method public whitelist getCodecType()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 582
    iget-object v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    if-nez v0, :cond_8

    const v0, 0xf4240

    goto :goto_e

    :cond_8
    iget-object v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothCodecType;->getNativeCodecType()I

    move-result v0

    :goto_e
    return v0
.end method

.method public whitelist getExtendedCodecType()Landroid/bluetooth/BluetoothCodecType;
    .registers 2

    .line 588
    iget-object v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    return-object v0
.end method

.method public whitelist getSampleRate()I
    .registers 2

    .line 630
    iget v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    return v0
.end method

.method public blacklist hasSingleBitsPerSample()Z
    .registers 2

    .line 766
    iget v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    invoke-static {v0}, Landroid/bluetooth/BluetoothCodecConfig;->hasSingleBit(I)Z

    move-result v0

    return v0
.end method

.method public blacklist hasSingleChannelMode()Z
    .registers 2

    .line 775
    iget v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    invoke-static {v0}, Landroid/bluetooth/BluetoothCodecConfig;->hasSingleBit(I)Z

    move-result v0

    return v0
.end method

.method public blacklist hasSingleSampleRate()Z
    .registers 2

    .line 757
    iget v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    invoke-static {v0}, Landroid/bluetooth/BluetoothCodecConfig;->hasSingleBit(I)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 11

    .line 391
    iget-object v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    iget v1, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecPriority:I

    .line 393
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    .line 394
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    .line 395
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, p0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    .line 396
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-wide v5, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific1:J

    .line 397
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    iget-wide v6, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific2:J

    .line 398
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    iget-wide v7, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific3:J

    .line 399
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    iget-wide v8, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific4:J

    .line 400
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    filled-new-array/range {v0 .. v8}, [Ljava/lang/Object;

    move-result-object v0

    .line 391
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist isMandatoryCodec()Z
    .registers 2

    .line 600
    iget-object v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    iget-object v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothCodecType;->isMandatoryCodec()Z

    move-result v0

    :goto_c
    return v0
.end method

.method public greylist-max-o sameAudioFeedingParameters(Landroid/bluetooth/BluetoothCodecConfig;)Z
    .registers 6
    .param p1, "other"    # Landroid/bluetooth/BluetoothCodecConfig;

    .line 786
    if-eqz p1, :cond_36

    iget v0, p1, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    iget v1, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    if-ne v0, v1, :cond_36

    iget v0, p1, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    iget v1, p0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    if-ne v0, v1, :cond_36

    iget v0, p1, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    iget v1, p0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    if-ne v0, v1, :cond_36

    iget-wide v0, p1, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific1:J

    iget-wide v2, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific1:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_36

    iget-wide v0, p1, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific2:J

    iget-wide v2, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific2:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_36

    iget-wide v0, p1, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific3:J

    iget-wide v2, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific3:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_36

    iget-wide v0, p1, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific4:J

    iget-wide v2, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific4:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_36

    const/4 v0, 0x1

    goto :goto_37

    :cond_36
    const/4 v0, 0x0

    :goto_37
    return v0
.end method

.method public blacklist sameCodecSpecificParameters(Landroid/bluetooth/BluetoothCodecConfig;)Z
    .registers 9
    .param p1, "other"    # Landroid/bluetooth/BluetoothCodecConfig;

    .line 843
    const/4 v0, 0x0

    if-nez p1, :cond_e

    iget-object v1, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    iget-object v2, p1, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 844
    return v0

    .line 846
    :cond_e
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothCodecConfig;->getCodecType()I

    move-result v1

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_44

    :pswitch_16
    goto :goto_42

    .line 860
    :pswitch_17
    iget-wide v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific1:J

    iget-wide v5, p1, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific1:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_37

    iget-wide v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific2:J

    iget-wide v5, p1, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific2:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_37

    iget-wide v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific3:J

    iget-wide v5, p1, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific3:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_37

    iget-wide v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific4:J

    iget-wide v5, p1, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific4:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_42

    .line 864
    :cond_37
    return v0

    .line 851
    :pswitch_38
    iget-wide v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific1:J

    iget-wide v5, p1, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific1:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_41

    .line 852
    return v0

    .line 854
    :cond_41
    return v2

    .line 868
    :cond_42
    :goto_42
    return v2

    nop

    :pswitch_data_44
    .packed-switch 0x1
        :pswitch_38
        :pswitch_16
        :pswitch_16
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_17
        :pswitch_17
        :pswitch_17
    .end packed-switch
.end method

.method public blacklist setCodecPriority(I)V
    .registers 2
    .param p1, "codecPriority"    # I

    .line 623
    iput p1, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecPriority:I

    .line 624
    return-void
.end method

.method public blacklist similarCodecFeedingParameters(Landroid/bluetooth/BluetoothCodecConfig;)Z
    .registers 23
    .param p1, "other"    # Landroid/bluetooth/BluetoothCodecConfig;

    .line 805
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_59

    iget-object v2, v0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    iget-object v3, v1, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    goto :goto_59

    .line 808
    :cond_11
    iget v2, v1, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    .line 809
    .local v2, "sampleRate":I
    iget v3, v0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    if-eqz v3, :cond_19

    if-nez v2, :cond_1b

    .line 810
    :cond_19
    iget v2, v0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    .line 812
    :cond_1b
    iget v3, v1, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    .line 813
    .local v3, "bitsPerSample":I
    iget v4, v0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    if-eqz v4, :cond_27

    if-nez v3, :cond_24

    goto :goto_27

    :cond_24
    move/from16 v17, v3

    goto :goto_2b

    .line 814
    :cond_27
    :goto_27
    iget v3, v0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    move/from16 v17, v3

    .line 816
    .end local v3    # "bitsPerSample":I
    .local v17, "bitsPerSample":I
    :goto_2b
    iget v3, v1, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    .line 817
    .local v3, "channelMode":I
    iget v4, v0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    if-eqz v4, :cond_37

    if-nez v3, :cond_34

    goto :goto_37

    :cond_34
    move/from16 v18, v3

    goto :goto_3b

    .line 818
    :cond_37
    :goto_37
    iget v3, v0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    move/from16 v18, v3

    .line 820
    .end local v3    # "channelMode":I
    .local v18, "channelMode":I
    :goto_3b
    new-instance v15, Landroid/bluetooth/BluetoothCodecConfig;

    iget-object v4, v0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    const-wide/16 v13, 0x0

    const-wide/16 v19, 0x0

    const/4 v5, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    move-object v3, v15

    move v6, v2

    move/from16 v7, v17

    move/from16 v8, v18

    move-object v1, v15

    move-wide/from16 v15, v19

    invoke-direct/range {v3 .. v16}, Landroid/bluetooth/BluetoothCodecConfig;-><init>(Landroid/bluetooth/BluetoothCodecType;IIIIJJJJ)V

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothCodecConfig;->sameAudioFeedingParameters(Landroid/bluetooth/BluetoothCodecConfig;)Z

    move-result v1

    return v1

    .line 806
    .end local v2    # "sampleRate":I
    .end local v17    # "bitsPerSample":I
    .end local v18    # "channelMode":I
    :cond_59
    :goto_59
    const/4 v1, 0x0

    return v1
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 11

    .line 423
    const/4 v0, 0x0

    .line 424
    .local v0, "codecName":Ljava/lang/String;
    const v1, 0xf4240

    .line 425
    .local v1, "codecType":I
    iget-object v2, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    if-eqz v2, :cond_14

    .line 426
    iget-object v2, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothCodecType;->getCodecName()Ljava/lang/String;

    move-result-object v0

    .line 427
    iget-object v2, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecType:Landroid/bluetooth/BluetoothCodecType;

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothCodecType;->getNativeCodecType()I

    move-result v1

    .line 430
    :cond_14
    const/4 v2, 0x0

    .line 431
    .local v2, "sampleRateStr":Ljava/lang/String;
    iget v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    const-string v4, "NONE"

    if-nez v3, :cond_1f

    .line 432
    invoke-static {v2, v4}, Landroid/bluetooth/BluetoothCodecConfig;->appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 434
    :cond_1f
    iget v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_2b

    .line 435
    const-string v3, "44100"

    invoke-static {v2, v3}, Landroid/bluetooth/BluetoothCodecConfig;->appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 437
    :cond_2b
    iget v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_37

    .line 438
    const-string v3, "48000"

    invoke-static {v2, v3}, Landroid/bluetooth/BluetoothCodecConfig;->appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 440
    :cond_37
    iget v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    and-int/lit8 v3, v3, 0x4

    if-eqz v3, :cond_43

    .line 441
    const-string v3, "88200"

    invoke-static {v2, v3}, Landroid/bluetooth/BluetoothCodecConfig;->appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 443
    :cond_43
    iget v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    and-int/lit8 v3, v3, 0x8

    if-eqz v3, :cond_4f

    .line 444
    const-string v3, "96000"

    invoke-static {v2, v3}, Landroid/bluetooth/BluetoothCodecConfig;->appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 446
    :cond_4f
    iget v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    and-int/lit8 v3, v3, 0x10

    if-eqz v3, :cond_5b

    .line 447
    const-string v3, "176400"

    invoke-static {v2, v3}, Landroid/bluetooth/BluetoothCodecConfig;->appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 449
    :cond_5b
    iget v3, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    and-int/lit8 v3, v3, 0x20

    if-eqz v3, :cond_67

    .line 450
    const-string v3, "192000"

    invoke-static {v2, v3}, Landroid/bluetooth/BluetoothCodecConfig;->appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 453
    :cond_67
    const/4 v3, 0x0

    .line 454
    .local v3, "bitsPerSampleStr":Ljava/lang/String;
    iget v5, p0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    if-nez v5, :cond_70

    .line 455
    invoke-static {v3, v4}, Landroid/bluetooth/BluetoothCodecConfig;->appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 457
    :cond_70
    iget v5, p0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    and-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_7c

    .line 458
    const-string v5, "16"

    invoke-static {v3, v5}, Landroid/bluetooth/BluetoothCodecConfig;->appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 460
    :cond_7c
    iget v5, p0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    and-int/lit8 v5, v5, 0x2

    if-eqz v5, :cond_88

    .line 461
    const-string v5, "24"

    invoke-static {v3, v5}, Landroid/bluetooth/BluetoothCodecConfig;->appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 463
    :cond_88
    iget v5, p0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    and-int/lit8 v5, v5, 0x4

    if-eqz v5, :cond_94

    .line 464
    const-string v5, "32"

    invoke-static {v3, v5}, Landroid/bluetooth/BluetoothCodecConfig;->appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 467
    :cond_94
    const/4 v5, 0x0

    .line 468
    .local v5, "channelModeStr":Ljava/lang/String;
    iget v6, p0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    if-nez v6, :cond_9d

    .line 469
    invoke-static {v5, v4}, Landroid/bluetooth/BluetoothCodecConfig;->appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 471
    :cond_9d
    iget v4, p0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_a9

    .line 472
    const-string v4, "MONO"

    invoke-static {v5, v4}, Landroid/bluetooth/BluetoothCodecConfig;->appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 474
    :cond_a9
    iget v4, p0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    and-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_b5

    .line 475
    const-string v4, "STEREO"

    invoke-static {v5, v4}, Landroid/bluetooth/BluetoothCodecConfig;->appendCapabilityToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 478
    :cond_b5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "{codecName:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ",mCodecType:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ",mCodecPriority:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v6, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecPriority:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ",mSampleRate:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v6, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    .line 481
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "0x%x"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "("

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ")"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, ",mBitsPerSample:"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v9, p0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    .line 483
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v7, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, ",mChannelMode:"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v9, p0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    .line 488
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v7, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ",mCodecSpecific1:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v6, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific1:J

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ",mCodecSpecific2:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v6, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific2:J

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ",mCodecSpecific3:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v6, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific3:J

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ",mCodecSpecific4:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v6, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific4:J

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "}"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 478
    return-object v4
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 528
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothCodecConfig;->getCodecType()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 529
    iget v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecPriority:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 530
    iget v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mSampleRate:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 531
    iget v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mBitsPerSample:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 532
    iget v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mChannelMode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 533
    iget-wide v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific1:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 534
    iget-wide v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific2:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 535
    iget-wide v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific3:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 536
    iget-wide v0, p0, Landroid/bluetooth/BluetoothCodecConfig;->mCodecSpecific4:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 537
    return-void
.end method
