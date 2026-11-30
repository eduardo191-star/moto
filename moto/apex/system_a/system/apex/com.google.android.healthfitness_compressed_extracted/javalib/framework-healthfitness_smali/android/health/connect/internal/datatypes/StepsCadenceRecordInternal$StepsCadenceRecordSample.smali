.class public final Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;
.super Ljava/lang/Object;
.source "StepsCadenceRecordInternal.java"

# interfaces
.implements Landroid/health/connect/internal/datatypes/SeriesRecordInternal$Sample;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StepsCadenceRecordSample"
.end annotation


# instance fields
.field private final blacklist mEpochMillis:J

.field private final blacklist mRate:D


# direct methods
.method public constructor blacklist <init>(DJ)V
    .registers 5
    .param p1, "rate"    # D
    .param p3, "epochMillis"    # J

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;->mRate:D

    .line 116
    iput-wide p3, p0, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;->mEpochMillis:J

    .line 117
    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 10
    .param p1, "object"    # Ljava/lang/Object;

    .line 129
    instance-of v0, p1, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;

    const/4 v1, 0x0

    if-eqz v0, :cond_39

    move-object v0, p1

    check-cast v0, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;

    .line 130
    .local v0, "other":Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->sampleTimeOrdering()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_25

    .line 131
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;->getEpochMillis()J

    move-result-wide v4

    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;->getEpochMillis()J

    move-result-wide v6

    cmp-long v2, v4, v6

    if-nez v2, :cond_24

    iget-wide v4, p0, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;->mRate:D

    iget-wide v6, v0, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;->mRate:D

    cmpl-double v2, v4, v6

    if-nez v2, :cond_24

    move v1, v3

    :cond_24
    return v1

    .line 135
    :cond_25
    invoke-super {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;->getEpochMillis()J

    move-result-wide v4

    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;->getEpochMillis()J

    move-result-wide v6

    cmp-long v2, v4, v6

    if-nez v2, :cond_38

    move v1, v3

    :cond_38
    return v1

    .line 138
    .end local v0    # "other":Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;
    :cond_39
    return v1
.end method

.method public blacklist getEpochMillis()J
    .registers 3

    .line 124
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;->mEpochMillis:J

    return-wide v0
.end method

.method public blacklist getRate()D
    .registers 3

    .line 120
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;->mRate:D

    return-wide v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 143
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->sampleTimeOrdering()Z

    move-result v0

    .line 146
    iget-wide v1, p0, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;->mEpochMillis:J

    .line 143
    if-eqz v0, :cond_1b

    .line 144
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-wide v1, p0, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;->mRate:D

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0

    .line 146
    :cond_1b
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
