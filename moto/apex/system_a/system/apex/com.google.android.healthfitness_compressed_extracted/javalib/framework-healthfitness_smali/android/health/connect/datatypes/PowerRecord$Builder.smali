.class public final Landroid/health/connect/datatypes/PowerRecord$Builder;
.super Ljava/lang/Object;
.source "PowerRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/datatypes/PowerRecord;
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
            "Landroid/health/connect/datatypes/PowerRecord$PowerRecordSample;",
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
            "Landroid/health/connect/datatypes/PowerRecord$PowerRecordSample;",
            ">;)V"
        }
    .end annotation

    .line 184
    .local p4, "powerRecordSamples":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/PowerRecord$PowerRecordSample;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 185
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    iput-object p1, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    .line 190
    iput-object p2, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mStartTime:Ljava/time/Instant;

    .line 191
    iput-object p3, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mEndTime:Ljava/time/Instant;

    .line 192
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->sampleTimeOrdering()Z

    move-result v0

    if-eqz v0, :cond_37

    .line 193
    new-instance v0, Ljava/util/TreeSet;

    new-instance v1, Landroid/health/connect/datatypes/PowerRecord$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/datatypes/PowerRecord$$ExternalSyntheticLambda0;-><init>()V

    .line 194
    invoke-static {v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    .line 195
    .local v0, "sampleSet":Ljava/util/TreeSet;, "Ljava/util/TreeSet<Landroid/health/connect/datatypes/PowerRecord$PowerRecordSample;>;"
    invoke-virtual {v0, p4}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    .line 196
    invoke-virtual {v0}, Ljava/util/TreeSet;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mSamples:Ljava/util/List;

    .line 197
    .end local v0    # "sampleSet":Ljava/util/TreeSet;, "Ljava/util/TreeSet<Landroid/health/connect/datatypes/PowerRecord$PowerRecordSample;>;"
    goto :goto_39

    .line 198
    :cond_37
    iput-object p4, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mSamples:Ljava/util/List;

    .line 200
    :goto_39
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 201
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 202
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/health/connect/datatypes/PowerRecord;
    .registers 10

    .line 255
    new-instance v0, Landroid/health/connect/datatypes/PowerRecord;

    iget-object v1, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    iget-object v2, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mStartTime:Ljava/time/Instant;

    iget-object v3, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    iget-object v4, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mEndTime:Ljava/time/Instant;

    iget-object v5, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    iget-object v6, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mSamples:Ljava/util/List;

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v8}, Landroid/health/connect/datatypes/PowerRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/util/List;ZLandroid/health/connect/datatypes/PowerRecord-IA;)V

    return-object v0
.end method

.method public blacklist buildWithoutValidation()Landroid/health/connect/datatypes/PowerRecord;
    .registers 10

    .line 240
    new-instance v0, Landroid/health/connect/datatypes/PowerRecord;

    iget-object v1, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    iget-object v2, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mStartTime:Ljava/time/Instant;

    iget-object v3, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    iget-object v4, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mEndTime:Ljava/time/Instant;

    iget-object v5, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    iget-object v6, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mSamples:Ljava/util/List;

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v8}, Landroid/health/connect/datatypes/PowerRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/util/List;ZLandroid/health/connect/datatypes/PowerRecord-IA;)V

    return-object v0
.end method

.method public whitelist clearEndZoneOffset()Landroid/health/connect/datatypes/PowerRecord$Builder;
    .registers 2

    .line 230
    invoke-static {}, Landroid/health/connect/datatypes/RecordUtils;->getDefaultZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 231
    return-object p0
.end method

.method public whitelist clearStartZoneOffset()Landroid/health/connect/datatypes/PowerRecord$Builder;
    .registers 2

    .line 223
    invoke-static {}, Landroid/health/connect/datatypes/RecordUtils;->getDefaultZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 224
    return-object p0
.end method

.method public whitelist setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/PowerRecord$Builder;
    .registers 2
    .param p1, "endZoneOffset"    # Ljava/time/ZoneOffset;

    .line 215
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    iput-object p1, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 217
    return-object p0
.end method

.method public whitelist setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/PowerRecord$Builder;
    .registers 2
    .param p1, "startZoneOffset"    # Ljava/time/ZoneOffset;

    .line 207
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    iput-object p1, p0, Landroid/health/connect/datatypes/PowerRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 209
    return-object p0
.end method
