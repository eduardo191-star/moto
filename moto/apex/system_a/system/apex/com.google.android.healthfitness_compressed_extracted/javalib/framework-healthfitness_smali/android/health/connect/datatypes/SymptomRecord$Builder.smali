.class public final Landroid/health/connect/datatypes/SymptomRecord$Builder;
.super Ljava/lang/Object;
.source "SymptomRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/datatypes/SymptomRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mCount:I

.field private final blacklist mEndTime:Ljava/time/Instant;

.field private blacklist mEndZoneOffset:Ljava/time/ZoneOffset;

.field private final blacklist mMetadata:Landroid/health/connect/datatypes/Metadata;

.field private blacklist mNotes:Ljava/lang/String;

.field private blacklist mSeverity:I

.field private final blacklist mStartTime:Ljava/time/Instant;

.field private blacklist mStartZoneOffset:Ljava/time/ZoneOffset;

.field private final blacklist mSymptomType:I

.field private final blacklist mTemporalType:I


# direct methods
.method public constructor whitelist <init>(ILjava/time/Instant;Landroid/health/connect/datatypes/Metadata;)V
    .registers 7
    .param p1, "symptomType"    # I
    .param p2, "time"    # Ljava/time/Instant;
    .param p3, "metadata"    # Landroid/health/connect/datatypes/Metadata;

    .line 574
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 561
    const/4 v0, 0x0

    iput v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mSeverity:I

    .line 562
    const/4 v1, 0x1

    iput v1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mCount:I

    .line 575
    iput p1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mSymptomType:I

    .line 576
    const-string v1, "Time cannot be null"

    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/time/Instant;

    iput-object v2, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mStartTime:Ljava/time/Instant;

    .line 577
    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/time/Instant;

    iput-object v1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mEndTime:Ljava/time/Instant;

    .line 578
    const-string v1, "Metadata cannot be null"

    invoke-static {p3, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/Metadata;

    iput-object v1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    .line 579
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 580
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 581
    iput v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mTemporalType:I

    .line 582
    return-void
.end method

.method public constructor whitelist <init>(ILjava/time/Instant;Ljava/time/Instant;Landroid/health/connect/datatypes/Metadata;)V
    .registers 7
    .param p1, "symptomType"    # I
    .param p2, "startTime"    # Ljava/time/Instant;
    .param p3, "endTime"    # Ljava/time/Instant;
    .param p4, "metadata"    # Landroid/health/connect/datatypes/Metadata;

    .line 597
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 561
    const/4 v0, 0x0

    iput v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mSeverity:I

    .line 562
    const/4 v0, 0x1

    iput v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mCount:I

    .line 598
    invoke-virtual {p2, p3}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    move-result v1

    if-eqz v1, :cond_4e

    .line 601
    iput p1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mSymptomType:I

    .line 602
    const-string v1, "StartTime cannot be null"

    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/time/Instant;

    iput-object v1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mStartTime:Ljava/time/Instant;

    .line 603
    const-string v1, "EndTime cannot be null"

    invoke-static {p3, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/time/Instant;

    iput-object v1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mEndTime:Ljava/time/Instant;

    .line 604
    const-string v1, "Metadata cannot be null"

    invoke-static {p4, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/Metadata;

    iput-object v1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    .line 605
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 606
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    move-result-object v1

    iput-object v1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 607
    iput v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mTemporalType:I

    .line 608
    return-void

    .line 599
    :cond_4e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "startTime must be before endTime"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist <init>(ILjava/time/LocalDate;Landroid/health/connect/datatypes/Metadata;)V
    .registers 6
    .param p1, "symptomType"    # I
    .param p2, "date"    # Ljava/time/LocalDate;
    .param p3, "metadata"    # Landroid/health/connect/datatypes/Metadata;

    .line 619
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 561
    const/4 v0, 0x0

    iput v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mSeverity:I

    .line 562
    const/4 v0, 0x1

    iput v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mCount:I

    .line 620
    const-string v0, "Date cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 621
    iput p1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mSymptomType:I

    .line 622
    const-string v0, "Metadata cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/datatypes/Metadata;

    iput-object v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    .line 623
    nop

    .line 624
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {p2}, Ljava/time/LocalDate;->atStartOfDay()Ljava/time/LocalDateTime;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/LocalDateTime;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 625
    nop

    .line 626
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    sget-object v1, Ljava/time/LocalTime;->MAX:Ljava/time/LocalTime;

    invoke-virtual {v1, p2}, Ljava/time/LocalTime;->atDate(Ljava/time/LocalDate;)Ljava/time/LocalDateTime;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/LocalDateTime;)Ljava/time/ZoneOffset;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 627
    invoke-virtual {p2}, Ljava/time/LocalDate;->atStartOfDay()Ljava/time/LocalDateTime;

    move-result-object v0

    iget-object v1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    invoke-virtual {v0, v1}, Ljava/time/LocalDateTime;->toInstant(Ljava/time/ZoneOffset;)Ljava/time/Instant;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mStartTime:Ljava/time/Instant;

    .line 628
    sget-object v0, Ljava/time/LocalTime;->MAX:Ljava/time/LocalTime;

    invoke-virtual {v0, p2}, Ljava/time/LocalTime;->atDate(Ljava/time/LocalDate;)Ljava/time/LocalDateTime;

    move-result-object v0

    iget-object v1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    invoke-virtual {v0, v1}, Ljava/time/LocalDateTime;->toInstant(Ljava/time/ZoneOffset;)Ljava/time/Instant;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mEndTime:Ljava/time/Instant;

    .line 629
    const/4 v0, 0x2

    iput v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mTemporalType:I

    .line 630
    return-void
.end method

.method private blacklist build(Z)Landroid/health/connect/datatypes/SymptomRecord;
    .registers 15
    .param p1, "skipValidation"    # Z

    .line 726
    new-instance v0, Landroid/health/connect/datatypes/SymptomRecord;

    iget v1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mSymptomType:I

    iget-object v2, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mNotes:Ljava/lang/String;

    iget v3, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mSeverity:I

    iget v4, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mCount:I

    iget v5, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mTemporalType:I

    iget-object v6, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mStartTime:Ljava/time/Instant;

    iget-object v7, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    iget-object v8, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mEndTime:Ljava/time/Instant;

    iget-object v9, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    iget-object v10, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mMetadata:Landroid/health/connect/datatypes/Metadata;

    const/4 v12, 0x0

    move v11, p1

    .end local p1    # "skipValidation":Z
    .local v11, "skipValidation":Z
    invoke-direct/range {v0 .. v12}, Landroid/health/connect/datatypes/SymptomRecord;-><init>(ILjava/lang/String;IIILjava/time/Instant;Ljava/time/ZoneOffset;Ljava/time/Instant;Ljava/time/ZoneOffset;Landroid/health/connect/datatypes/Metadata;ZLandroid/health/connect/datatypes/SymptomRecord-IA;)V

    return-object v0
.end method


# virtual methods
.method public whitelist build()Landroid/health/connect/datatypes/SymptomRecord;
    .registers 2

    .line 712
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/health/connect/datatypes/SymptomRecord$Builder;->build(Z)Landroid/health/connect/datatypes/SymptomRecord;

    move-result-object v0

    return-object v0
.end method

.method public blacklist buildWithoutValidation()Landroid/health/connect/datatypes/SymptomRecord;
    .registers 2

    .line 721
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/health/connect/datatypes/SymptomRecord$Builder;->build(Z)Landroid/health/connect/datatypes/SymptomRecord;

    move-result-object v0

    return-object v0
.end method

.method public whitelist setCount(I)Landroid/health/connect/datatypes/SymptomRecord$Builder;
    .registers 4
    .param p1, "count"    # I

    .line 665
    iget v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mTemporalType:I

    if-eqz v0, :cond_7

    .line 669
    iput p1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mCount:I

    .line 670
    return-object p0

    .line 666
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Count is not supported for instant symptom records."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setEndZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/SymptomRecord$Builder;
    .registers 4
    .param p1, "endZoneOffset"    # Ljava/time/ZoneOffset;

    .line 699
    iget v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mTemporalType:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_8

    .line 703
    iput-object p1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mEndZoneOffset:Ljava/time/ZoneOffset;

    .line 704
    return-object p0

    .line 700
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Zone offset is not supported for local date symptom records."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setNotes(Ljava/lang/String;)Landroid/health/connect/datatypes/SymptomRecord$Builder;
    .registers 2
    .param p1, "notes"    # Ljava/lang/String;

    .line 640
    iput-object p1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mNotes:Ljava/lang/String;

    .line 641
    return-object p0
.end method

.method public whitelist setSeverity(I)Landroid/health/connect/datatypes/SymptomRecord$Builder;
    .registers 2
    .param p1, "severity"    # I

    .line 652
    iput p1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mSeverity:I

    .line 653
    return-object p0
.end method

.method public whitelist setStartZoneOffset(Ljava/time/ZoneOffset;)Landroid/health/connect/datatypes/SymptomRecord$Builder;
    .registers 4
    .param p1, "startZoneOffset"    # Ljava/time/ZoneOffset;

    .line 682
    iget v0, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mTemporalType:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_8

    .line 686
    iput-object p1, p0, Landroid/health/connect/datatypes/SymptomRecord$Builder;->mStartZoneOffset:Ljava/time/ZoneOffset;

    .line 687
    return-object p0

    .line 683
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Zone offset is not supported for local date symptom records."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
