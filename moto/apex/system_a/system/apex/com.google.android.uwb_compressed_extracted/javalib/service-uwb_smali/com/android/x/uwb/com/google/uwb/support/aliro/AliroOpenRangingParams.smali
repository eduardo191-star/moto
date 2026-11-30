.class public Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;
.super Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;
.source "AliroOpenRangingParams.java"


# instance fields
.field private final mAbsoluteInitiationTimeUs:J

.field private final mChannel:I

.field private final mHopModeKey:I

.field private final mHoppingConfigMode:I

.field private final mHoppingSequence:I

.field private final mInitiationTimeMs:J

.field private final mMacModeOffset:I

.field private mMacModeRound:I

.field private final mNumChapsPerSlot:I

.field private final mNumResponderNodes:I

.field private final mNumSlotsPerRound:I

.field private final mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

.field private final mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

.field private final mRanMultiplier:I

.field private mRangeDataNtfAoaAzimuthLower:D

.field private mRangeDataNtfAoaAzimuthUpper:D

.field private mRangeDataNtfAoaElevationLower:D

.field private mRangeDataNtfAoaElevationUpper:D

.field private final mRangeDataNtfConfig:I

.field private final mRangeDataNtfProximityFar:I

.field private final mRangeDataNtfProximityNear:I

.field private final mSessionId:I

