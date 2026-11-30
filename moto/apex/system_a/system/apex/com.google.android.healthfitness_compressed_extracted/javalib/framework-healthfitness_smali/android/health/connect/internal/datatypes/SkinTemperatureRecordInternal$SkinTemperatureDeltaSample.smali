.class public final Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;
.super Ljava/lang/Object;
.source "SkinTemperatureRecordInternal.java"

# interfaces
.implements Landroid/health/connect/internal/datatypes/SeriesRecordInternal$Sample;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SkinTemperatureDeltaSample"
.end annotation


# instance fields
.field private final blacklist mEpochMillis:J

.field private final blacklist mTemperatureDeltaInCelsius:D


# direct methods
.method public constructor blacklist <init>(DJ)V
    .registers 5
    .param p1, "temperatureDeltaInCelsius"    # D
    .param p3, "epochMillis"    # J

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mTemperatureDeltaInCelsius:D

    .line 136
    iput-wide p3, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mEpochMillis:J

    .line 137
    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 10
    .param p1, "object"    # Ljava/lang/Object;

    .line 149
    instance-of v0, p1, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;

    const/4 v1, 0x0

    if-eqz v0, :cond_35

    move-object v0, p1

    check-cast v0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;

    .line 150
    .local v0, "other":Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->sampleTimeOrdering()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_21

    .line 151
    iget-wide v4, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mEpochMillis:J

    iget-wide v6, v0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mEpochMillis:J

    cmp-long v2, v4, v6

    if-nez v2, :cond_20

    iget-wide v4, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mTemperatureDeltaInCelsius:D

    iget-wide v6, v0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mTemperatureDeltaInCelsius:D

    cmpl-double v2, v4, v6

    if-nez v2, :cond_20

    move v1, v3

    :cond_20
    return v1

    .line 154
    :cond_21
    invoke-super {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mEpochMillis()J

    move-result-wide v4

    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mEpochMillis()J

    move-result-wide v6

    cmp-long v2, v4, v6

    if-nez v2, :cond_34

    move v1, v3

    :cond_34
    return v1

    .line 157
    .end local v0    # "other":Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;
    :cond_35
    return v1
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 162
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->sampleTimeOrdering()Z

    move-result v0

    .line 165
    iget-wide v1, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mEpochMillis:J

    .line 162
    if-eqz v0, :cond_1b

    .line 163
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-wide v1, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mTemperatureDeltaInCelsius:D

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0

    .line 165
    :cond_1b
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist mEpochMillis()J
    .registers 3

    .line 144
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mEpochMillis:J

    return-wide v0
.end method

.method public blacklist mTemperatureDeltaInCelsius()D
    .registers 3

    .line 140
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mTemperatureDeltaInCelsius:D

    return-wide v0
.end method
