.class public Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
.super Ljava/lang/Object;
.source "AliroSpecificationParams.java"


# instance fields
.field private mChannels:Ljava/util/List;

.field private mChapsPerSlot:Ljava/util/List;

.field private mHoppingConfigModes:Ljava/util/List;

.field private mHoppingSequences:Ljava/util/List;

.field private mMacModes:Ljava/util/List;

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
    .registers 2

    .line 322
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 323
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mProtocolVersions:Ljava/util/List;

    .line 324
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mUwbConfigs:Ljava/util/List;

    .line 325
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mPulseShapeCombos:Ljava/util/List;

    .line 326
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v0, -0x1

    .line 327
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mMinUwbInitiationTimeMs:I

    const/4 v0, 0x1

    .line 328
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mMaxRangingSessionNumber:I

    .line 329
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mChapsPerSlot:Ljava/util/List;

    .line 330
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mSyncCodes:Ljava/util/List;

    .line 331
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mChannels:Ljava/util/List;

    .line 332
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mHoppingSequences:Ljava/util/List;

    .line 333
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mHoppingConfigModes:Ljava/util/List;

    const/4 v0, 0x0

    .line 334
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mUwbsMaxPPM:I

    .line 335
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mMacModes:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addChannel(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    .registers 3

    .line 392
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mChannels:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    .registers 3

    .line 382
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mChapsPerSlot:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    .registers 3

    .line 397
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mHoppingConfigModes:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    .registers 3

    .line 402
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mHoppingSequences:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addMacMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    .registers 3

    .line 423
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mMacModes:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    .registers 3

    .line 339
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mProtocolVersions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addPulseShapeCombo(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    .registers 3

    .line 349
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mPulseShapeCombos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addSyncCode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    .registers 3

    .line 387
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mSyncCodes:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    .registers 3

    .line 344
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mUwbConfigs:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;
    .registers 18

    move-object/from16 v0, p0

    .line 428
    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mProtocolVersions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_8b

    .line 432
    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mUwbConfigs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_85

    .line 436
    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mPulseShapeCombos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_7f

    .line 440
    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mChapsPerSlot:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_79

    .line 444
    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mSyncCodes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_73

    .line 448
    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mHoppingConfigModes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_6d

    .line 452
    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mHoppingSequences:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_66

    .line 456
    new-instance v2, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    iget-object v3, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mProtocolVersions:Ljava/util/List;

    iget-object v4, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mUwbConfigs:Ljava/util/List;

    iget-object v5, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mPulseShapeCombos:Ljava/util/List;

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 460
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget v7, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mMaxRangingSessionNumber:I

    iget v8, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mMinUwbInitiationTimeMs:I

    iget-object v9, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mChapsPerSlot:Ljava/util/List;

    iget-object v10, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mSyncCodes:Ljava/util/List;

    iget-object v11, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mChannels:Ljava/util/List;

    iget-object v12, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mHoppingConfigModes:Ljava/util/List;

    iget-object v13, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mHoppingSequences:Ljava/util/List;

    iget v14, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mUwbsMaxPPM:I

    iget-object v15, v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mMacModes:Ljava/util/List;

    const/16 v16, 0x0

    invoke-direct/range {v2 .. v16}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;IIILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ILjava/util/List;Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$1;)V

    return-object v2

    .line 453
    :cond_66
    const-string v0, "No hopping sequences set"

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_6b
    const/4 v0, 0x0

    return-object v0

    .line 449
    :cond_6d
    const-string v0, "No hopping config modes set"

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_6b

    .line 445
    :cond_73
    const-string v0, "No Sync Codes set"

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_6b

    .line 441
    :cond_79
    const-string v0, "No Slot Durations set"

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_6b

    .line 437
    :cond_7f
    const-string v0, "No Pulse Shape Combos set"

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_6b

    .line 433
    :cond_85
    const-string v0, "No UWB Configs set"

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_6b

    .line 429
    :cond_8b
    const-string v0, "No protocol versions set"

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_6b
.end method

.method public setMaxRangingSessionNumber(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    .registers 2

    .line 367
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mMaxRangingSessionNumber:I

    return-object p0
.end method

.method public setMinUwbInitiationTimeMs(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    .registers 2

    .line 377
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mMinUwbInitiationTimeMs:I

    return-object p0
.end method

.method public setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    .registers 3

    if-ltz p1, :cond_10

    const/16 v0, 0xff

    if-gt p1, v0, :cond_10

    .line 357
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0

    .line 355
    :cond_10
    const-string p0, "Invalid RAN Multiplier"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setUwbsMaxPPM(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    .registers 2

    .line 413
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->mUwbsMaxPPM:I

    return-object p0
.end method
