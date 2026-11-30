.class public Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;
.super Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;
.source "AliroSpecificationParams.java"


# instance fields
.field private final mChannels:Ljava/util/List;

.field private final mChapsPerSlot:Ljava/util/List;

.field private final mHoppingConfigModes:Ljava/util/List;

.field private final mHoppingSequences:Ljava/util/List;

.field private final mMacModes:Ljava/util/List;

.field private final mMaxRangingSessionNumber:I

.field private final mMinUwbInitiationTimeMs:I

.field private final mProtocolVersions:Ljava/util/List;

.field private final mPulseShapeCombos:Ljava/util/List;

.field private final mRanMultiplier:I

.field private final mSyncCodes:Ljava/util/List;

.field private final mUwbConfigs:Ljava/util/List;

.field private final mUwbsMaxPPM:I


# direct methods
.method private constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;IIILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ILjava/util/List;)V
    .registers 14

    .line 91
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;-><init>()V

    .line 92
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mProtocolVersions:Ljava/util/List;

    .line 93
    iput-object p2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mUwbConfigs:Ljava/util/List;

    .line 94
    iput-object p3, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mPulseShapeCombos:Ljava/util/List;

    .line 95
    iput p4, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mRanMultiplier:I

    .line 96
    iput p5, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMaxRangingSessionNumber:I

    .line 97
    iput p6, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMinUwbInitiationTimeMs:I

    .line 98
    iput-object p7, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mChapsPerSlot:Ljava/util/List;

    .line 99
    iput-object p8, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mSyncCodes:Ljava/util/List;

    .line 100
    iput-object p9, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mChannels:Ljava/util/List;

    .line 101
    iput-object p10, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mHoppingConfigModes:Ljava/util/List;

    .line 102
    iput-object p11, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mHoppingSequences:Ljava/util/List;

    .line 103
    iput p12, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mUwbsMaxPPM:I

    .line 104
    iput-object p13, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMacModes:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;IIILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ILjava/util/List;Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$1;)V
    .registers 15

    .line 43
    invoke-direct/range {p0 .. p13}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;IIILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ILjava/util/List;)V

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;
    .registers 3

    .line 140
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 144
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 146
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    move-result-object p0

    return-object p0

    .line 149
    :cond_12
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 141
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;
    .registers 7

    .line 154
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;-><init>()V

    .line 155
    const-string v1, "protocol_versions"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 156
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_14
    if-ge v4, v2, :cond_22

    aget-object v5, v1, v4

    .line 157
    invoke-static {v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;->fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    .line 160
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

    .line 161
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_30

    .line 164
    :cond_3a
    const-string v1, "pulse_shape_combos"

    .line 165
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 166
    array-length v2, v1

    move v4, v3

    :goto_48
    if-ge v4, v2, :cond_56

    aget-object v5, v1, v4

    .line 167
    invoke-static {v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addPulseShapeCombo(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    .line 170
    :cond_56
    const-string v1, "ran_multiplier"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    .line 172
    const-string v1, "max_ranging_session_number"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6e

    .line 173
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->setMaxRangingSessionNumber(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    .line 176
    :cond_6e
    const-string v1, "min_uwb_initiation_time_ms"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 177
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->setMinUwbInitiationTimeMs(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    .line 180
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

    .line 181
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_8b

    .line 184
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

    .line 185
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addSyncCode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_a3

    .line 188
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

    .line 189
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addChannel(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_bb

    .line 192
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

    .line 193
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_d3

    .line 196
    :cond_dd
    const-string v1, "hopping_sequences"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    array-length v2, v1

    move v4, v3

    :goto_eb
    if-ge v4, v2, :cond_f5

    aget v5, v1, v4

    .line 197
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_eb

    .line 200
    :cond_f5
    const-string v1, "uwbs_max_ppm"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_104

    .line 201
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->setUwbsMaxPPM(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    .line 204
    :cond_104
    const-string v1, "mac_modes"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    array-length v1, p0

    :goto_111
    if-ge v3, v1, :cond_11b

    aget v2, p0, v3

    .line 205
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addMacMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_111

    .line 208
    :cond_11b
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    move-result-object p0

    return-object p0
.end method

.method private toIntArray(Ljava/util/List;)[I
    .registers 4

    .line 212
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [I

    const/4 v0, 0x0

    .line 213
    :goto_7
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1c

    .line 214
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

    .line 282
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    const/4 v1, 0x0

    if-eqz v0, :cond_7b

    .line 283
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    .line 284
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mProtocolVersions:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mProtocolVersions:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mPulseShapeCombos:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mPulseShapeCombos:Ljava/util/List;

    .line 285
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mUwbConfigs:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mUwbConfigs:Ljava/util/List;

    .line 286
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mRanMultiplier:I

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mRanMultiplier:I

    if-ne v0, v2, :cond_7b

    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMaxRangingSessionNumber:I

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMaxRangingSessionNumber:I

    if-ne v0, v2, :cond_7b

    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMinUwbInitiationTimeMs:I

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMinUwbInitiationTimeMs:I

    if-ne v0, v2, :cond_7b

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mChapsPerSlot:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mChapsPerSlot:Ljava/util/List;

    .line 290
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mSyncCodes:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mSyncCodes:Ljava/util/List;

    .line 291
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mChannels:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mChannels:Ljava/util/List;

    .line 292
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mHoppingConfigModes:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mHoppingConfigModes:Ljava/util/List;

    .line 293
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mHoppingSequences:Ljava/util/List;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mHoppingSequences:Ljava/util/List;

    .line 294
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mUwbsMaxPPM:I

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mUwbsMaxPPM:I

    if-ne v0, v2, :cond_7b

    iget-object p1, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMacModes:Ljava/util/List;

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMacModes:Ljava/util/List;

    .line 296
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7b

    const/4 p0, 0x1

    return p0

    :cond_7b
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

    .line 238
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMaxRangingSessionNumber:I

    return p0
.end method

.method public getMinUwbInitiationTimeMs()I
    .registers 1

    .line 242
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMinUwbInitiationTimeMs:I

    return p0
.end method

.method public hashCode()I
    .registers 15

    .line 303
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mProtocolVersions:Ljava/util/List;

    .line 305
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mPulseShapeCombos:Ljava/util/List;

    .line 306
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mUwbConfigs:Ljava/util/List;

    .line 307
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    iget v4, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mRanMultiplier:I

    iget v5, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMaxRangingSessionNumber:I

    iget v6, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMinUwbInitiationTimeMs:I

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mChapsPerSlot:Ljava/util/List;

    .line 311
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v7

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mSyncCodes:Ljava/util/List;

    .line 312
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v8

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mChannels:Ljava/util/List;

    .line 313
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v9

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mHoppingConfigModes:Ljava/util/List;

    .line 314
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v10

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mHoppingSequences:Ljava/util/List;

    .line 315
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v11

    iget v12, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mUwbsMaxPPM:I

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMacModes:Ljava/util/List;

    .line 317
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v13

    filled-new-array/range {v1 .. v13}, [I

    move-result-object p0

    .line 303
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([I)I

    move-result p0

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 7

    .line 114
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 115
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mProtocolVersions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    move v4, v3

    :goto_e
    if-ge v4, v1, :cond_21

    .line 117
    iget-object v5, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mProtocolVersions:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    invoke-virtual {v5}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    .line 119
    :cond_21
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mPulseShapeCombos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v4, v1, [Ljava/lang/String;

    :goto_29
    if-ge v3, v1, :cond_3c

    .line 121
    iget-object v5, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mPulseShapeCombos:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    invoke-virtual {v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_29

    .line 123
    :cond_3c
    const-string v1, "protocol_versions"

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 124
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mUwbConfigs:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->toIntArray(Ljava/util/List;)[I

    move-result-object v1

    const-string v2, "uwb_configs"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 125
    const-string v1, "pulse_shape_combos"

    invoke-virtual {v0, v1, v4}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 126
    const-string v1, "ran_multiplier"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mRanMultiplier:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 127
    const-string v1, "max_ranging_session_number"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMaxRangingSessionNumber:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 128
    const-string v1, "min_uwb_initiation_time_ms"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMinUwbInitiationTimeMs:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 129
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mChapsPerSlot:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->toIntArray(Ljava/util/List;)[I

    move-result-object v1

    const-string v2, "chaps_per_slots"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 130
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mSyncCodes:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->toIntArray(Ljava/util/List;)[I

    move-result-object v1

    const-string v2, "sync_codes"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 131
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mChannels:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->toIntArray(Ljava/util/List;)[I

    move-result-object v1

    const-string v2, "channels"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 132
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mHoppingConfigModes:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->toIntArray(Ljava/util/List;)[I

    move-result-object v1

    const-string v2, "hopping_config_modes"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 133
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mHoppingSequences:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->toIntArray(Ljava/util/List;)[I

    move-result-object v1

    const-string v2, "hopping_sequences"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 134
    const-string v1, "uwbs_max_ppm"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mUwbsMaxPPM:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 135
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->mMacModes:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;->toIntArray(Ljava/util/List;)[I

    move-result-object p0

    const-string v1, "mac_modes"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
