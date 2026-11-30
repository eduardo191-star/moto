.class public final Landroid/bluetooth/BluetoothLeAudioCodecConfig;
.super Ljava/lang/Object;
.source "BluetoothLeAudioCodecConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/bluetooth/BluetoothLeAudioCodecConfig$Builder;,
        Landroid/bluetooth/BluetoothLeAudioCodecConfig$FrameDuration;,
        Landroid/bluetooth/BluetoothLeAudioCodecConfig$ChannelCount;,
        Landroid/bluetooth/BluetoothLeAudioCodecConfig$BitsPerSample;,
        Landroid/bluetooth/BluetoothLeAudioCodecConfig$SampleRate;,
        Landroid/bluetooth/BluetoothLeAudioCodecConfig$CodecPriority;,
        Landroid/bluetooth/BluetoothLeAudioCodecConfig$SourceCodecType;
    }
.end annotation


# static fields
.field public static final whitelist BITS_PER_SAMPLE_16:I = 0x1

.field public static final whitelist BITS_PER_SAMPLE_24:I = 0x2

.field public static final whitelist BITS_PER_SAMPLE_32:I = 0x8

.field public static final whitelist BITS_PER_SAMPLE_NONE:I = 0x0

.field public static final whitelist CHANNEL_COUNT_1:I = 0x1

.field public static final whitelist CHANNEL_COUNT_2:I = 0x2

.field public static final whitelist CHANNEL_COUNT_NONE:I = 0x0

.field public static final whitelist CODEC_PRIORITY_DEFAULT:I = 0x0

.field public static final whitelist CODEC_PRIORITY_DISABLED:I = -0x1

.field public static final whitelist CODEC_PRIORITY_HIGHEST:I = 0xf4240

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/bluetooth/BluetoothLeAudioCodecConfig;",
            ">;"
        }
    .end annotation
.end field

.field public static final whitelist FRAME_DURATION_10000:I = 0x2

.field public static final whitelist FRAME_DURATION_7500:I = 0x1

.field public static final whitelist FRAME_DURATION_NONE:I = 0x0

.field public static final whitelist SAMPLE_RATE_11025:I = 0x2

.field public static final whitelist SAMPLE_RATE_16000:I = 0x4

.field public static final whitelist SAMPLE_RATE_176400:I = 0x400

.field public static final whitelist SAMPLE_RATE_192000:I = 0x800

.field public static final whitelist SAMPLE_RATE_22050:I = 0x8

.field public static final whitelist SAMPLE_RATE_24000:I = 0x10

.field public static final whitelist SAMPLE_RATE_32000:I = 0x20

.field public static final whitelist SAMPLE_RATE_384000:I = 0x1000

.field public static final whitelist SAMPLE_RATE_44100:I = 0x40

.field public static final whitelist SAMPLE_RATE_48000:I = 0x80

.field public static final whitelist SAMPLE_RATE_8000:I = 0x1

.field public static final whitelist SAMPLE_RATE_88200:I = 0x100

.field public static final whitelist SAMPLE_RATE_96000:I = 0x200

.field public static final whitelist SAMPLE_RATE_NONE:I = 0x0

.field public static final whitelist SOURCE_CODEC_TYPE_INVALID:I = 0xf4240

.field public static final whitelist SOURCE_CODEC_TYPE_LC3:I = 0x0

.field public static final whitelist SOURCE_CODEC_TYPE_LHDC_LEA:I = 0x1


# instance fields
.field private final blacklist mBitsPerSample:I

.field private final blacklist mChannelCount:I

.field private final blacklist mCodecPriority:I

.field private final blacklist mCodecType:I

.field private final blacklist mFrameDuration:I

.field private final blacklist mMaxOctetsPerFrame:I

.field private final blacklist mMinOctetsPerFrame:I

.field private final blacklist mOctetsPerFrame:I

.field private final blacklist mSampleRate:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 269
    new-instance v0, Landroid/bluetooth/BluetoothLeAudioCodecConfig$1;

    invoke-direct {v0}, Landroid/bluetooth/BluetoothLeAudioCodecConfig$1;-><init>()V

    sput-object v0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(IIIIIIIII)V
    .registers 10
    .param p1, "codecType"    # I
    .param p2, "codecPriority"    # I
    .param p3, "sampleRate"    # I
    .param p4, "bitsPerSample"    # I
    .param p5, "channelCount"    # I
    .param p6, "frameDuration"    # I
    .param p7, "octetsPerFrame"    # I
    .param p8, "minOctetsPerFrame"    # I
    .param p9, "maxOctetsPerFrame"    # I

    .line 250
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 251
    iput p1, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mCodecType:I

    .line 252
    iput p2, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mCodecPriority:I

    .line 253
    iput p3, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mSampleRate:I

    .line 254
    iput p4, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mBitsPerSample:I

    .line 255
    iput p5, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mChannelCount:I

    .line 256
    iput p6, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mFrameDuration:I

    .line 257
    iput p7, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mOctetsPerFrame:I

    .line 258
    iput p8, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mMinOctetsPerFrame:I

    .line 259
    iput p9, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mMaxOctetsPerFrame:I

    .line 260
    return-void
.end method

