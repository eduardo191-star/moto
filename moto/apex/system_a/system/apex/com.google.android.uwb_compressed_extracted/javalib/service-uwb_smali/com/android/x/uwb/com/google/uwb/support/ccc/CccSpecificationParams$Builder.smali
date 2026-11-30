.class public Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
.super Ljava/lang/Object;
.source "CccSpecificationParams.java"


# instance fields
.field private mChannels:Ljava/util/List;

.field private mChapsPerSlot:Ljava/util/List;

.field private mHoppingConfigModes:Ljava/util/List;

.field private mHoppingSequences:Ljava/util/List;

.field private mMaxRangingSessionNumber:I

.field private mMinUwbInitiationTimeMs:I

.field private mProtocolVersions:Ljava/util/List;

.field private mPulseShapeCombos:Ljava/util/List;

.field private mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSyncCodes:Ljava/util/List;

.field private mUwbConfigs:Ljava/util/List;

.field private mUwbsMaxPPM:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 303
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 304
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mProtocolVersions:Ljava/util/List;

    .line 305
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mUwbConfigs:Ljava/util/List;

    .line 306
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mPulseShapeCombos:Ljava/util/List;

    .line 307
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v0, 0x0

    .line 308
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mMinUwbInitiationTimeMs:I

    const/4 v1, 0x1

    .line 309
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mMaxRangingSessionNumber:I

    .line 310
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mChapsPerSlot:Ljava/util/List;

    .line 311
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mSyncCodes:Ljava/util/List;

    .line 312
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mChannels:Ljava/util/List;

    .line 313
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mHoppingSequences:Ljava/util/List;

    .line 314
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mHoppingConfigModes:Ljava/util/List;

    .line 315
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mUwbsMaxPPM:I

    return-void
.end method


# virtual methods
.method public addChannel(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    .registers 3

    .line 371
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mChannels:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    .registers 3

    .line 361
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mChapsPerSlot:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    .registers 3

    .line 376
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mHoppingConfigModes:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    .registers 3

    .line 381
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mHoppingSequences:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    .registers 3

    .line 318
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mProtocolVersions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addPulseShapeCombo(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    .registers 3

    .line 328
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mPulseShapeCombos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addSyncCode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    .registers 3

    .line 366
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mSyncCodes:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    .registers 3

    .line 323
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mUwbConfigs:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;
    .registers 16

    .line 397
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mProtocolVersions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_86

    .line 401
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mUwbConfigs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_80

    .line 405
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mPulseShapeCombos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_7a

    .line 409
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mChapsPerSlot:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_74

    .line 413
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mSyncCodes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_6e

    .line 417
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mHoppingConfigModes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_68

    .line 421
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mHoppingSequences:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_61

    .line 425
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mProtocolVersions:Ljava/util/List;

    iget-object v3, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mUwbConfigs:Ljava/util/List;

    iget-object v4, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mPulseShapeCombos:Ljava/util/List;

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 429
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget v6, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mMaxRangingSessionNumber:I

    iget v7, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mMinUwbInitiationTimeMs:I

    iget-object v8, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mChapsPerSlot:Ljava/util/List;

    iget-object v9, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mSyncCodes:Ljava/util/List;

    iget-object v10, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mChannels:Ljava/util/List;

    iget-object v11, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mHoppingConfigModes:Ljava/util/List;

    iget-object v12, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mHoppingSequences:Ljava/util/List;

    iget v13, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mUwbsMaxPPM:I

    const/4 v14, 0x0

    invoke-direct/range {v1 .. v14}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;IIILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ILcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$1;)V

    return-object v1

    .line 422
    :cond_61
    const-string p0, "No hopping sequences set"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_66
    const/4 p0, 0x0

    return-object p0

    .line 418
    :cond_68
    const-string p0, "No hopping config modes set"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_66

    .line 414
    :cond_6e
    const-string p0, "No Sync Codes set"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_66

    .line 410
    :cond_74
    const-string p0, "No Slot Durations set"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_66

    .line 406
    :cond_7a
    const-string p0, "No Pulse Shape Combos set"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_66

    .line 402
    :cond_80
    const-string p0, "No UWB Configs set"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_66

    .line 398
    :cond_86
    const-string p0, "No protocol versions set"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_66
.end method

.method public setMaxRangingSessionNumber(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    .registers 2

    .line 346
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mMaxRangingSessionNumber:I

    return-object p0
.end method

.method public setMinUwbInitiationTimeMs(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    .registers 2

    .line 356
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mMinUwbInitiationTimeMs:I

    return-object p0
.end method

.method public setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    .registers 3

    if-ltz p1, :cond_10

    const/16 v0, 0xff

    if-gt p1, v0, :cond_10

    .line 336
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0

    .line 334
    :cond_10
    const-string p0, "Invalid RAN Multiplier"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setUwbsMaxPPM(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    .registers 2

    .line 392
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->mUwbsMaxPPM:I

    return-object p0
.end method
