.class public final Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;
.super Ljava/lang/Object;
.source "AlcoholConsumptionRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/datatypes/AlcoholConsumptionRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mAlcoholByVolume:Landroid/health/connect/datatypes/units/Percentage;

.field private blacklist mBeverageType:I

.field private final blacklist mEndTime:Ljava/time/Instant;

.field private blacklist mEndZoneOffset:Ljava/time/ZoneOffset;

.field private final blacklist mMetadata:Landroid/health/connect/datatypes/Metadata;

.field private blacklist mNotes:Ljava/lang/CharSequence;

.field private blacklist mServingVolume:Landroid/health/connect/datatypes/units/Volume;

.field private final blacklist mStartTime:Ljava/time/Instant;

.field private blacklist mStartZoneOffset:Ljava/time/ZoneOffset;

.field private final blacklist mTemporalType:I


# direct methods
.method public constructor whitelist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;I)V
    .registers 5
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "time"    # Ljava/time/Instant;
    .param p3, "beverageType"    # I

    .line 326
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 327
    iput-object p1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    .line 328
    iput-object p2, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mStartTime:Ljava/time/Instant;

    .line 329
    iput-object p2, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mEndTime:Ljava/time/Instant;

    .line 330
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 331
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 332
    const/4 v0, 0x0

    iput v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mTemporalType:I

    .line 333
    iput p3, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mBeverageType:I

    .line 334
    return-void
.end method

.method public constructor whitelist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/Instant;I)V
    .registers 6
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "startTime"    # Ljava/time/Instant;
    .param p3, "endTime"    # Ljava/time/Instant;
    .param p4, "beverageType"    # I

    .line 349
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 350
    iput-object p1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    .line 351
    iput-object p2, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mStartTime:Ljava/time/Instant;

    .line 352
    iput-object p3, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mEndTime:Ljava/time/Instant;

    .line 353
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 354
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 355
    const/4 v0, 0x1

    iput v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mTemporalType:I

    .line 356
    iput p4, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mBeverageType:I

    .line 357
    return-void
.end method

.method public constructor whitelist <init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/LocalDate;I)V
    .registers 6
    .param p1, "metadata"    # Landroid/health/connect/datatypes/Metadata;
    .param p2, "date"    # Ljava/time/LocalDate;
    .param p3, "beverageType"    # I

    .line 370
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 371
    iput-object p1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    .line 372
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {p2}, Ljava/time/LocalDate;->atStartOfDay()Ljava/time/LocalDateTime;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/LocalDateTime;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 373
    nop

    .line 374
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    sget-object v1, Ljava/time/LocalTime;->MAX:Ljava/time/LocalTime;

    invoke-virtual {v1, p2}, Ljava/time/LocalTime;->atDate(Ljava/time/LocalDate;)Ljava/time/LocalDateTime;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/LocalDateTime;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 375
    invoke-virtual {p2}, Ljava/time/LocalDate;->atStartOfDay()Ljava/time/LocalDateTime;

    move-result-object v0

    iget-object v1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    invoke-virtual {v0, v1}, Ljava/time/LocalDateTime;->toInstant(Ljava/time/ZoneOffset;)Ljava/time/Instant;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mStartTime:Ljava/time/Instant;

    .line 376
    sget-object v0, Ljava/time/LocalTime;->MAX:Ljava/time/LocalTime;

    invoke-virtual {v0, p2}, Ljava/time/LocalTime;->atDate(Ljava/time/LocalDate;)Ljava/time/LocalDateTime;

    move-result-object v0

    iget-object v1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    invoke-virtual {v0, v1}, Ljava/time/LocalDateTime;->toInstant(Ljava/time/ZoneOffset;)Ljava/time/Instant;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mEndTime:Ljava/time/Instant;

    .line 377
    const/4 v0, 0x2

    iput v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mTemporalType:I

    .line 378
    iput p3, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mBeverageType:I

    .line 379
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/health/connect/datatypes/AlcoholConsumptionRecord;
    .registers 14

    .line 479
    new-instance v0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;

    iget-object v1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    iget-object v2, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mStartTime:Ljava/time/Instant;

    iget-object v3, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    iget-object v4, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mEndTime:Ljava/time/Instant;

    iget-object v5, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    iget v6, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mTemporalType:I

    iget v7, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mBeverageType:I

    iget-object v8, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mServingVolume:Landroid/health/connect/datatypes/units/Volume;

    iget-object v9, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mAlcoholByVolume:Landroid/health/connect/datatypes/units/Percentage;

    iget-object v10, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mNotes:Ljava/lang/CharSequence;

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v0 .. v12}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;IILandroid/health/connect/datatypes/units/Volume;Landroid/health/connect/datatypes/units/Percentage;Ljava/lang/CharSequence;ZLandroid/health/connect/datatypes/AlcoholConsumptionRecord-IA;)V

    return-object v0