.method synthetic constructor blacklist <init>(IIIIIIIIILandroid/bluetooth/BluetoothLeAudioCodecConfig-IA;)V
    .registers 11

    invoke-direct/range {p0 .. p9}, Landroid/bluetooth/BluetoothLeAudioCodecConfig;-><init>(IIIIIIIII)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 264
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 6
    .param p1, "o"    # Ljava/lang/Object;

    .line 411
    instance-of v0, p1, Landroid/bluetooth/BluetoothLeAudioCodecConfig;

    const/4 v1, 0x0

    if-eqz v0, :cond_54

    .line 412
    move-object v0, p1

    check-cast v0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;

    .line 413
    .local v0, "other":Landroid/bluetooth/BluetoothLeAudioCodecConfig;
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->getCodecType()I

    move-result v2

    iget v3, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mCodecType:I

    if-ne v2, v3, :cond_52

    .line 414
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->getCodecPriority()I

    move-result v2

    iget v3, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mCodecPriority:I

    if-ne v2, v3, :cond_52

    .line 415
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->getSampleRate()I

    move-result v2

    iget v3, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mSampleRate:I

    if-ne v2, v3, :cond_52

    .line 416
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->getBitsPerSample()I

    move-result v2

    iget v3, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mBitsPerSample:I

    if-ne v2, v3, :cond_52

    .line 417
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->getChannelCount()I

    move-result v2

    iget v3, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mChannelCount:I

    if-ne v2, v3, :cond_52

    .line 418
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->getFrameDuration()I

    move-result v2

    iget v3, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mFrameDuration:I

    if-ne v2, v3, :cond_52

    .line 419
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->getOctetsPerFrame()I

    move-result v2

    iget v3, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mOctetsPerFrame:I

    if-ne v2, v3, :cond_52

    .line 420
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->getMinOctetsPerFrame()I

    move-result v2

    iget v3, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mMinOctetsPerFrame:I

    if-ne v2, v3, :cond_52

    .line 421
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->getMaxOctetsPerFrame()I

    move-result v2

    iget v3, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mMaxOctetsPerFrame:I

    if-ne v2, v3, :cond_52

    const/4 v1, 0x1

    goto :goto_53

    :cond_52
    nop

    .line 413
    :goto_53
    return v1

    .line 423
    .end local v0    # "other":Landroid/bluetooth/BluetoothLeAudioCodecConfig;
    :cond_54
    return v1
.end method

.method public whitelist getBitsPerSample()I
    .registers 2

    .line 381
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mBitsPerSample:I

    return v0
.end method

.method public whitelist getChannelCount()I
    .registers 2

    .line 386
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mChannelCount:I

    return v0
.end method

.method public whitelist getCodecName()Ljava/lang/String;
    .registers 3

    .line 351
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mCodecType:I

    sparse-switch v0, :sswitch_data_2a

    .line 361
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN CODEC("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mCodecType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 357
    :sswitch_21
    const-string v0, "INVALID CODEC"

    return-object v0

    .line 355
    :sswitch_24
    const-string v0, "LHDC_LEA"

    return-object v0

    .line 353
    :sswitch_27
    const-string v0, "LC3"

    return-object v0

    :sswitch_data_2a
    .sparse-switch
        0x0 -> :sswitch_27
        0x1 -> :sswitch_24
        0xf4240 -> :sswitch_21
    .end sparse-switch
.end method

.method public whitelist getCodecPriority()I
    .registers 2

    .line 371
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mCodecPriority:I

    return v0
.end method

.method public whitelist getCodecType()I
    .registers 2

    .line 342
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mCodecType:I

    return v0
.end method

.method public whitelist getFrameDuration()I
    .registers 2

    .line 391
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mFrameDuration:I

    return v0
.end method

.method public whitelist getMaxOctetsPerFrame()I
    .registers 2

    .line 406
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mMaxOctetsPerFrame:I

    return v0
.end method

.method public whitelist getMinOctetsPerFrame()I
    .registers 2

    .line 401
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mMinOctetsPerFrame:I

    return v0
.end method

.method public whitelist getOctetsPerFrame()I
    .registers 2

    .line 396
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mOctetsPerFrame:I

    return v0
.end method

.method public whitelist getSampleRate()I
    .registers 2

    .line 376
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mSampleRate:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 11

    .line 432
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mCodecType:I

    .line 433
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mCodecPriority:I

    .line 434
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mSampleRate:I

    .line 435
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mBitsPerSample:I

    .line 436
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mChannelCount:I

    .line 437
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mFrameDuration:I

    .line 438
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mOctetsPerFrame:I

    .line 439
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mMinOctetsPerFrame:I

    .line 440
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mMaxOctetsPerFrame:I

    .line 441
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array/range {v1 .. v9}, [Ljava/lang/Object;

    move-result-object v0

    .line 432
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 313
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{codecName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 314
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->getCodecName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",mCodecType:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mCodecType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",mCodecPriority:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mCodecPriority:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",mSampleRate:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mSampleRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",mBitsPerSample:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mBitsPerSample:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",mChannelCount:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mChannelCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",mFrameDuration:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mFrameDuration:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",mOctetsPerFrame:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mOctetsPerFrame:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",mMinOctetsPerFrame:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mMinOctetsPerFrame:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",mMaxOctetsPerFrame:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mMaxOctetsPerFrame:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 313
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 300
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mCodecType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 301
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mCodecPriority:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 302
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mSampleRate:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 303
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mBitsPerSample:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 304
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mChannelCount:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 305
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mFrameDuration:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 306
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mOctetsPerFrame:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 307
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mMinOctetsPerFrame:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 308
    iget v0, p0, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->mMaxOctetsPerFrame:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 309
    return-void
.end method
