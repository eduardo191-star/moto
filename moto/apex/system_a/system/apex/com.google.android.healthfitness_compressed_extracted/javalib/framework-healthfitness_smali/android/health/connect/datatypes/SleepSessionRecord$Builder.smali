.class public final Landroid/health/connect/datatypes/SleepSessionRecord$Builder;
.super Ljava/lang/Object;
.source "SleepSessionRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/datatypes/SleepSessionRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final blacklist mEndTime:Ljava/time/Instant;

.field private blacklist mEndZoneOffset:Ljava/time/ZoneOffset;

.field private final blacklist mMetadata:Landroid/health/connect/datatypes/Metadata;

.field private blacklist mNotes:Ljava/lang/CharSequence;

.field private final blacklist mStages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/SleepSessionRecord$Stage;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mStartTime:Ljava/time/Instant;

.field private blacklist mStartZoneOffset:Ljava/time/ZoneOffset;

.field private blacklist mTitle:Ljava/lang/CharSequence;


# direct methods
.method public constructor whitelist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/Instant;)V
    .registers 5
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "startTime"    # Ljava/time/Instant;
    .param p3, "endTime"    # Ljava/time/Instant;

    .line 303
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 304
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    iput-object p1, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    .line 308
    iput-object p2, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mStartTime:Ljava/time/Instant;

    .line 309
    iput-object p3, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mEndTime:Ljava/time/Instant;

    .line 310
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mStages:Ljava/util/List;

    .line 311
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 312
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 313
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/health/connect/datatypes/SleepSessionRecord;
    .registers 12

    .line 402
    new-instance v0, Landroid/health/connect/datatypes/SleepSessionRecord;

    iget-object v1, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    iget-object v2, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mStartTime:Ljava/time/Instant;

    iget-object v3, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    iget-object v4, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mEndTime:Ljava/time/Instant;

    iget-object v5, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    iget-object v6, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mStages:Ljava/util/List;

    iget-object v7, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mNotes:Ljava/lang/CharSequence;

    iget-object v8, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mTitle:Ljava/lang/CharSequence;

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v0 .. v10}, Landroid/health/connect/datatypes/SleepSessionRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/util/List;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLandroid/health/connect/datatypes/SleepSessionRecord-IA;)V

    return-object v0
.end method

.method public blacklist buildWithoutValidation()Landroid/health/connect/datatypes/SleepSessionRecord;
    .registers 12

    .line 387
    new-instance v0, Landroid/health/connect/datatypes/SleepSessionRecord;

    iget-object v1, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    iget-object v2, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mStartTime:Ljava/time/Instant;

    iget-object v3, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    iget-object v4, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mEndTime:Ljava/time/Instant;

    iget-object v5, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    iget-object v6, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mStages:Ljava/util/List;

    iget-object v7, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mNotes:Ljava/lang/CharSequence;

    iget-object v8, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mTitle:Ljava/lang/CharSequence;

    const/4 v9, 0x1

    const/4 v10, 0x0

    invoke-direct/range {v0 .. v10}, Landroid/health/connect/datatypes/SleepSessionRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/util/List;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLandroid/health/connect/datatypes/SleepSessionRecord-IA;)V

    return-object v0
.end method

.method public whitelist clearEndZoneOffset()Landroid/health/connect/datatypes/SleepSessionRecord$Builder;
    .registers 2

    .line 342
    invoke-static {}, Landroid/health/connect/datatypes/RecordUtils;->getDefaultZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 343
    return-object p0
.end method

.method public whitelist clearStartZoneOffset()Landroid/health/connect/datatypes/SleepSessionRecord$Builder;
    .registers 2

    .line 335
    invoke-static {}, Landroid/health/connect/datatypes/RecordUtils;->getDefaultZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 336
    return-object p0
.end method

.method public whitelist setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/SleepSessionRecord$Builder;
    .registers 2
    .param p1, "endZoneOffset"    # Ljava/time/ZoneOffset;

    .line 327
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    iput-object p1, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 329
    return-object p0
.end method

.method public whitelist setNotes(Ljava/lang/CharSequence;)Landroid/health/connect/datatypes/SleepSessionRecord$Builder;
    .registers 2
    .param p1, "notes"    # Ljava/lang/CharSequence;

    .line 353
    iput-object p1, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mNotes:Ljava/lang/CharSequence;

    .line 354
    return-object p0
.end method

.method public whitelist setStages(Ljava/util/List;)Landroid/health/connect/datatypes/SleepSessionRecord$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/SleepSessionRecord$Stage;",
            ">;)",
            "Landroid/health/connect/datatypes/SleepSessionRecord$Builder;"
        }
    .end annotation

    .line 375
    .local p1, "stages":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/SleepSessionRecord$Stage;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 376
    iget-object v0, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mStages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 377
    iget-object v0, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mStages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 378
    return-object p0
.end method

.method public whitelist setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/SleepSessionRecord$Builder;
    .registers 2
    .param p1, "startZoneOffset"    # Ljava/time/ZoneOffset;

    .line 318
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    iput-object p1, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 321
    return-object p0
.end method

.method public whitelist setTitle(Ljava/lang/CharSequence;)Landroid/health/connect/datatypes/SleepSessionRecord$Builder;
    .registers 2
    .param p1, "title"    # Ljava/lang/CharSequence;

    .line 364
    iput-object p1, p0, Landroid/health/connect/datatypes/SleepSessionRecord$Builder;->mTitle:Ljava/lang/CharSequence;

    .line 365
    return-object p0
.end method
