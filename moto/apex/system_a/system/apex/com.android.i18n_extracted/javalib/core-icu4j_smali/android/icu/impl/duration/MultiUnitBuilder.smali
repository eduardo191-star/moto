.class Landroid/icu/impl/duration/MultiUnitBuilder;
.super Landroid/icu/impl/duration/PeriodBuilderImpl;
.source "BasicPeriodBuilderFactory.java"


# instance fields
.field private blacklist nPeriods:I


# direct methods
.method constructor blacklist <init>(ILandroid/icu/impl/duration/BasicPeriodBuilderFactory$Settings;)V
    .registers 3
    .param p1, "nPeriods"    # I
    .param p2, "settings"    # Landroid/icu/impl/duration/BasicPeriodBuilderFactory$Settings;

    .line 495
    invoke-direct {p0, p2}, Landroid/icu/impl/duration/PeriodBuilderImpl;-><init>(Landroid/icu/impl/duration/BasicPeriodBuilderFactory$Settings;)V

    .line 496
    iput p1, p0, Landroid/icu/impl/duration/MultiUnitBuilder;->nPeriods:I

    .line 497
    return-void
.end method

.method public static blacklist get(ILandroid/icu/impl/duration/BasicPeriodBuilderFactory$Settings;)Landroid/icu/impl/duration/MultiUnitBuilder;
    .registers 3
    .param p0, "nPeriods"    # I
    .param p1, "settings"    # Landroid/icu/impl/duration/BasicPeriodBuilderFactory$Settings;

    .line 500
    if-lez p0, :cond_a

    if-eqz p1, :cond_a

    .line 501
    new-instance v0, Landroid/icu/impl/duration/MultiUnitBuilder;

    invoke-direct {v0, p0, p1}, Landroid/icu/impl/duration/MultiUnitBuilder;-><init>(ILandroid/icu/impl/duration/BasicPeriodBuilderFactory$Settings;)V

    return-object v0

    .line 503
    :cond_a
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method protected blacklist handleCreate(JJZ)Landroid/icu/impl/duration/Period;
    .registers 20
    .param p1, "duration"    # J
    .param p3, "referenceDate"    # J
    .param p5, "inPast"    # Z

    .line 514
    move-object v0, p0

    const/4 v1, 0x0

    .line 515
    .local v1, "period":Landroid/icu/impl/duration/Period;
    const/4 v2, 0x0

    .line 516
    .local v2, "n":I
    iget-object v3, v0, Landroid/icu/impl/duration/MultiUnitBuilder;->settings:Landroid/icu/impl/duration/BasicPeriodBuilderFactory$Settings;

    invoke-virtual {v3}, Landroid/icu/impl/duration/BasicPeriodBuilderFactory$Settings;->effectiveSet()S

    move-result v3

    .line 517
    .local v3, "uset":S
    const/4 v4, 0x0

    move v5, v2

    move v6, v4

    move-object v4, v1

    move-wide v1, p1

    .end local v2    # "n":I
    .end local p1    # "duration":J
    .local v1, "duration":J
    .local v4, "period":Landroid/icu/impl/duration/Period;
    .local v5, "n":I
    .local v6, "i":I
    :goto_e
    sget-object v7, Landroid/icu/impl/duration/TimeUnit;->units:[Landroid/icu/impl/duration/TimeUnit;

    array-length v7, v7

    if-ge v6, v7, :cond_5d

    .line 518
    const/4 v7, 0x1

    shl-int/2addr v7, v6

    and-int/2addr v7, v3

    if-eqz v7, :cond_58

    .line 519
    sget-object v7, Landroid/icu/impl/duration/TimeUnit;->units:[Landroid/icu/impl/duration/TimeUnit;

    aget-object v7, v7, v6

    .line 520
    .local v7, "unit":Landroid/icu/impl/duration/TimeUnit;
    iget v8, v0, Landroid/icu/impl/duration/MultiUnitBuilder;->nPeriods:I

    if-ne v5, v8, :cond_23

    .line 521
    move/from16 v13, p5

    goto :goto_5f

    .line 523
    :cond_23
    invoke-virtual {p0, v7}, Landroid/icu/impl/duration/MultiUnitBuilder;->approximateDurationOf(Landroid/icu/impl/duration/TimeUnit;)J

    move-result-wide v8

    .line 524
    .local v8, "unitDuration":J
    cmp-long v10, v1, v8

    if-gez v10, :cond_31

    if-lez v5, :cond_2e

    goto :goto_31

    :cond_2e
    move/from16 v13, p5

    goto :goto_5a

    .line 525
    :cond_31
    :goto_31
    add-int/lit8 v5, v5, 0x1

    .line 526
    long-to-double v10, v1

    long-to-double v12, v8

    div-double/2addr v10, v12

    .line 527
    .local v10, "count":D
    iget v12, v0, Landroid/icu/impl/duration/MultiUnitBuilder;->nPeriods:I

    if-ge v5, v12, :cond_42

    .line 528
    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    .line 529
    long-to-double v12, v8

    mul-double/2addr v12, v10

    double-to-long v12, v12

    sub-long/2addr v1, v12

    .line 531
    :cond_42
    if-nez v4, :cond_50

    .line 532
    double-to-float v12, v10

    invoke-static {v12, v7}, Landroid/icu/impl/duration/Period;->at(FLandroid/icu/impl/duration/TimeUnit;)Landroid/icu/impl/duration/Period;

    move-result-object v12

    move/from16 v13, p5

    invoke-virtual {v12, v13}, Landroid/icu/impl/duration/Period;->inPast(Z)Landroid/icu/impl/duration/Period;

    move-result-object v4

    goto :goto_5a

    .line 534
    :cond_50
    move/from16 v13, p5

    double-to-float v12, v10

    invoke-virtual {v4, v12, v7}, Landroid/icu/impl/duration/Period;->and(FLandroid/icu/impl/duration/TimeUnit;)Landroid/icu/impl/duration/Period;

    move-result-object v4

    goto :goto_5a

    .line 518
    .end local v7    # "unit":Landroid/icu/impl/duration/TimeUnit;
    .end local v8    # "unitDuration":J
    .end local v10    # "count":D
    :cond_58
    move/from16 v13, p5

    .line 517
    :goto_5a
    add-int/lit8 v6, v6, 0x1

    goto :goto_e

    :cond_5d
    move/from16 v13, p5

    .line 539
    .end local v6    # "i":I
    :goto_5f
    return-object v4
.end method

.method protected blacklist withSettings(Landroid/icu/impl/duration/BasicPeriodBuilderFactory$Settings;)Landroid/icu/impl/duration/PeriodBuilder;
    .registers 3
    .param p1, "settingsToUse"    # Landroid/icu/impl/duration/BasicPeriodBuilderFactory$Settings;

    .line 508
    iget v0, p0, Landroid/icu/impl/duration/MultiUnitBuilder;->nPeriods:I

    invoke-static {v0, p1}, Landroid/icu/impl/duration/MultiUnitBuilder;->get(ILandroid/icu/impl/duration/BasicPeriodBuilderFactory$Settings;)Landroid/icu/impl/duration/MultiUnitBuilder;

    move-result-object v0

    return-object v0
.end method
