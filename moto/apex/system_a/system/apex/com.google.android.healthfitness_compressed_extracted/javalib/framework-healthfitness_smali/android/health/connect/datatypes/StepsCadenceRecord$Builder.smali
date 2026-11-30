.class public final Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;
.super Ljava/lang/Object;
.source "StepsCadenceRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/datatypes/StepsCadenceRecord;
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
            "Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;",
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
            "Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;",
            ">;)V"
        }
    .end annotation

    .line 214
    .local p4, "samples":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 215
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    iput-object p1, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    .line 220
    iput-object p2, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mStartTime:Ljava/time/Instant;

    .line 221
    iput-object p3, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mEndTime:Ljava/time/Instant;

    .line 222
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->sampleTimeOrdering()Z

    move-result v0

    if-eqz v0, :cond_37

    .line 223
    new-instance v0, Ljava/util/TreeSet;

    new-instance v1, Landroid/health/connect/datatypes/StepsCadenceRecord$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/datatypes/StepsCadenceRecord$$ExternalSyntheticLambda0;-><init>()V

    .line 224
    invoke-static {v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    .line 225
    .local v0, "sampleSet":Ljava/util/TreeSet;, "Ljava/util/TreeSet<Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;>;"
    invoke-virtual {v0, p4}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    .line 226
    invoke-virtual {v0}, Ljava/util/TreeSet;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mSamples:Ljava/util/List;

    .line 227
    .end local v0    # "sampleSet":Ljava/util/TreeSet;, "Ljava/util/TreeSet<Landroid/health/connect/datatypes/StepsCadenceRecord$StepsCadenceRecordSample;>;"
    goto :goto_39

    .line 228
    :cond_37
    iput-object p4, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mSamples:Ljava/util/List;

    .line 230
    :goto_39
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 231
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 232
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/health/connect/datatypes/StepsCadenceRecord;
    .registers 10

    .line 285
    new-instance v0, Landroid/health/connect/datatypes/StepsCadenceRecord;

    iget-object v1, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    iget-object v2, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mStartTime:Ljava/time/Instant;

    iget-object v3, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    iget-object v4, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mEndTime:Ljava/time/Instant;

    iget-object v5, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    iget-object v6, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mSamples:Ljava/util/List;

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v8}, Landroid/health/connect/datatypes/StepsCadenceRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/util/List;ZLandroid/health/connect/datatypes/StepsCadenceRecord-IA;)V

    return-object v0
.end method

.method public blacklist buildWithoutValidation()Landroid/health/connect/datatypes/StepsCadenceRecord;
    .registers 10

    .line 270
    new-instance v0, Landroid/health/connect/datatypes/StepsCadenceRecord;

    iget-object v1, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    iget-object v2, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mStartTime:Ljava/time/Instant;

    iget-object v3, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    iget-object v4, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mEndTime:Ljava/time/Instant;

    iget-object v5, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    iget-object v6, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mSamples:Ljava/util/List;

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v8}, Landroid/health/connect/datatypes/StepsCadenceRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/util/List;ZLandroid/health/connect/datatypes/StepsCadenceRecord-IA;)V

    return-object v0
.end method

.method public whitelist clearEndZoneOffset()Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;
    .registers 2

    .line 260
    invoke-static {}, Landroid/health/connect/datatypes/RecordUtils;->getDefaultZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 261
    return-object p0
.end method

.method public whitelist clearStartZoneOffset()Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;
    .registers 2

    .line 253
    invoke-static {}, Landroid/health/connect/datatypes/RecordUtils;->getDefaultZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 254
    return-object p0
.end method

.method public whitelist setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;
    .registers 2
    .param p1, "endZoneOffset"    # Ljava/time/ZoneOffset;

    .line 245
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    iput-object p1, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 247
    return-object p0
.end method

.method public whitelist setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;
    .registers 2
    .param p1, "startZoneOffset"    # Ljava/time/ZoneOffset;

    .line 237
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    iput-object p1, p0, Landroid/health/connect/datatypes/StepsCadenceRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 239
    return-object p0
.end method