.end method

.method public blacklist buildWithoutValidation()Landroid/health/connect/datatypes/AlcoholConsumptionRecord;
    .registers 14

    .line 460
    new-instance v0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;

    iget-object v1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    iget-object v2, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mStartTime:Ljava/time/Instant;

    iget-object v3, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    iget-object v4, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mEndTime:Ljava/time/Instant;

    iget-object v5, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    iget v6, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mTemporalType:I

    iget v7, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mBeverageType:I

    iget-object v8, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mServingVolume:Landroid/health/connect/datatypes/units/Volume;

    iget-object v9, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mAlcoholByVolume:Landroid/health/connect/datatypes/units/Percentage;

    iget-object v10, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mNotes:Ljava/lang/CharSequence;

    const/4 v11, 0x1

    const/4 v12, 0x0

    invoke-direct/range {v0 .. v12}, Landroid/health/connect/datatypes/AlcoholConsumptionRecord;-><init>(Landroid/health/connect/datatypes/Metadata;Ljava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;IILandroid/health/connect/datatypes/units/Volume;Landroid/health/connect/datatypes/units/Percentage;Ljava/lang/CharSequence;ZLandroid/health/connect/datatypes/AlcoholConsumptionRecord-IA;)V

    return-object v0
.end method

.method public whitelist clearEndZoneOffset()Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;
    .registers 2

    .line 407
    invoke-static {}, Landroid/health/connect/datatypes/RecordUtils;->getDefaultZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 408
    return-object p0
.end method

.method public whitelist clearStartZoneOffset()Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;
    .registers 2

    .line 400
    invoke-static {}, Landroid/health/connect/datatypes/RecordUtils;->getDefaultZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 401
    return-object p0
.end method

.method public whitelist setAlcoholByVolume(Landroid/health/connect/datatypes/units/Percentage;)Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;
    .registers 2
    .param p1, "alcoholByVolume"    # Landroid/health/connect/datatypes/units/Percentage;

    .line 443
    iput-object p1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mAlcoholByVolume:Landroid/health/connect/datatypes/units/Percentage;

    .line 444
    return-object p0
.end method

.method public whitelist setBeverageType(I)Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;
    .registers 2
    .param p1, "beverageType"    # I

    .line 419
    iput p1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mBeverageType:I

    .line 420
    return-object p0
.end method

.method public whitelist setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;
    .registers 2
    .param p1, "endZoneOffset"    # Ljava/time/ZoneOffset;

    .line 392
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    iput-object p1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 394
    return-object p0
.end method

.method public whitelist setNotes(Ljava/lang/CharSequence;)Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;
    .registers 2
    .param p1, "notes"    # Ljava/lang/CharSequence;

    .line 450
    iput-object p1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mNotes:Ljava/lang/CharSequence;

    .line 451
    return-object p0
.end method

.method public whitelist setServingVolume(Landroid/health/connect/datatypes/units/Volume;)Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;
    .registers 2
    .param p1, "servingVolume"    # Landroid/health/connect/datatypes/units/Volume;

    .line 431
    iput-object p1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mServingVolume:Landroid/health/connect/datatypes/units/Volume;

    .line 432
    return-object p0
.end method

.method public whitelist setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;
    .registers 2
    .param p1, "startZoneOffset"    # Ljava/time/ZoneOffset;

    .line 384
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 385
    iput-object p1, p0, Landroid/health/connect/datatypes/AlcoholConsumptionRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 386
    return-object p0
.end method
