.class public final Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;
.super Ljava/lang/Object;
.source "StepsCadenceRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/datatypes/StepsCadenceRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StepsCadenceRecordSample"
.end annotation


# instance fields
.field private final blacklist mRate:D

.field private final blacklist mTime:Ljava/time/Instant;


# direct methods
.method public constructor whitelist <init>(DLjava/time/Instant;)V
    .registers 5
    .param p1, "rate"    # D
    .param p3, "time"    # Ljava/time/Instant;

    .line 132
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;-><init>(DLjava/time/Instant;Z)V

    .line 133
    return-void
.end method

.method public constructor blacklist <init>(DLjava/time/Instant;Z)V
    .registers 12
    .param p1, "rate"    # D
    .param p3, "time"    # Ljava/time/Instant;
    .param p4, "skipValidation"    # Z

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    if-nez p4, :cond_16

    .line 147
    const-wide v4, 0x40c3880000000000L    # 10000.0

    const-string v6, "rate"

    const-wide/16 v2, 0x0

    move-wide v0, p1

    .end local p1    # "rate":D
    .local v0, "rate":D
    invoke-static/range {v0 .. v6}, Landroid/health/connect/datatypes/validation/ValidationUtils;->requireInRange(DDDLjava/lang/String;)V

    goto :goto_17

    .line 146
    .end local v0    # "rate":D
    .restart local p1    # "rate":D
    :cond_16
    move-wide v0, p1

    .line 149
    .end local p1    # "rate":D
    .restart local v0    # "rate":D
    :goto_17
    iput-object p3, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;->mTime:Ljava/time/Instant;

    .line 150
    iput-wide v0, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;->mRate:D

    .line 151
    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 8
    .param p1, "object"    # Ljava/lang/Object;

    .line 176
    instance-of v0, p1, Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;

    const/4 v1, 0x0

    if-eqz v0, :cond_2c

    move-object v0, p1

    check-cast v0, Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;

    .line 177
    .local v0, "other":Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;
    invoke-virtual {p0}, Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;->getRate()D

    move-result-wide v2

    invoke-virtual {v0}, Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;->getRate()D

    move-result-wide v4

    cmpl-double v2, v2, v4

    if-nez v2, :cond_2a

    .line 178
    invoke-virtual {p0}, Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;->getTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v2

    invoke-virtual {v0}, Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;->getTime()Ljava/time/Instant;

    move-result-object v4

    invoke-virtual {v4}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_2a

    const/4 v1, 0x1

    goto :goto_2b

    :cond_2a
    nop

    .line 177
    :goto_2b
    return v1

    .line 180
    .end local v0    # "other":Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;
    :cond_2c
    return v1
.end method

.method public whitelist getRate()D
    .registers 3

    .line 157
    iget-wide v0, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;->mRate:D

    return-wide v0
.end method

.method public whitelist getTime()Ljava/time/Instant;
    .registers 2

    .line 165
    iget-object v0, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;->mTime:Ljava/time/Instant;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 190
    invoke-virtual {p0}, Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;->getRate()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;->getTime()Ljava/time/Instant;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
