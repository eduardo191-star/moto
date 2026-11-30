.class public Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;
.super Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;
.source "RfTestOpenSessionParams.java"


# instance fields
.field private final mDestAddressList:Ljava/util/List;

.field private final mDeviceAddress:Landroid/uwb/UwbAddress;

.field private final mDeviceRole:I

.field private final mFcsType:I

.field private final mNoOfControlee:I

.field private final mNoOfPackets:I

.field private final mPhrRangingBit:I

.field private final mPreambleCodeIndex:I

.field private final mPreambleDuration:I

.field private final mPrfMode:I

.field private final mPsduDataRate:I

.field private final mRandomizePsdu:I

.field private final mRframeConfig:I

.field private final mRmarkerRxStart:I

.field private final mRmarkerTxStart:I

.field private final mSecureRangingCswLength:I

.field private final mSecureRangingNefaLevel:I

.field private final mSessionId:I

.field private final mSessionType:I

.field private final mSfdId:I

.field private final mSlotDurationRstu:I

.field private final mStsDetectBitmap:I

.field private final mStsIndex:I

.field private final mStsIndexAutoIncr:I

.field private final mStsSegmentCount:I

.field private final mTgap:I

.field private final mTstart:I

.field private final mTwin:I

.field private final mUwbChannel:I


# direct methods
.method private constructor <init>(IIIILandroid/uwb/UwbAddress;Ljava/util/List;IIIIIIIIIIIIIIIIIIIIIII)V
    .registers 30

    .line 171
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;-><init>()V

    .line 172
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSessionId:I

    .line 173
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSessionType:I

    .line 174
    iput p3, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mUwbChannel:I

    .line 175
    iput p4, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mNoOfControlee:I

    .line 176
    iput-object p5, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mDeviceAddress:Landroid/uwb/UwbAddress;

    .line 177
    iput-object p6, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mDestAddressList:Ljava/util/List;

    .line 178
    iput p7, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSlotDurationRstu:I

    .line 179
    iput p8, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mStsIndex:I

    .line 180
    iput p9, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mFcsType:I

    .line 181
    iput p10, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mDeviceRole:I

    .line 182
    iput p11, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mRframeConfig:I

    .line 183
    iput p12, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPreambleCodeIndex:I

    .line 184
    iput p13, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSfdId:I

    .line 185
    iput p14, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPsduDataRate:I

    .line 186
    iput p15, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPreambleDuration:I

    move/from16 p1, p16

    .line 187
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPrfMode:I

    move/from16 p1, p17

    .line 188
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mStsSegmentCount:I

    move/from16 p1, p18

    .line 189
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSecureRangingNefaLevel:I

    move/from16 p1, p19

    .line 190
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSecureRangingCswLength:I

    move/from16 p1, p20

    .line 191
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mNoOfPackets:I

    move/from16 p1, p21

    .line 192
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mTgap:I

    move/from16 p1, p22

    .line 193
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mTstart:I

    move/from16 p1, p23

    .line 194
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mTwin:I

    move/from16 p1, p24

    .line 195
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mRandomizePsdu:I

    move/from16 p1, p25

    .line 196
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPhrRangingBit:I

    move/from16 p1, p26

    .line 197
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mRmarkerTxStart:I

    move/from16 p1, p27

    .line 198
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mRmarkerRxStart:I

    move/from16 p1, p28

    .line 199
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mStsIndexAutoIncr:I

    move/from16 p1, p29

    .line 200
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mStsDetectBitmap:I

    return-void
.end method

