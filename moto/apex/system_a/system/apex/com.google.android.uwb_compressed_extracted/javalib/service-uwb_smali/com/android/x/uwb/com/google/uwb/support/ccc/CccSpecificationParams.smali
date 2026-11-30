.class public Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;
.super Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;
.source "CccSpecificationParams.java"


# instance fields
.field private final mChannels:Ljava/util/List;

.field private final mChapsPerSlot:Ljava/util/List;

.field private final mHoppingConfigModes:Ljava/util/List;

.field private final mHoppingSequences:Ljava/util/List;

.field private final mMaxRangingSessionNumber:I

.field private final mMinUwbInitiationTimeMs:I

.field private final mProtocolVersions:Ljava/util/List;

.field private final mPulseShapeCombos:Ljava/util/List;

.field private final mRanMultiplier:I

.field private final mSyncCodes:Ljava/util/List;

.field private final mUwbConfigs:Ljava/util/List;

.field private final mUwbsMaxPPM:I


# direct methods
.method private constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;IIILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;I)V
    .registers 13

    .line 86
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;-><init>()V

    .line 87
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mProtocolVersions:Ljava/util/List;

    .line 88
    iput-object p2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mUwbConfigs:Ljava/util/List;

    .line 89
    iput-object p3, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mPulseShapeCombos:Ljava/util/List;

    .line 90
    iput p4, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mRanMultiplier:I

    .line 91
    iput p5, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mMaxRangingSessionNumber:I

    .line 92
    iput p6, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mMinUwbInitiationTimeMs:I

    .line 93
    iput-object p7, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mChapsPerSlot:Ljava/util/List;

    .line 94
    iput-object p8, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mSyncCodes:Ljava/util/List;

    .line 95
    iput-object p9, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mChannels:Ljava/util/List;

    .line 96
    iput-object p10, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mHoppingConfigModes:Ljava/util/List;

    .line 97
    iput-object p11, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mHoppingSequences:Ljava/util/List;

    .line 98
    iput p12, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mUwbsMaxPPM:I

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;IIILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ILcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$1;)V
    .registers 14

    .line 42
    invoke-direct/range {p0 .. p12}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;IIILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;I)V

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;
    .registers 3

    .line 133
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 137
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 139
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    move-result-object p0

    return-object p0

    .line 142
    :cond_12
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 134
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;
    .registers 7

    .line 147
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;-><init>()V

    .line 148
    const-string v1, "protocol_versions"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 149
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_14
    if-ge v4, v2, :cond_22

    aget-object v5, v1, v4

    .line 150
    invoke-static {v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;->fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    .line 153
    :cond_22
    const-string v1, "uwb_configs"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    array-length v2, v1

    move v4, v3

    :goto_30
    if-ge v4, v2, :cond_3a

    aget v5, v1, v4

    .line 154
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_30

    .line 157
    :cond_3a
    const-string v1, "pulse_shape_combos"

    .line 158
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 159
    array-length v2, v1

    move v4, v3

    :goto_48
    if-ge v4, v2, :cond_56

    aget-object v5, v1, v4

    .line 160
    invoke-static {v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;->fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addPulseShapeCombo(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    .line 163
    :cond_56
    const-string v1, "ran_multiplier"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    .line 165
    const-string v1, "max_ranging_session_number"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6e

    .line 166
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->setMaxRangingSessionNumber(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    .line 169
    :cond_6e
    const-string v1, "min_uwb_initiation_time_ms"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 170
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->setMinUwbInitiationTimeMs(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    .line 173
    :cond_7d
    const-string v1, "chaps_per_slots"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    array-length v2, v1

    move v4, v3

    :goto_8b
    if-ge v4, v2, :cond_95

    aget v5, v1, v4

    .line 174
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_8b

    .line 177
    :cond_95
    const-string v1, "sync_codes"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    array-length v2, v1

    move v4, v3

    :goto_a3
    if-ge v4, v2, :cond_ad

    aget v5, v1, v4

    .line 178
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addSyncCode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_a3

    .line 181
    :cond_ad
    const-string v1, "channels"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    array-length v2, v1

    move v4, v3

    :goto_bb
    if-ge v4, v2, :cond_c5

    aget v5, v1, v4

    .line 182
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addChannel(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_bb

    .line 185
    :cond_c5
    const-string v1, "hopping_config_modes"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    array-length v2, v1

    move v4, v3

    :goto_d3
    if-ge v4, v2, :cond_dd

    aget v5, v1, v4

    .line 186
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_d3

    .line 189
    :cond_dd
    const-string v1, "hopping_sequences"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    array-length v2, v1

    :goto_ea
    if-ge v3, v2, :cond_f4

    aget v4, v1, v3

    .line 190
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_ea

    .line 193
    :cond_f4
    const-string v1, "uwbs_max_ppm"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_103

    .line 194
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->setUwbsMaxPPM(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    .line 197
    :cond_103
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    move-result-object p0

    return-object p0
.end method

.method private toIntArray(Ljava/util/List;)[I
    .registers 4

    .line 201
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [I

    const/4 v0, 0x0

    .line 202
    :goto_7
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1c

    .line 203
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aput v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_1c
    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 265
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    const/4 v1, 0x0

    if-eqz v0, :cond_71

    .line 266
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    .line 267
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mProtocolVersions:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mProtocolVersions:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mPulseShapeCombos:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mPulseShapeCombos:Ljava/util/List;

    .line 268
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mUwbConfigs:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mUwbConfigs:Ljava/util/List;

    .line 269
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mRanMultiplier:I

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mRanMultiplier:I

    if-ne v0, v2, :cond_71

    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mMaxRangingSessionNumber:I

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mMaxRangingSessionNumber:I

    if-ne v0, v2, :cond_71

    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mMinUwbInitiationTimeMs:I

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mMinUwbInitiationTimeMs:I

    if-ne v0, v2, :cond_71

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mChapsPerSlot:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mChapsPerSlot:Ljava/util/List;

    .line 273
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mSyncCodes:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mSyncCodes:Ljava/util/List;

    .line 274
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mChannels:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mChannels:Ljava/util/List;

    .line 275
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mHoppingConfigModes:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mHoppingConfigModes:Ljava/util/List;

    .line 276
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mHoppingSequences:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mHoppingSequences:Ljava/util/List;

    .line 277
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    iget p1, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mUwbsMaxPPM:I

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mUwbsMaxPPM:I

    if-ne p1, p0, :cond_71

    const/4 p0, 0x1

    return p0

    :cond_71
    return v1
.end method

.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getMaxRangingSessionNumber()I
    .registers 1

    .line 227
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mMaxRangingSessionNumber:I

    return p0
.end method

.method public getMinUwbInitiationTimeMs()I
    .registers 1

    .line 231
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mMinUwbInitiationTimeMs:I

    return p0
.end method

.method public hashCode()I
    .registers 14

    .line 285
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mProtocolVersions:Ljava/util/List;

    .line 287
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mPulseShapeCombos:Ljava/util/List;

    .line 288
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mUwbConfigs:Ljava/util/List;

    .line 289
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    iget v4, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mRanMultiplier:I

    iget v5, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mMaxRangingSessionNumber:I

    iget v6, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mMinUwbInitiationTimeMs:I

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mChapsPerSlot:Ljava/util/List;

    .line 293
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v7

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mSyncCodes:Ljava/util/List;

    .line 294
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v8

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mChannels:Ljava/util/List;

    .line 295
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v9

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mHoppingConfigModes:Ljava/util/List;

    .line 296
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v10

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mHoppingSequences:Ljava/util/List;

    .line 297
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v11

    iget v12, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mUwbsMaxPPM:I

    filled-new-array/range {v1 .. v12}, [I

    move-result-object p0

    .line 285
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([I)I

    move-result p0

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 7

    .line 108
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 109
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mProtocolVersions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    move v4, v3

    :goto_e
    if-ge v4, v1, :cond_21

    .line 111
    iget-object v5, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mProtocolVersions:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    invoke-virtual {v5}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    .line 113
    :cond_21
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mPulseShapeCombos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v4, v1, [Ljava/lang/String;

    :goto_29
    if-ge v3, v1, :cond_3c

    .line 115
    iget-object v5, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mPulseShapeCombos:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

    invoke-virtual {v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_29

    .line 117
    :cond_3c
    const-string v1, "protocol_versions"

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 118
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mUwbConfigs:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->toIntArray(Ljava/util/List;)[I

    move-result-object v1

    const-string v2, "uwb_configs"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 119
    const-string v1, "pulse_shape_combos"

    invoke-virtual {v0, v1, v4}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 120
    const-string v1, "ran_multiplier"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mRanMultiplier:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 121
    const-string v1, "max_ranging_session_number"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mMaxRangingSessionNumber:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 122
    const-string v1, "min_uwb_initiation_time_ms"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mMinUwbInitiationTimeMs:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 123
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mChapsPerSlot:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->toIntArray(Ljava/util/List;)[I

    move-result-object v1

    const-string v2, "chaps_per_slots"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 124
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mSyncCodes:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->toIntArray(Ljava/util/List;)[I

    move-result-object v1

    const-string v2, "sync_codes"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 125
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mChannels:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->toIntArray(Ljava/util/List;)[I

    move-result-object v1

    const-string v2, "channels"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 126
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mHoppingConfigModes:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->toIntArray(Ljava/util/List;)[I

    move-result-object v1

    const-string v2, "hopping_config_modes"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 127
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mHoppingSequences:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->toIntArray(Ljava/util/List;)[I

    move-result-object v1

    const-string v2, "hopping_sequences"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 128
    const-string v1, "uwbs_max_ppm"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;->mUwbsMaxPPM:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
