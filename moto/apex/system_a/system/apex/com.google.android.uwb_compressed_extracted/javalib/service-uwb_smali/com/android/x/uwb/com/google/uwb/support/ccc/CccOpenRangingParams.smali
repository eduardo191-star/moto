.class public Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;
.super Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;
.source "CccOpenRangingParams.java"


# instance fields
.field private final mAbsoluteInitiationTimeUs:J

.field private final mChannel:I

.field private final mHopModeKey:I

.field private final mHoppingConfigMode:I

.field private final mHoppingSequence:I

.field private final mInitiationTimeMs:J

.field private final mNumChapsPerSlot:I

.field private final mNumResponderNodes:I

.field private final mNumSlotsPerRound:I

.field private final mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

.field private final mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

.field private final mRanMultiplier:I

.field private mRangeDataNtfAoaAzimuthLower:D

.field private mRangeDataNtfAoaAzimuthUpper:D

.field private mRangeDataNtfAoaElevationLower:D

.field private mRangeDataNtfAoaElevationUpper:D

.field private final mRangeDataNtfConfig:I

.field private final mRangeDataNtfProximityFar:I

.field private final mRangeDataNtfProximityNear:I

.field private final mSessionId:I

.field private final mSessionType:I

.field private final mStsIndex:I

.field private final mSyncCodeIndex:I

.field private mUrskTtl:I

.field private final mUwbConfig:I


# direct methods
.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;ILcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;IIIIIIIIIIIIJJIIIDDDDI)V
    .registers 32

    .line 138
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;-><init>()V

    .line 139
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    .line 140
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mUwbConfig:I

    .line 141
    iput-object p3, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

    .line 142
    iput p4, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSessionId:I

    .line 143
    iput p5, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSessionType:I

    .line 144
    iput p6, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRanMultiplier:I

    .line 145
    iput p12, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHopModeKey:I

    .line 146
    iput p7, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mChannel:I

    .line 147
    iput p8, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumChapsPerSlot:I

    .line 148
    iput p9, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumResponderNodes:I

    .line 149
    iput p10, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumSlotsPerRound:I

    .line 150
    iput p11, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSyncCodeIndex:I

    .line 151
    iput p13, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHoppingConfigMode:I

    .line 152
    iput p14, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHoppingSequence:I

    .line 153
    iput p15, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mStsIndex:I

    move-wide/from16 p1, p16

    .line 154
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mInitiationTimeMs:J

    move-wide/from16 p1, p18

    .line 155
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mAbsoluteInitiationTimeUs:J

    move/from16 p1, p20

    .line 156
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfConfig:I

    move/from16 p1, p21

    .line 157
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfProximityNear:I

    move/from16 p1, p22

    .line 158
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfProximityFar:I

    move-wide/from16 p1, p23

    .line 159
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaAzimuthLower:D

    move-wide/from16 p1, p25

    .line 160
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaAzimuthUpper:D

    move-wide/from16 p1, p27

    .line 161
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaElevationLower:D

    move-wide/from16 p1, p29

    .line 162
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaElevationUpper:D

    move/from16 p1, p31

    .line 163
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mUrskTtl:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;ILcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;IIIIIIIIIIIIJJIIIDDDDILcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$1;)V
    .registers 33

    .line 45
    invoke-direct/range {p0 .. p31}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;ILcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;IIIIIIIIIIIIJJIIIDDDDI)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;
    .registers 1

    .line 45
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mUwbConfig:I

    return p0
.end method