.field private final mSessionKey:[B

.field private final mSessionType:I

.field private final mStsConfig:I

.field private final mStsIndex:I

.field private final mSyncCodeIndex:I

.field private mUrskTtl:I

.field private final mUwbConfig:I


# direct methods
.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;ILcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;IIIIIIIIIIIIJJIIIDDDDI[BIII)V
    .registers 36

    .line 149
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;-><init>()V

    .line 150
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    .line 151
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mUwbConfig:I

    .line 152
    iput-object p3, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    .line 153
    iput p4, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionId:I

    .line 154
    iput p5, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionType:I

    .line 155
    iput p6, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRanMultiplier:I

    .line 156
    iput p7, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mChannel:I

    .line 157
    iput p8, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumChapsPerSlot:I

    .line 158
    iput p9, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumResponderNodes:I

    .line 159
    iput p10, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumSlotsPerRound:I

    .line 160
    iput p11, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSyncCodeIndex:I

    .line 161
    iput p12, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHopModeKey:I

    .line 162
    iput p13, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHoppingConfigMode:I

    .line 163
    iput p14, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHoppingSequence:I

    .line 164
    iput p15, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mStsIndex:I

    move-wide/from16 p1, p16

    .line 165
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mInitiationTimeMs:J

    move-wide/from16 p1, p18

    .line 166
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mAbsoluteInitiationTimeUs:J

    move/from16 p1, p20

    .line 167
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfConfig:I

    move/from16 p1, p21

    .line 168
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfProximityNear:I

    move/from16 p1, p22

    .line 169
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfProximityFar:I

    move-wide/from16 p1, p23

    .line 170
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaAzimuthLower:D

    move-wide/from16 p1, p25

    .line 171
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaAzimuthUpper:D

    move-wide/from16 p1, p27

    .line 172
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaElevationLower:D

    move-wide/from16 p1, p29

    .line 173
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaElevationUpper:D

    move/from16 p1, p31

    .line 174
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mStsConfig:I

    move-object/from16 p1, p32

    .line 175
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionKey:[B

    move/from16 p1, p33

    .line 176
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mMacModeRound:I

    move/from16 p1, p34

    .line 177
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mMacModeOffset:I

    move/from16 p1, p35

    .line 178
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mUrskTtl:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;ILcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;IIIIIIIIIIIIJJIIIDDDDI[BIIILcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$1;)V
    .registers 37

    .line 42
    invoke-direct/range {p0 .. p35}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;ILcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;IIIIIIIIIIIIJJIIIDDDDI[BIII)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mUwbConfig:I

    return p0
.end method

.method static synthetic access$1000(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSyncCodeIndex:I

    return p0
.end method

.method static synthetic access$1100(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHopModeKey:I

    return p0
.end method

.method static synthetic access$1200(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHoppingConfigMode:I

    return p0
.end method

.method static synthetic access$1300(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHoppingSequence:I

    return p0
.end method

.method static synthetic access$1400(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mStsIndex:I

    return p0
.end method

.method static synthetic access$1500(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)J
    .registers 3

    .line 42
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mInitiationTimeMs:J

    return-wide v0
.end method

.method static synthetic access$1600(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)J
    .registers 3

    .line 42
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mAbsoluteInitiationTimeUs:J

    return-wide v0
.end method

.method static synthetic access$1700(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfConfig:I

    return p0
.end method

.method static synthetic access$1800(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfProximityNear:I

    return p0
.end method

.method static synthetic access$1900(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfProximityFar:I

    return p0
.end method

.method static synthetic access$200(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)D
    .registers 3

    .line 42
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaAzimuthLower:D

    return-wide v0
.end method

.method static synthetic access$2100(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)D
    .registers 3

    .line 42
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaAzimuthUpper:D

    return-wide v0
.end method

.method static synthetic access$2200(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)D
    .registers 3

    .line 42
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaElevationLower:D

    return-wide v0
.end method

.method static synthetic access$2300(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)D
    .registers 3

    .line 42
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaElevationUpper:D

    return-wide v0
.end method

.method static synthetic access$2400(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mStsConfig:I

    return p0
.end method

.method static synthetic access$2500(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)[B
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionKey:[B

    return-object p0
.end method

.method static synthetic access$2600(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mMacModeRound:I

    return p0
.end method

.method static synthetic access$2700(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mMacModeOffset:I

    return p0
.end method

.method static synthetic access$2800(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mUrskTtl:I

    return p0
.end method

.method static synthetic access$300(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionId:I

    return p0
.end method

.method static synthetic access$400(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionType:I

    return p0
.end method

.method static synthetic access$500(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRanMultiplier:I

    return p0
.end method

.method static synthetic access$600(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mChannel:I

    return p0
.end method

.method static synthetic access$700(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumChapsPerSlot:I

    return p0
.end method

.method static synthetic access$800(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumResponderNodes:I

    return p0
.end method

.method static synthetic access$900(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumSlotsPerRound:I

    return p0
.end method

.method private static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 191
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 193
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;
    .registers 3

    .line 245
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 249
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 251
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->parseBundleVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    move-result-object p0

    return-object p0

    .line 254
    :cond_12
    const-string p0, "unknown bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 246
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static intArrayToByteArray([I)[B
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 202
    :cond_4
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 203
    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_13

    .line 204
    aget v2, p0, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_13
    return-object v0
.end method

.method private static parseBundleVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;
    .registers 6

    .line 259
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;-><init>()V

    const-string v1, "protocol_version"

    .line 262
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 261
    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;->fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    move-result-object v1

    .line 260
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "uwb_config"

    .line 263
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "pulse_shape_combo"

    .line 266
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 265
    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    move-result-object v1

    .line 264
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setPulseShapeCombo(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "session_id"

    .line 267
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "ran_multiplier"

    .line 268
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "channel"

    .line 269
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setChannel(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "num_chaps_per_slot"

    .line 270
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setNumChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "num_responder_nodes"

    .line 271
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setNumResponderNodes(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "num_slots_per_round"

    .line 272
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setNumSlotsPerRound(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "sync_code_index"

    .line 273
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setSyncCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "hop_mode_key"

    .line 274
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setHopModeKey(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "hopping_config_mode"

    .line 275
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "hopping_sequence"

    .line 276
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "sts_index"

    .line 277
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "initiation_time_ms"

    .line 278
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setInitiationTimeMs(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "absolute_initiation_time_us"

    .line 279
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setAbsoluteInitiationTimeUs(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    .line 281
    const-string v1, "range_data_ntf_config"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 280
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_proximity_near"

    .line 283
    invoke-virtual {p0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 282
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setRangeDataNtfProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_proximity_far"

    const/16 v3, 0x4e20

    .line 286
    invoke-virtual {p0, v1, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 285
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setRangeDataNtfProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_aoa_azimuth_lower"

    const-wide v3, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    .line 289
    invoke-virtual {p0, v1, v3, v4}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v3

    .line 288
    invoke-virtual {v0, v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setRangeDataNtfAoaAzimuthLower(D)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_aoa_azimuth_upper"

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    .line 292
    invoke-virtual {p0, v1, v3, v4}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v3

    .line 291
    invoke-virtual {v0, v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setRangeDataNtfAoaAzimuthUpper(D)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_aoa_elevation_lower"

    const-wide v3, -0x4006de04abbbd2e8L    # -1.5707963267948966

    .line 295
    invoke-virtual {p0, v1, v3, v4}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v3

    .line 294
    invoke-virtual {v0, v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setRangeDataNtfAoaElevationLower(D)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_aoa_elevation_upper"

    const-wide v3, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 298
    invoke-virtual {p0, v1, v3, v4}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v3

    .line 297
    invoke-virtual {v0, v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setRangeDataNtfAoaElevationUpper(D)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "sts_config"

    .line 300
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setStsConfig(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "session_key"

    .line 301
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->intArrayToByteArray([I)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setSessionKey([B)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "mac_mode_round"

    .line 302
    invoke-virtual {p0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setMacModeRound(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "mac_mode_offset"

    .line 303
    invoke-virtual {p0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setMacModeOffset(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "ursk_ttl"

    const/16 v2, 0x2d0

    .line 304
    invoke-virtual {p0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setUrskTtl(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object p0

    .line 305
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getAbsoluteInitiationTimeUs()J
    .registers 3

    .line 380
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mAbsoluteInitiationTimeUs:J

    return-wide v0
.end method

.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getChannel()I
    .registers 1

    .line 337
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mChannel:I

    return p0
.end method

.method public getHopModeKey()I
    .registers 1

    .line 358
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHopModeKey:I

    return p0
.end method

.method public getHoppingConfigMode()I
    .registers 1

    .line 363
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHoppingConfigMode:I

    return p0
.end method

.method public getHoppingSequence()I
    .registers 1

    .line 368
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHoppingSequence:I

    return p0
.end method

.method public getInitiationTimeMs()J
    .registers 3

    .line 376
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mInitiationTimeMs:J

    return-wide v0
.end method

.method public getMacModeOffset()I
    .registers 1

    .line 432
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mMacModeOffset:I

    return p0
.end method

.method public getMacModeRound()I
    .registers 1

    .line 428
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mMacModeRound:I

    return p0
.end method

.method public getNumChapsPerSlot()I
    .registers 1

    .line 341
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumChapsPerSlot:I

    return p0
.end method

.method public getNumResponderNodes()I
    .registers 1

    .line 345
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumResponderNodes:I

    return p0
.end method

.method public getNumSlotsPerRound()I
    .registers 1

    .line 349
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumSlotsPerRound:I

    return p0
.end method

.method public getProtocolVersion()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;
    .registers 1

    .line 309
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    return-object p0
.end method

.method public getPulseShapeCombo()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;
    .registers 1

    .line 318
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    return-object p0
.end method

.method public getRanMultiplier()I
    .registers 1

    .line 332
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRanMultiplier:I

    return p0
.end method

.method public getRangeDataNtfAoaAzimuthLower()D
    .registers 3

    .line 397
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaAzimuthLower:D

    return-wide v0
.end method

.method public getRangeDataNtfAoaAzimuthUpper()D
    .registers 3

    .line 401
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaAzimuthUpper:D

    return-wide v0
.end method

.method public getRangeDataNtfAoaElevationLower()D
    .registers 3

    .line 405
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaElevationLower:D

    return-wide v0
.end method

.method public getRangeDataNtfAoaElevationUpper()D
    .registers 3

    .line 409
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaElevationUpper:D

    return-wide v0
.end method

.method public getRangeDataNtfConfig()I
    .registers 1

    .line 385
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfConfig:I

    return p0
.end method

.method public getRangeDataNtfProximityFar()I
    .registers 1

    .line 393
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfProximityFar:I

    return p0
.end method

.method public getRangeDataNtfProximityNear()I
    .registers 1

    .line 389
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfProximityNear:I

    return p0
.end method

.method public getSessionId()I
    .registers 1

    .line 322
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionId:I

    return p0
.end method

.method public getSessionKey()[B
    .registers 1

    .line 424
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionKey:[B

    return-object p0
.end method

.method public getSessionType()I
    .registers 1

    .line 327
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionType:I

    return p0
.end method

.method public getStsIndex()I
    .registers 1

    .line 372
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mStsIndex:I

    return p0
.end method

.method public getSyncCodeIndex()I
    .registers 1

    .line 354
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSyncCodeIndex:I

    return p0
.end method

.method public getUrskTtl()I
    .registers 1

    .line 412
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mUrskTtl:I

    return p0
.end method

.method public getUwbConfig()I
    .registers 1

    .line 314
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mUwbConfig:I

    return p0
.end method

.method public toBuilder()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;
    .registers 2

    .line 416
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    invoke-direct {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)V

    return-object v0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 5

    .line 211
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 212
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "protocol_version"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    const-string v1, "uwb_config"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mUwbConfig:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 214
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pulse_shape_combo"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    const-string v1, "session_id"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 216
    const-string v1, "session_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 217
    const-string v1, "ran_multiplier"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRanMultiplier:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 218
    const-string v1, "channel"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mChannel:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 219
    const-string v1, "num_chaps_per_slot"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumChapsPerSlot:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 220
    const-string v1, "num_responder_nodes"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumResponderNodes:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 221
    const-string v1, "num_slots_per_round"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mNumSlotsPerRound:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 222
    const-string v1, "sync_code_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSyncCodeIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 223
    const-string v1, "hop_mode_key"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHopModeKey:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 224
    const-string v1, "hopping_config_mode"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHoppingConfigMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 225
    const-string v1, "hopping_sequence"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mHoppingSequence:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 226
    const-string v1, "sts_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mStsIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 227
    const-string v1, "initiation_time_ms"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mInitiationTimeMs:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 228
    const-string v1, "absolute_initiation_time_us"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mAbsoluteInitiationTimeUs:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 229
    const-string v1, "range_data_ntf_config"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfConfig:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 230
    const-string v1, "range_data_ntf_proximity_near"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfProximityNear:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 231
    const-string v1, "range_data_ntf_proximity_far"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfProximityFar:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 232
    const-string v1, "range_data_ntf_aoa_azimuth_lower"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaAzimuthLower:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 233
    const-string v1, "range_data_ntf_aoa_azimuth_upper"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaAzimuthUpper:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 234
    const-string v1, "range_data_ntf_aoa_elevation_lower"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaElevationLower:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 235
    const-string v1, "range_data_ntf_aoa_elevation_upper"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mRangeDataNtfAoaElevationUpper:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 236
    const-string v1, "sts_config"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mStsConfig:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 237
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mSessionKey:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "session_key"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 238
    const-string v1, "mac_mode_round"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mMacModeRound:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 239
    const-string v1, "mac_mode_offset"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mMacModeOffset:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 240
    const-string v1, "ursk_ttl"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->mUrskTtl:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
