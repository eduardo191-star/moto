.class public final Landroid/health/connect/datatypes/HeartRateRecord$Builder;
.super Ljava/lang/Object;
.source "HeartRateRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/datatypes/HeartRateRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final blacklist mEndTime:Ljava/time/Instant;

.field private blacklist mEndZoneOffset:Ljava/time/ZoneOffset;

.field private final blacklist mMetadata:Landroid/health/connect/datatypes/Metadata;

.field private final blacklist mSamples:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/HeartRateRecord$HeartRateSample;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mStartTime:Ljava/time/Instant;

.field private blacklist mStartZoneOffset:Ljava/time/ZoneOffset;


# direct methods
.method public constructor whitelist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/Instant;Ljava/util/List;)V
    .registers 7
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "startTime"    # Ljava/time/Instant;
    .param p3, "endTime"    # Ljava/time/Instant;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/datatypes/Metadata;",
            "Ljava/time/Instant;",
            "Ljava/time/Instant;",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/HeartRateRecord$HeartRateSample;",
            ">;)V"
        }
    .end annotation

    .line 243
    .local p4, "heartRateSamples":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/HeartRateRecord$HeartRateSample;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 244
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5c

    .line 252
    iput-object p1, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    .line 253
    iput-object p2, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mStartTime:Ljava/time/Instant;

    .line 254
    iput-object p3, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mEndTime:Ljava/time/Instant;

    .line 255
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->sampleTimeOrdering()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 256
    new-instance v0, Ljava/util/TreeSet;

    new-instance v1, Landroid/health/connect/datatypes/HeartRateRecord$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/datatypes/HeartRateRecord$$ExternalSyntheticLambda0;-><init>()V

    .line 257
    invoke-static {v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    .line 258
    .local v0, "sampleSet":Ljava/util/TreeSet;, "Ljava/util/TreeSet<Landroid/health/connect/datatypes/HeartRateRecord$HeartRateSample;>;"
    invoke-virtual {v0, p4}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    .line 259
    invoke-virtual {v0}, Ljava/util/TreeSet;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mSamples:Ljava/util/List;

    .line 260
    .end local v0    # "sampleSet":Ljava/util/TreeSet;, "Ljava/util/TreeSet<Landroid/health/connect/datatypes/HeartRateRecord$HeartRateSample;>;"
    goto :goto_3f

    .line 261
    :cond_3d
    iput-object p4, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mSamples:Ljava/util/List;

    .line 263
    :goto_3f
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 264
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 265
    return-void

    .line 249
    :cond_5c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "record samples should not be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist build()Landroid/health/connect/datatypes/HeartRateRecord;
    .registers 10

    .line 326
    new-instance v0, Landroid/health/connect/datatypes/HeartRateRecord;

    iget-object v1, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    iget-object v2, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mStartTime:Ljava/time/Instant;

    iget-object v3, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    iget-object v4, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mEndTime:Ljava/time/Instant;

    iget-object v5, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    iget-object v6, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mSamples:Ljava/util/List;

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v8}, Landroid/health/connect/datatypes/HeartRateRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/util/List;ZLandroid/health/connect/datatypes/HeartRateRecord-IA;)V

    return-object v0
.end method

.method public blacklist buildWithoutValidation()Landroid/health/connect/datatypes/HeartRateRecord;
    .registers 10

    .line 311
    new-instance v0, Landroid/health/connect/datatypes/HeartRateRecord;

    iget-object v1, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    iget-object v2, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mStartTime:Ljava/time/Instant;

    iget-object v3, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    iget-object v4, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mEndTime:Ljava/time/Instant;

    iget-object v5, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    iget-object v6, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mSamples:Ljava/util/List;

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v8}, Landroid/health/connect/datatypes/HeartRateRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/util/List;ZLandroid/health/connect/datatypes/HeartRateRecord-IA;)V

    return-object v0
.end method

.method public whitelist clearEndZoneOffset()Landroid/health/connect/datatypes/HeartRateRecord$Builder;
    .registers 2

    .line 301
    invoke-static {}, Landroid/health/connect/datatypes/RecordUtils;->getDefaultZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 302
    return-object p0
.end method

.method public whitelist clearStartZoneOffset()Landroid/health/connect/datatypes/HeartRateRecord$Builder;
    .registers 2

    .line 294
    invoke-static {}, Landroid/health/connect/datatypes/RecordUtils;->getDefaultZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 295
    return-object p0
.end method

.method public whitelist setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/HeartRateRecord$Builder;
    .registers 2
    .param p1, "endZoneOffset"    # Ljava/time/ZoneOffset;

    .line 285
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    iput-object p1, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 288
    return-object p0
.end method

.method public whitelist setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/HeartRateRecord$Builder;
    .registers 2
    .param p1, "startZoneOffset"    # Ljava/time/ZoneOffset;

    .line 273
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    iput-object p1, p0, Landroid/health/connect/datatypes/HeartRateRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 276
    return-object p0
.end method