.method static synthetic access$1000(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSyncCodeIndex:I

    return p0
.end method

.method static synthetic access$1100(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHopModeKey:I

    return p0
.end method

.method static synthetic access$1200(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHoppingConfigMode:I

    return p0
.end method

.method static synthetic access$1300(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHoppingSequence:I

    return p0
.end method

.method static synthetic access$1400(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mStsIndex:I

    return p0
.end method

.method static synthetic access$1500(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)J
    .registers 3

    .line 45
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mInitiationTimeMs:J

    return-wide v0
.end method

.method static synthetic access$1600(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)J
    .registers 3

    .line 45
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mAbsoluteInitiationTimeUs:J

    return-wide v0
.end method

.method static synthetic access$1700(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfConfig:I

    return p0
.end method

.method static synthetic access$1800(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfProximityNear:I

    return p0
.end method

.method static synthetic access$1900(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfProximityFar:I

    return p0
.end method

.method static synthetic access$200(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;
    .registers 1

    .line 45
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)D
    .registers 3

    .line 45
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaAzimuthLower:D

    return-wide v0
.end method

.method static synthetic access$2100(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)D
    .registers 3

    .line 45
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaAzimuthUpper:D

    return-wide v0
.end method

.method static synthetic access$2200(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)D
    .registers 3

    .line 45
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaElevationLower:D

    return-wide v0
.end method

.method static synthetic access$2300(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)D
    .registers 3

    .line 45
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaElevationUpper:D

    return-wide v0
.end method

.method static synthetic access$2400(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mUrskTtl:I

    return p0
.end method

.method static synthetic access$300(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSessionId:I

    return p0
.end method

.method static synthetic access$400(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSessionType:I

    return p0
.end method

.method static synthetic access$500(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRanMultiplier:I

    return p0
.end method

.method static synthetic access$600(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mChannel:I

    return p0
.end method

.method static synthetic access$700(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumChapsPerSlot:I

    return p0
.end method

.method static synthetic access$800(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumResponderNodes:I

    return p0
.end method

.method static synthetic access$900(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumSlotsPerRound:I

    return p0
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;
    .registers 3

    .line 203
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 207
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 209
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->parseBundleVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    move-result-object p0

    return-object p0

    .line 212
    :cond_12
    const-string p0, "unknown bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 204
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static parseBundleVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;
    .registers 5

    .line 217
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;-><init>()V

    const-string v1, "protocol_version"

    .line 220
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 219
    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;->fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    move-result-object v1

    .line 218
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "uwb_config"

    .line 221
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "pulse_shape_combo"

    .line 224
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 223
    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;->fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

    move-result-object v1

    .line 222
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setPulseShapeCombo(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "session_id"

    .line 225
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "ran_multiplier"

    .line 226
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "channel"

    .line 227
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setChannel(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "num_chaps_per_slot"

    .line 228
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setNumChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "num_responder_nodes"

    .line 229
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setNumResponderNodes(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "num_slots_per_round"

    .line 230
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setNumSlotsPerRound(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "sync_code_index"

    .line 231
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setSyncCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "hop_mode_key"

    .line 232
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setHopModeKey(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "hopping_config_mode"

    .line 233
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "hopping_sequence"

    .line 234
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "sts_index"

    .line 235
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "initiation_time_ms"

    .line 236
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setInitiationTimeMs(J)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "absolute_initiation_time_us"

    .line 237
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setAbsoluteInitiationTimeUs(J)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    .line 239
    const-string v1, "range_data_ntf_config"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 238
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_proximity_near"

    .line 241
    invoke-virtual {p0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 240
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRangeDataNtfProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_proximity_far"

    const/16 v2, 0x4e20

    .line 244
    invoke-virtual {p0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 243
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRangeDataNtfProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_aoa_azimuth_lower"

    const-wide v2, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    .line 247
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v1

    .line 246
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRangeDataNtfAoaAzimuthLower(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_aoa_azimuth_upper"

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    .line 250
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v1

    .line 249
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRangeDataNtfAoaAzimuthUpper(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_aoa_elevation_lower"

    const-wide v2, -0x4006de04abbbd2e8L    # -1.5707963267948966

    .line 253
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v1

    .line 252
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRangeDataNtfAoaElevationLower(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_aoa_elevation_upper"

    const-wide v2, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 256
    invoke-virtual {p0, v1, v2, v3}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v1

    .line 255
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRangeDataNtfAoaElevationUpper(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const-string v1, "ursk_ttl"

    const/16 v2, 0x2d0

    .line 258
    invoke-virtual {p0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setUrskTtl(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object p0

    .line 259
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getAbsoluteInitiationTimeUs()J
    .registers 3

    .line 334
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mAbsoluteInitiationTimeUs:J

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

    .line 291
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mChannel:I

    return p0
.end method

.method public getHopModeKey()I
    .registers 1

    .line 312
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHopModeKey:I

    return p0
.end method

.method public getHoppingConfigMode()I
    .registers 1

    .line 317
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHoppingConfigMode:I

    return p0
.end method

.method public getHoppingSequence()I
    .registers 1

    .line 322
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHoppingSequence:I

    return p0
.end method

.method public getInitiationTimeMs()J
    .registers 3

    .line 330
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mInitiationTimeMs:J

    return-wide v0
.end method

.method public getNumChapsPerSlot()I
    .registers 1

    .line 295
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumChapsPerSlot:I

    return p0
.end method

.method public getNumResponderNodes()I
    .registers 1

    .line 299
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumResponderNodes:I

    return p0
.end method

.method public getNumSlotsPerRound()I
    .registers 1

    .line 303
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumSlotsPerRound:I

    return p0
.end method

.method public getProtocolVersion()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;
    .registers 1

    .line 263
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    return-object p0
.end method

.method public getPulseShapeCombo()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;
    .registers 1

    .line 272
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

    return-object p0
.end method

.method public getRanMultiplier()I
    .registers 1

    .line 286
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRanMultiplier:I

    return p0
.end method

.method public getRangeDataNtfAoaAzimuthLower()D
    .registers 3

    .line 351
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaAzimuthLower:D

    return-wide v0
.end method

.method public getRangeDataNtfAoaAzimuthUpper()D
    .registers 3

    .line 355
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaAzimuthUpper:D

    return-wide v0
.end method

.method public getRangeDataNtfAoaElevationLower()D
    .registers 3

    .line 359
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaElevationLower:D

    return-wide v0
.end method

.method public getRangeDataNtfAoaElevationUpper()D
    .registers 3

    .line 363
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaElevationUpper:D

    return-wide v0
.end method

.method public getRangeDataNtfConfig()I
    .registers 1

    .line 339
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfConfig:I

    return p0
.end method

.method public getRangeDataNtfProximityFar()I
    .registers 1

    .line 347
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfProximityFar:I

    return p0
.end method

.method public getRangeDataNtfProximityNear()I
    .registers 1

    .line 343
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfProximityNear:I

    return p0
.end method

.method public getSessionId()I
    .registers 1

    .line 276
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSessionId:I

    return p0
.end method

.method public getSessionType()I
    .registers 1

    .line 281
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSessionType:I

    return p0
.end method

.method public getStsIndex()I
    .registers 1

    .line 326
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mStsIndex:I

    return p0
.end method

.method public getSyncCodeIndex()I
    .registers 1

    .line 308
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSyncCodeIndex:I

    return p0
.end method

.method public getUrskTtl()I
    .registers 1

    .line 366
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mUrskTtl:I

    return p0
.end method

.method public getUwbConfig()I
    .registers 1

    .line 268
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mUwbConfig:I

    return p0
.end method

.method public toBuilder()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;
    .registers 2

    .line 370
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    invoke-direct {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)V

    return-object v0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 5

    .line 173
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 174
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "protocol_version"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    const-string v1, "uwb_config"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mUwbConfig:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 176
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mPulseShapeCombo:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pulse_shape_combo"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    const-string v1, "session_id"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSessionId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 178
    const-string v1, "session_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSessionType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 179
    const-string v1, "ran_multiplier"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRanMultiplier:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 180
    const-string v1, "channel"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mChannel:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 181
    const-string v1, "num_chaps_per_slot"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumChapsPerSlot:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 182
    const-string v1, "num_responder_nodes"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumResponderNodes:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 183
    const-string v1, "num_slots_per_round"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mNumSlotsPerRound:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 184
    const-string v1, "sync_code_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mSyncCodeIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 185
    const-string v1, "hop_mode_key"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHopModeKey:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 186
    const-string v1, "hopping_config_mode"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHoppingConfigMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 187
    const-string v1, "hopping_sequence"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mHoppingSequence:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 188
    const-string v1, "sts_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mStsIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 189
    const-string v1, "initiation_time_ms"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mInitiationTimeMs:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 190
    const-string v1, "absolute_initiation_time_us"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mAbsoluteInitiationTimeUs:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 191
    const-string v1, "range_data_ntf_config"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfConfig:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 192
    const-string v1, "range_data_ntf_proximity_near"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfProximityNear:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 193
    const-string v1, "range_data_ntf_proximity_far"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfProximityFar:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 194
    const-string v1, "range_data_ntf_aoa_azimuth_lower"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaAzimuthLower:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 195
    const-string v1, "range_data_ntf_aoa_azimuth_upper"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaAzimuthUpper:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 196
    const-string v1, "range_data_ntf_aoa_elevation_lower"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaElevationLower:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 197
    const-string v1, "range_data_ntf_aoa_elevation_upper"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mRangeDataNtfAoaElevationUpper:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 198
    const-string v1, "ursk_ttl"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->mUrskTtl:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