.method synthetic constructor <init>(IIIILandroid/uwb/UwbAddress;Ljava/util/List;IIIIIIIIIIIIIIIIIIIIIIILcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$1;)V
    .registers 31

    .line 61
    invoke-direct/range {p0 .. p29}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;-><init>(IIIILandroid/uwb/UwbAddress;Ljava/util/List;IIIIIIIIIIIIIIIIIIIIIII)V

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;
    .registers 3

    .line 252
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 256
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 258
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->parseBundleVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;

    move-result-object p0

    return-object p0

    .line 261
    :cond_12
    const-string p0, "unknown bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 253
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static parseBundleVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;
    .registers 9

    .line 267
    const-string v0, "device_address"

    .line 268
    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->longToUwbAddress(JI)Landroid/uwb/UwbAddress;

    move-result-object v0

    .line 269
    const-string v1, "dest_address_list"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLongArray(Ljava/lang/String;)[J

    move-result-object v1

    .line 270
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    if-eqz v1, :cond_28

    .line 272
    array-length v4, v1

    const/4 v5, 0x0

    :goto_1a
    if-ge v5, v4, :cond_28

    aget-wide v6, v1, v5

    .line 273
    invoke-static {v6, v7, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->longToUwbAddress(JI)Landroid/uwb/UwbAddress;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1a

    .line 276
    :cond_28
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;-><init>()V

    const-string v2, "channel_number"

    .line 277
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setChannelNumber(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v1

    const-string v2, "number_of_controlees"

    .line 278
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setNumberOfControlee(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v1

    .line 279
    invoke-virtual {v1, v0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setDeviceAddress(Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    .line 280
    invoke-virtual {v0, v3}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setDestAddressList(Ljava/util/List;)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "slot_duration"

    .line 281
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setSlotDurationRstu(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "sts_index"

    .line 282
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "fcs_type"

    .line 283
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setFcsType(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "device_role"

    .line 284
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setDeviceRole(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "rframe_config"

    .line 285
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setRframeConfig(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "preamble_code_index"

    .line 286
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setPreambleCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "sfd_id"

    .line 287
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setSfdId(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "psdu_data_rate"

    .line 288
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setPsduDataRate(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "preamble_duration"

    .line 289
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setPreambleDuration(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "prf_mode"

    .line 290
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setPrfMode(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "sts_segment_count"

    .line 291
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setStsSegmentCount(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "secure_ranging_nefa_level"

    .line 292
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setSecureRangingNefaLevel(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    .line 293
    const-string v1, "secure_ranging_csw_length"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_cb

    const/4 v1, 0x4

    goto :goto_cf

    .line 295
    :cond_cb
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 293
    :goto_cf
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setSecureRangingCswLength(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "number_of_packets"

    .line 296
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setNumberOfPackets(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "t_gap"

    .line 297
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setTgap(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "t_start"

    .line 298
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setTstart(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "t_win"

    .line 299
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setTwin(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "randomize_psdu"

    .line 300
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setRandomizePsdu(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "phr_ranging_bit"

    .line 301
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setPhrRangingBit(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "rmarker_tx_start"

    .line 302
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setRmarkerTxStart(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "rmarker_rx_start"

    .line 303
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setRmarkerRxStart(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "sts_index_auto_incr"

    .line 304
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setStsIndexAutoIncr(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "sts_detect_bitmap_en"

    .line 305
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->setStsDetectBitmap(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;

    move-result-object p0

    .line 306
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getChannelNumber()I
    .registers 1

    .line 320
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mUwbChannel:I

    return p0
.end method

.method public getDestAddressList()Ljava/util/List;
    .registers 1

    .line 332
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mDestAddressList:Ljava/util/List;

    if-eqz p0, :cond_9

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeviceAddress()Landroid/uwb/UwbAddress;
    .registers 1

    .line 328
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mDeviceAddress:Landroid/uwb/UwbAddress;

    return-object p0
.end method

.method public getDeviceRole()I
    .registers 1

    .line 350
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mDeviceRole:I

    return p0
.end method

.method public getFcsType()I
    .registers 1

    .line 345
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mFcsType:I

    return p0
.end method

.method public getNumberOfPackets()I
    .registers 1

    .line 398
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mNoOfPackets:I

    return p0
.end method

.method public getPhrRangingBit()I
    .registers 1

    .line 420
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPhrRangingBit:I

    return p0
.end method

.method public getPreambleCodeIndex()I
    .registers 1

    .line 360
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPreambleCodeIndex:I

    return p0
.end method

.method public getPreambleDuration()I
    .registers 1

    .line 375
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPreambleDuration:I

    return p0
.end method

.method public getPrfMode()I
    .registers 1

    .line 380
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPrfMode:I

    return p0
.end method

.method public getPsduDataRate()I
    .registers 1

    .line 370
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPsduDataRate:I

    return p0
.end method

.method public getRandomizePsdu()I
    .registers 1

    .line 415
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mRandomizePsdu:I

    return p0
.end method

.method public getRframeConfig()I
    .registers 1

    .line 355
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mRframeConfig:I

    return p0
.end method

.method public getRmarkerRxStart()I
    .registers 1

    .line 428
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mRmarkerRxStart:I

    return p0
.end method

.method public getRmarkerTxStart()I
    .registers 1

    .line 424
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mRmarkerTxStart:I

    return p0
.end method

.method public getSecureRangingCswLength()I
    .registers 1

    .line 394
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSecureRangingCswLength:I

    return p0
.end method

.method public getSecureRangingNefaLevel()I
    .registers 1

    .line 390
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSecureRangingNefaLevel:I

    return p0
.end method

.method public getSessionId()I
    .registers 1

    .line 310
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSessionId:I

    return p0
.end method

.method public getSessionType()I
    .registers 1

    .line 315
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSessionType:I

    return p0
.end method

.method public getSfdId()I
    .registers 1

    .line 365
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSfdId:I

    return p0
.end method

.method public getSlotDurationRstu()I
    .registers 1

    .line 336
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSlotDurationRstu:I

    return p0
.end method

.method public getStsDetectBitmap()I
    .registers 1

    .line 438
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mStsDetectBitmap:I

    return p0
.end method

.method public getStsIndex()I
    .registers 1

    .line 340
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mStsIndex:I

    return p0
.end method

.method public getStsIndexAutoIncr()I
    .registers 1

    .line 433
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mStsIndexAutoIncr:I

    return p0
.end method

.method public getStsSegmentCount()I
    .registers 1

    .line 385
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mStsSegmentCount:I

    return p0
.end method

.method public getTgap()I
    .registers 1

    .line 402
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mTgap:I

    return p0
.end method

.method public getTstart()I
    .registers 1

    .line 406
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mTstart:I

    return p0
.end method

.method public getTwin()I
    .registers 1

    .line 410
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mTwin:I

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 9

    .line 210
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 211
    const-string v1, "session_id"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSessionId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 212
    const-string v1, "session_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSessionType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 213
    const-string v1, "channel_number"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mUwbChannel:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 214
    const-string v1, "number_of_controlees"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mNoOfControlee:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 215
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mDeviceAddress:Landroid/uwb/UwbAddress;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->uwbAddressToLong(Landroid/uwb/UwbAddress;)J

    move-result-wide v1

    const-string v3, "device_address"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 216
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mDestAddressList:Ljava/util/List;

    if-eqz v1, :cond_57

    .line 217
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [J

    .line 219
    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mDestAddressList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_3c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_52

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/uwb/UwbAddress;

    add-int/lit8 v5, v3, 0x1

    .line 220
    invoke-static {v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->uwbAddressToLong(Landroid/uwb/UwbAddress;)J

    move-result-wide v6

    aput-wide v6, v1, v3

    move v3, v5

    goto :goto_3c

    .line 222
    :cond_52
    const-string v2, "dest_address_list"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putLongArray(Ljava/lang/String;[J)V

    .line 224
    :cond_57
    const-string v1, "slot_duration"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSlotDurationRstu:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 225
    const-string v1, "sts_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mStsIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 226
    const-string v1, "fcs_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mFcsType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 227
    const-string v1, "device_role"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mDeviceRole:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 228
    const-string v1, "rframe_config"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mRframeConfig:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 229
    const-string v1, "preamble_code_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPreambleCodeIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 230
    const-string v1, "sfd_id"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSfdId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 231
    const-string v1, "psdu_data_rate"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPsduDataRate:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 232
    const-string v1, "preamble_duration"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPreambleDuration:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 233
    const-string v1, "prf_mode"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPrfMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 234
    const-string v1, "sts_segment_count"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mStsSegmentCount:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 235
    const-string v1, "secure_ranging_nefa_level"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSecureRangingNefaLevel:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 236
    const-string v1, "secure_ranging_csw_length"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mSecureRangingCswLength:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 237
    const-string v1, "number_of_packets"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mNoOfPackets:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 238
    const-string v1, "t_gap"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mTgap:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 239
    const-string v1, "t_start"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mTstart:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 240
    const-string v1, "t_win"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mTwin:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 241
    const-string v1, "randomize_psdu"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mRandomizePsdu:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 242
    const-string v1, "phr_ranging_bit"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mPhrRangingBit:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 243
    const-string v1, "rmarker_tx_start"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mRmarkerTxStart:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 244
    const-string v1, "rmarker_rx_start"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mRmarkerRxStart:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 245
    const-string v1, "sts_index_auto_incr"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mStsIndexAutoIncr:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 246
    const-string v1, "sts_detect_bitmap_en"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->mStsDetectBitmap:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
