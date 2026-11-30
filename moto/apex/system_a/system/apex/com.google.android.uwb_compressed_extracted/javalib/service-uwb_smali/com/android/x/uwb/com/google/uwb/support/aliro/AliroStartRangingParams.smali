.class public Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;
.super Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;
.source "AliroStartRangingParams.java"


# instance fields
.field private final mAbsoluteInitiationTimeUs:J

.field private final mInitiationTimeMs:J

.field private final mRanMultiplier:I

.field private final mSessionId:I

.field private final mStsIndex:I


# direct methods
.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;)V
    .registers 4

    .line 59
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;-><init>()V

    .line 60
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->access$000(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->mSessionId:I

    .line 61
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->access$100(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->mRanMultiplier:I

    .line 62
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mInitiationTimeMs:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->access$200(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->mInitiationTimeMs:J

    .line 63
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mAbsoluteInitiationTimeUs:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->access$300(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->mAbsoluteInitiationTimeUs:J

    .line 64
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->mStsIndex:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->access$400(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->mStsIndex:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$1;)V
    .registers 3

    .line 36
    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;)V

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;
    .registers 3

    .line 84
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 88
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 90
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;

    move-result-object p0

    return-object p0

    .line 93
    :cond_12
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 85
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;
    .registers 4

    .line 118
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;-><init>()V

    const-string v1, "session_id"

    .line 119
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;

    move-result-object v0

    const-string v1, "ran_multiplier"

    .line 120
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;

    move-result-object v0

    const-string v1, "initiation_time_ms"

    .line 121
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->setInitiationTimeMs(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;

    move-result-object v0

    const-string v1, "absolute_initiation_time_us"

    .line 122
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->setAbsoluteInitiationTimeUs(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;

    move-result-object v0

    const-string v1, "sts_index"

    const/4 v2, 0x0

    .line 123
    invoke-virtual {p0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->setStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;

    move-result-object p0

    .line 124
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getAbsoluteInitiationTimeUs()J
    .registers 3

    .line 110
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->mAbsoluteInitiationTimeUs:J

    return-wide v0
.end method

.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getInitiationTimeMs()J
    .registers 3

    .line 106
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->mInitiationTimeMs:J

    return-wide v0
.end method

.method public getRanMultiplier()I
    .registers 1

    .line 102
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->mRanMultiplier:I

    return p0
.end method

.method public getStsIndex()I
    .registers 1

    .line 114
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->mStsIndex:I

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 5

    .line 74
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 75
    const-string v1, "session_id"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->mSessionId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 76
    const-string v1, "ran_multiplier"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->mRanMultiplier:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 77
    const-string v1, "initiation_time_ms"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->mInitiationTimeMs:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 78
    const-string v1, "absolute_initiation_time_us"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->mAbsoluteInitiationTimeUs:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 79
    const-string v1, "sts_index"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;->mStsIndex:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
