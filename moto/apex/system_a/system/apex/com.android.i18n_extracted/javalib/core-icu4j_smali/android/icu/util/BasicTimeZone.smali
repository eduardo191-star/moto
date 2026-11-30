.class public abstract Landroid/icu/util/BasicTimeZone;
.super Landroid/icu/util/TimeZone;
.source "BasicTimeZone.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/icu/util/BasicTimeZone$LocalOption;
    }
.end annotation


# static fields
.field protected static final greylist-max-o FORMER_LATTER_MASK:I = 0xc
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field protected static final greylist-max-o LOCAL_DST:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field protected static final greylist-max-o LOCAL_FORMER:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field protected static final greylist-max-o LOCAL_LATTER:I = 0xc
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field protected static final greylist-max-o LOCAL_STD:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final greylist-max-o MILLIS_PER_YEAR:J = 0x757b12c00L

.field protected static final greylist-max-o STD_DST_MASK:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final whitelist serialVersionUID:J = -0x2c77e2591bf19444L


# direct methods
.method protected constructor greylist-max-o <init>()V
    .registers 1

    .line 655
    invoke-direct {p0}, Landroid/icu/util/TimeZone;-><init>()V

    .line 656
    return-void
.end method

.method protected constructor greylist-max-o <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "ID"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 666
    invoke-direct {p0, p1}, Landroid/icu/util/TimeZone;-><init>(Ljava/lang/String;)V

    .line 667
    return-void
.end method

.method protected static blacklist getLocalOptionValue(Landroid/icu/util/BasicTimeZone$LocalOption;)I
    .registers 2
    .param p0, "locOpt"    # Landroid/icu/util/BasicTimeZone$LocalOption;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 593
    invoke-static {p0}, Landroid/icu/util/BasicTimeZone$LocalOption;->-$$Nest$fgetflagVal(Landroid/icu/util/BasicTimeZone$LocalOption;)I

    move-result v0

    return v0
.end method


# virtual methods
.method public abstract greylist-max-o getNextTransition(JZ)Landroid/icu/util/TimeZoneTransition;
.end method

.method public blacklist getOffsetFromLocal(JLandroid/icu/util/BasicTimeZone$LocalOption;Landroid/icu/util/BasicTimeZone$LocalOption;[I)V
    .registers 8
    .param p1, "date"    # J
    .param p3, "nonExistingTimeOpt"    # Landroid/icu/util/BasicTimeZone$LocalOption;
    .param p4, "duplicatedTimeOpt"    # Landroid/icu/util/BasicTimeZone$LocalOption;
    .param p5, "offsets"    # [I

    .line 649
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Not implemented"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract greylist-max-o getPreviousTransition(JZ)Landroid/icu/util/TimeZoneTransition;
.end method

.method public greylist-max-o getSimpleTimeZoneRulesNear(J)[Landroid/icu/util/TimeZoneRule;
    .registers 36
    .param p1, "date"    # J

    .line 380
    move-object/from16 v0, p0

    move-wide/from16 v7, p1

    const/4 v1, 0x0

    .line 381
    .local v1, "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    const/4 v9, 0x0

    .line 383
    .local v9, "initialRule":Landroid/icu/util/TimeZoneRule;
    const/4 v10, 0x0

    invoke-virtual {v0, v7, v8, v10}, Landroid/icu/util/BasicTimeZone;->getNextTransition(JZ)Landroid/icu/util/TimeZoneTransition;

    move-result-object v2

    .line 384
    .local v2, "tr":Landroid/icu/util/TimeZoneTransition;
    const/4 v12, 0x2

    if-eqz v2, :cond_2d5

    .line 385
    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v3

    invoke-virtual {v3}, Landroid/icu/util/TimeZoneRule;->getName()Ljava/lang/String;

    move-result-object v14

    .line 386
    .local v14, "initialName":Ljava/lang/String;
    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v3

    invoke-virtual {v3}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v6

    .line 387
    .local v6, "initialRaw":I
    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v3

    invoke-virtual {v3}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v5

    .line 391
    .local v5, "initialDst":I
    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v3

    .line 392
    .local v3, "nextTransitionTime":J
    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v15

    invoke-virtual {v15}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v15

    if-nez v15, :cond_3e

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v15

    invoke-virtual {v15}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v15

    if-nez v15, :cond_52

    .line 393
    :cond_3e
    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v15

    invoke-virtual {v15}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v15

    if-eqz v15, :cond_2bf

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v15

    invoke-virtual {v15}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v15

    if-nez v15, :cond_2bf

    :cond_52
    const-wide v22, 0x757b12c00L

    add-long v15, v7, v22

    cmp-long v15, v15, v3

    if-lez v15, :cond_2bf

    .line 395
    new-array v1, v12, [Landroid/icu/util/AnnualTimeZoneRule;

    .line 397
    nop

    .line 398
    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v15

    invoke-virtual {v15}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v15

    int-to-long v11, v15

    add-long/2addr v11, v3

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v15

    invoke-virtual {v15}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v15

    move-object/from16 v24, v14

    .end local v14    # "initialName":Ljava/lang/String;
    .local v24, "initialName":Ljava/lang/String;
    int-to-long v13, v15

    add-long/2addr v11, v13

    .line 397
    const/4 v13, 0x0

    invoke-static {v11, v12, v13}, Landroid/icu/impl/Grego;->timeToFields(J[I)[I

    move-result-object v11

    .line 399
    .local v11, "dtfields":[I
    aget v12, v11, v10

    const/4 v13, 0x1

    aget v14, v11, v13

    const/4 v15, 0x2

    aget v10, v11, v15

    invoke-static {v12, v14, v10}, Landroid/icu/impl/Grego;->getDayOfWeekInMonth(III)I

    move-result v10

    .line 401
    .local v10, "weekInMonth":I
    new-instance v12, Landroid/icu/util/DateTimeRule;

    aget v17, v11, v13

    const/4 v13, 0x3

    aget v19, v11, v13

    const/4 v13, 0x5

    aget v20, v11, v13

    const/16 v21, 0x0

    move-object/from16 v16, v12

    move/from16 v18, v10

    invoke-direct/range {v16 .. v21}, Landroid/icu/util/DateTimeRule;-><init>(IIIII)V

    move-object/from16 v19, v12

    .line 404
    .local v19, "dtr":Landroid/icu/util/DateTimeRule;
    const/4 v12, 0x0

    .line 412
    .local v12, "secondRule":Landroid/icu/util/AnnualTimeZoneRule;
    new-instance v14, Landroid/icu/util/AnnualTimeZoneRule;

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v15

    invoke-virtual {v15}, Landroid/icu/util/TimeZoneRule;->getName()Ljava/lang/String;

    move-result-object v16

    .line 413
    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v15

    invoke-virtual {v15}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v18

    const/4 v15, 0x0

    aget v20, v11, v15

    const v21, 0x7fffffff

    move v13, v15

    move-object v15, v14

    move/from16 v17, v6

    invoke-direct/range {v15 .. v21}, Landroid/icu/util/AnnualTimeZoneRule;-><init>(Ljava/lang/String;IILandroid/icu/util/DateTimeRule;II)V

    aput-object v14, v1, v13

    .line 416
    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v14

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v14

    if-ne v14, v6, :cond_1d4

    .line 419
    invoke-virtual {v0, v3, v4, v13}, Landroid/icu/util/BasicTimeZone;->getNextTransition(JZ)Landroid/icu/util/TimeZoneTransition;

    move-result-object v14

    .line 420
    .end local v2    # "tr":Landroid/icu/util/TimeZoneTransition;
    .local v14, "tr":Landroid/icu/util/TimeZoneTransition;
    if-eqz v14, :cond_1cb

    .line 423
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v2

    if-nez v2, :cond_e2

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v2

    if-nez v2, :cond_f6

    .line 424
    :cond_e2
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v2

    if-eqz v2, :cond_1c3

    .line 425
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v2

    if-nez v2, :cond_1bb

    :cond_f6
    add-long v22, v3, v22

    .line 426
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v15

    cmp-long v2, v22, v15

    if-lez v2, :cond_1b3

    .line 428
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v15

    .line 429
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v2

    move-object v13, v1

    .end local v1    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .local v13, "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    int-to-long v1, v2

    add-long/2addr v15, v1

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v1

    int-to-long v1, v1

    add-long/2addr v1, v15

    .line 428
    invoke-static {v1, v2, v11}, Landroid/icu/impl/Grego;->timeToFields(J[I)[I

    move-result-object v11

    .line 431
    const/4 v1, 0x0

    aget v2, v11, v1

    const/4 v1, 0x1

    aget v15, v11, v1

    const/16 v16, 0x2

    aget v1, v11, v16

    invoke-static {v2, v15, v1}, Landroid/icu/impl/Grego;->getDayOfWeekInMonth(III)I

    move-result v10

    .line 433
    new-instance v1, Landroid/icu/util/DateTimeRule;

    const/4 v2, 0x1

    aget v27, v11, v2

    const/4 v2, 0x3

    aget v29, v11, v2

    const/4 v2, 0x5

    aget v30, v11, v2

    const/16 v31, 0x0

    move-object/from16 v26, v1

    move/from16 v28, v10

    invoke-direct/range {v26 .. v31}, Landroid/icu/util/DateTimeRule;-><init>(IIIII)V

    move-object/from16 v30, v1

    .line 435
    .end local v19    # "dtr":Landroid/icu/util/DateTimeRule;
    .local v30, "dtr":Landroid/icu/util/DateTimeRule;
    new-instance v1, Landroid/icu/util/AnnualTimeZoneRule;

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneRule;->getName()Ljava/lang/String;

    move-result-object v27

    .line 436
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v28

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v29

    const/4 v2, 0x0

    aget v15, v11, v2

    const/4 v2, 0x1

    add-int/lit8 v31, v15, -0x1

    const v32, 0x7fffffff

    move-object/from16 v26, v1

    invoke-direct/range {v26 .. v32}, Landroid/icu/util/AnnualTimeZoneRule;-><init>(Ljava/lang/String;IILandroid/icu/util/DateTimeRule;II)V

    move-object v12, v1

    .line 439
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v15

    .line 440
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v16

    .line 439
    const/16 v17, 0x1

    move-object v1, v12

    move-wide/from16 v22, v3

    .end local v3    # "nextTransitionTime":J
    .local v22, "nextTransitionTime":J
    move-wide/from16 v2, p1

    move v4, v15

    move v15, v5

    .end local v5    # "initialDst":I
    .local v15, "initialDst":I
    move/from16 v5, v16

    move-object/from16 v26, v9

    move v9, v6

    .end local v6    # "initialRaw":I
    .local v9, "initialRaw":I
    .local v26, "initialRule":Landroid/icu/util/TimeZoneRule;
    move/from16 v6, v17

    invoke-virtual/range {v1 .. v6}, Landroid/icu/util/AnnualTimeZoneRule;->getPreviousStart(JIIZ)Ljava/util/Date;

    move-result-object v1

    .line 441
    .local v1, "d":Ljava/util/Date;
    if-eqz v1, :cond_1af

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    cmp-long v2, v2, v7

    if-gtz v2, :cond_1af

    .line 442
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v2

    if-ne v9, v2, :cond_1af

    .line 443
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v2

    if-ne v15, v2, :cond_1af

    .line 445
    const/4 v2, 0x1

    aput-object v12, v13, v2

    .line 451
    .end local v1    # "d":Ljava/util/Date;
    :cond_1af
    move-object v2, v14

    move-object/from16 v19, v30

    goto :goto_1db

    .line 426
    .end local v13    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .end local v15    # "initialDst":I
    .end local v22    # "nextTransitionTime":J
    .end local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    .end local v30    # "dtr":Landroid/icu/util/DateTimeRule;
    .local v1, "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .restart local v3    # "nextTransitionTime":J
    .restart local v5    # "initialDst":I
    .restart local v6    # "initialRaw":I
    .local v9, "initialRule":Landroid/icu/util/TimeZoneRule;
    .restart local v19    # "dtr":Landroid/icu/util/DateTimeRule;
    :cond_1b3
    move-object v13, v1

    move-wide/from16 v22, v3

    move v15, v5

    move-object/from16 v26, v9

    move v9, v6

    .end local v1    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .end local v3    # "nextTransitionTime":J
    .end local v5    # "initialDst":I
    .end local v6    # "initialRaw":I
    .local v9, "initialRaw":I
    .restart local v13    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .restart local v15    # "initialDst":I
    .restart local v22    # "nextTransitionTime":J
    .restart local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    goto :goto_1d2

    .line 425
    .end local v13    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .end local v15    # "initialDst":I
    .end local v22    # "nextTransitionTime":J
    .end local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    .restart local v1    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .restart local v3    # "nextTransitionTime":J
    .restart local v5    # "initialDst":I
    .restart local v6    # "initialRaw":I
    .local v9, "initialRule":Landroid/icu/util/TimeZoneRule;
    :cond_1bb
    move-object v13, v1

    move-wide/from16 v22, v3

    move v15, v5

    move-object/from16 v26, v9

    move v9, v6

    .end local v1    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .end local v3    # "nextTransitionTime":J
    .end local v5    # "initialDst":I
    .end local v6    # "initialRaw":I
    .local v9, "initialRaw":I
    .restart local v13    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .restart local v15    # "initialDst":I
    .restart local v22    # "nextTransitionTime":J
    .restart local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    goto :goto_1d2

    .line 424
    .end local v13    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .end local v15    # "initialDst":I
    .end local v22    # "nextTransitionTime":J
    .end local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    .restart local v1    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .restart local v3    # "nextTransitionTime":J
    .restart local v5    # "initialDst":I
    .restart local v6    # "initialRaw":I
    .local v9, "initialRule":Landroid/icu/util/TimeZoneRule;
    :cond_1c3
    move-object v13, v1

    move-wide/from16 v22, v3

    move v15, v5

    move-object/from16 v26, v9

    move v9, v6

    .end local v1    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .end local v3    # "nextTransitionTime":J
    .end local v5    # "initialDst":I
    .end local v6    # "initialRaw":I
    .local v9, "initialRaw":I
    .restart local v13    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .restart local v15    # "initialDst":I
    .restart local v22    # "nextTransitionTime":J
    .restart local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    goto :goto_1d2

    .line 420
    .end local v13    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .end local v15    # "initialDst":I
    .end local v22    # "nextTransitionTime":J
    .end local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    .restart local v1    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .restart local v3    # "nextTransitionTime":J
    .restart local v5    # "initialDst":I
    .restart local v6    # "initialRaw":I
    .local v9, "initialRule":Landroid/icu/util/TimeZoneRule;
    :cond_1cb
    move-object v13, v1

    move-wide/from16 v22, v3

    move v15, v5

    move-object/from16 v26, v9

    move v9, v6

    .line 451
    .end local v1    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .end local v3    # "nextTransitionTime":J
    .end local v5    # "initialDst":I
    .end local v6    # "initialRaw":I
    .local v9, "initialRaw":I
    .restart local v13    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .restart local v15    # "initialDst":I
    .restart local v22    # "nextTransitionTime":J
    .restart local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    :goto_1d2
    move-object v2, v14

    goto :goto_1db

    .line 416
    .end local v13    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .end local v14    # "tr":Landroid/icu/util/TimeZoneTransition;
    .end local v15    # "initialDst":I
    .end local v22    # "nextTransitionTime":J
    .end local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    .restart local v1    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .restart local v2    # "tr":Landroid/icu/util/TimeZoneTransition;
    .restart local v3    # "nextTransitionTime":J
    .restart local v5    # "initialDst":I
    .restart local v6    # "initialRaw":I
    .local v9, "initialRule":Landroid/icu/util/TimeZoneRule;
    :cond_1d4
    move-object v13, v1

    move-wide/from16 v22, v3

    move v15, v5

    move-object/from16 v26, v9

    move v9, v6

    .line 451
    .end local v1    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .end local v3    # "nextTransitionTime":J
    .end local v5    # "initialDst":I
    .end local v6    # "initialRaw":I
    .local v9, "initialRaw":I
    .restart local v13    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .restart local v15    # "initialDst":I
    .restart local v22    # "nextTransitionTime":J
    .restart local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    :goto_1db
    const/4 v1, 0x1

    aget-object v3, v13, v1

    if-nez v3, :cond_29c

    .line 453
    invoke-virtual {v0, v7, v8, v1}, Landroid/icu/util/BasicTimeZone;->getPreviousTransition(JZ)Landroid/icu/util/TimeZoneTransition;

    move-result-object v14

    .line 454
    .end local v2    # "tr":Landroid/icu/util/TimeZoneTransition;
    .restart local v14    # "tr":Landroid/icu/util/TimeZoneTransition;
    if-eqz v14, :cond_298

    .line 457
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v1

    if-nez v1, :cond_1fa

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v1

    if-nez v1, :cond_20e

    .line 458
    :cond_1fa
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v1

    if-eqz v1, :cond_295

    .line 459
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v1

    if-nez v1, :cond_292

    .line 461
    :cond_20e
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v1

    .line 462
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v3

    invoke-virtual {v3}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v3

    invoke-virtual {v3}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    .line 461
    invoke-static {v1, v2, v11}, Landroid/icu/impl/Grego;->timeToFields(J[I)[I

    move-result-object v11

    .line 464
    const/4 v1, 0x0

    aget v2, v11, v1

    const/4 v1, 0x1

    aget v3, v11, v1

    const/4 v4, 0x2

    aget v5, v11, v4

    invoke-static {v2, v3, v5}, Landroid/icu/impl/Grego;->getDayOfWeekInMonth(III)I

    move-result v10

    .line 466
    new-instance v2, Landroid/icu/util/DateTimeRule;

    aget v28, v11, v1

    const/4 v1, 0x3

    aget v30, v11, v1

    const/4 v1, 0x5

    aget v31, v11, v1

    const/16 v32, 0x0

    move-object/from16 v27, v2

    move/from16 v29, v10

    invoke-direct/range {v27 .. v32}, Landroid/icu/util/DateTimeRule;-><init>(IIIII)V

    move-object/from16 v19, v2

    .line 471
    new-instance v1, Landroid/icu/util/AnnualTimeZoneRule;

    .line 472
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneRule;->getName()Ljava/lang/String;

    move-result-object v16

    const/4 v2, 0x0

    aget-object v3, v13, v2

    .line 473
    invoke-virtual {v3}, Landroid/icu/util/AnnualTimeZoneRule;->getStartYear()I

    move-result v2

    const/4 v3, 0x1

    add-int/lit8 v20, v2, -0x1

    const v21, 0x7fffffff

    move/from16 v25, v15

    .end local v15    # "initialDst":I
    .local v25, "initialDst":I
    move-object v15, v1

    move/from16 v17, v9

    move/from16 v18, v25

    invoke-direct/range {v15 .. v21}, Landroid/icu/util/AnnualTimeZoneRule;-><init>(Ljava/lang/String;IILandroid/icu/util/DateTimeRule;II)V

    move-object v12, v1

    .line 477
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v4

    .line 478
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v5

    .line 477
    const/4 v6, 0x0

    move-object v1, v12

    move-wide/from16 v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/icu/util/AnnualTimeZoneRule;->getNextStart(JIIZ)Ljava/util/Date;

    move-result-object v1

    .line 479
    .local v1, "d":Ljava/util/Date;
    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    cmp-long v2, v2, v22

    if-lez v2, :cond_29a

    .line 481
    const/4 v2, 0x1

    aput-object v12, v13, v2

    goto :goto_29a

    .line 459
    .end local v1    # "d":Ljava/util/Date;
    .end local v25    # "initialDst":I
    .restart local v15    # "initialDst":I
    :cond_292
    move/from16 v25, v15

    .end local v15    # "initialDst":I
    .restart local v25    # "initialDst":I
    goto :goto_29a

    .line 458
    .end local v25    # "initialDst":I
    .restart local v15    # "initialDst":I
    :cond_295
    move/from16 v25, v15

    .end local v15    # "initialDst":I
    .restart local v25    # "initialDst":I
    goto :goto_29a

    .line 454
    .end local v25    # "initialDst":I
    .restart local v15    # "initialDst":I
    :cond_298
    move/from16 v25, v15

    .line 486
    .end local v15    # "initialDst":I
    .restart local v25    # "initialDst":I
    :cond_29a
    :goto_29a
    move-object v2, v14

    goto :goto_29e

    .line 451
    .end local v14    # "tr":Landroid/icu/util/TimeZoneTransition;
    .end local v25    # "initialDst":I
    .restart local v2    # "tr":Landroid/icu/util/TimeZoneTransition;
    .restart local v15    # "initialDst":I
    :cond_29c
    move/from16 v25, v15

    .line 486
    .end local v15    # "initialDst":I
    .restart local v25    # "initialDst":I
    :goto_29e
    const/4 v1, 0x1

    aget-object v3, v13, v1

    if-nez v3, :cond_2aa

    .line 488
    const/4 v1, 0x0

    move v6, v9

    move-object/from16 v14, v24

    move/from16 v5, v25

    .end local v13    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .local v1, "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    goto :goto_2cd

    .line 491
    .end local v1    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .restart local v13    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    :cond_2aa
    const/4 v1, 0x0

    aget-object v3, v13, v1

    invoke-virtual {v3}, Landroid/icu/util/AnnualTimeZoneRule;->getName()Ljava/lang/String;

    move-result-object v14

    .line 492
    .end local v24    # "initialName":Ljava/lang/String;
    .local v14, "initialName":Ljava/lang/String;
    aget-object v3, v13, v1

    invoke-virtual {v3}, Landroid/icu/util/AnnualTimeZoneRule;->getRawOffset()I

    move-result v6

    .line 493
    .end local v9    # "initialRaw":I
    .restart local v6    # "initialRaw":I
    aget-object v3, v13, v1

    invoke-virtual {v3}, Landroid/icu/util/AnnualTimeZoneRule;->getDSTSavings()I

    move-result v5

    move-object v1, v13

    .end local v25    # "initialDst":I
    .restart local v5    # "initialDst":I
    goto :goto_2cd

    .line 393
    .end local v10    # "weekInMonth":I
    .end local v11    # "dtfields":[I
    .end local v12    # "secondRule":Landroid/icu/util/AnnualTimeZoneRule;
    .end local v13    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .end local v19    # "dtr":Landroid/icu/util/DateTimeRule;
    .end local v22    # "nextTransitionTime":J
    .end local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    .restart local v1    # "annualRules":[Landroid/icu/util/AnnualTimeZoneRule;
    .restart local v3    # "nextTransitionTime":J
    .local v9, "initialRule":Landroid/icu/util/TimeZoneRule;
    :cond_2bf
    move-wide/from16 v22, v3

    move/from16 v25, v5

    move-object/from16 v26, v9

    move-object/from16 v24, v14

    move v9, v6

    .line 496
    .end local v3    # "nextTransitionTime":J
    .end local v5    # "initialDst":I
    .end local v6    # "initialRaw":I
    .end local v14    # "initialName":Ljava/lang/String;
    .local v9, "initialRaw":I
    .restart local v22    # "nextTransitionTime":J
    .restart local v24    # "initialName":Ljava/lang/String;
    .restart local v25    # "initialDst":I
    .restart local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    move v6, v9

    move-object/from16 v14, v24

    move/from16 v5, v25

    .end local v9    # "initialRaw":I
    .end local v24    # "initialName":Ljava/lang/String;
    .end local v25    # "initialDst":I
    .restart local v5    # "initialDst":I
    .restart local v6    # "initialRaw":I
    .restart local v14    # "initialName":Ljava/lang/String;
    :goto_2cd
    new-instance v3, Landroid/icu/util/InitialTimeZoneRule;

    invoke-direct {v3, v14, v6, v5}, Landroid/icu/util/InitialTimeZoneRule;-><init>(Ljava/lang/String;II)V

    .line 497
    .end local v5    # "initialDst":I
    .end local v6    # "initialRaw":I
    .end local v14    # "initialName":Ljava/lang/String;
    .end local v22    # "nextTransitionTime":J
    .end local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    .local v3, "initialRule":Landroid/icu/util/TimeZoneRule;
    move-object v5, v3

    const/4 v3, 0x1

    goto :goto_313

    .line 499
    .end local v3    # "initialRule":Landroid/icu/util/TimeZoneRule;
    .local v9, "initialRule":Landroid/icu/util/TimeZoneRule;
    :cond_2d5
    move-object/from16 v26, v9

    .end local v9    # "initialRule":Landroid/icu/util/TimeZoneRule;
    .restart local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    const/4 v3, 0x1

    invoke-virtual {v0, v7, v8, v3}, Landroid/icu/util/BasicTimeZone;->getPreviousTransition(JZ)Landroid/icu/util/TimeZoneTransition;

    move-result-object v2

    .line 500
    if-eqz v2, :cond_2fe

    .line 501
    new-instance v3, Landroid/icu/util/InitialTimeZoneRule;

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v4

    invoke-virtual {v4}, Landroid/icu/util/TimeZoneRule;->getName()Ljava/lang/String;

    move-result-object v4

    .line 502
    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v5

    invoke-virtual {v5}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v5

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v6

    invoke-virtual {v6}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v6

    invoke-direct {v3, v4, v5, v6}, Landroid/icu/util/InitialTimeZoneRule;-><init>(Ljava/lang/String;II)V

    move-object v5, v3

    const/4 v3, 0x1

    .end local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    .restart local v3    # "initialRule":Landroid/icu/util/TimeZoneRule;
    goto :goto_313

    .line 505
    .end local v3    # "initialRule":Landroid/icu/util/TimeZoneRule;
    .restart local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    :cond_2fe
    const/4 v3, 0x2

    new-array v4, v3, [I

    .line 506
    .local v4, "offsets":[I
    const/4 v3, 0x0

    invoke-virtual {v0, v7, v8, v3, v4}, Landroid/icu/util/BasicTimeZone;->getOffset(JZ[I)V

    .line 507
    new-instance v5, Landroid/icu/util/InitialTimeZoneRule;

    invoke-virtual/range {p0 .. p0}, Landroid/icu/util/BasicTimeZone;->getID()Ljava/lang/String;

    move-result-object v6

    aget v9, v4, v3

    const/4 v3, 0x1

    aget v10, v4, v3

    invoke-direct {v5, v6, v9, v10}, Landroid/icu/util/InitialTimeZoneRule;-><init>(Ljava/lang/String;II)V

    .line 511
    .end local v4    # "offsets":[I
    .end local v26    # "initialRule":Landroid/icu/util/TimeZoneRule;
    .local v5, "initialRule":Landroid/icu/util/TimeZoneRule;
    :goto_313
    const/4 v4, 0x0

    .line 512
    .local v4, "result":[Landroid/icu/util/TimeZoneRule;
    if-nez v1, :cond_31c

    .line 513
    new-array v3, v3, [Landroid/icu/util/TimeZoneRule;

    .line 514
    .end local v4    # "result":[Landroid/icu/util/TimeZoneRule;
    .local v3, "result":[Landroid/icu/util/TimeZoneRule;
    const/4 v6, 0x0

    aput-object v5, v3, v6

    goto :goto_32c

    .line 516
    .end local v3    # "result":[Landroid/icu/util/TimeZoneRule;
    .restart local v4    # "result":[Landroid/icu/util/TimeZoneRule;
    :cond_31c
    const/4 v6, 0x0

    const/4 v9, 0x3

    new-array v4, v9, [Landroid/icu/util/TimeZoneRule;

    .line 517
    aput-object v5, v4, v6

    .line 518
    aget-object v6, v1, v6

    aput-object v6, v4, v3

    .line 519
    aget-object v3, v1, v3

    const/4 v6, 0x2

    aput-object v3, v4, v6

    move-object v3, v4

    .line 522
    .end local v4    # "result":[Landroid/icu/util/TimeZoneRule;
    .restart local v3    # "result":[Landroid/icu/util/TimeZoneRule;
    :goto_32c
    return-object v3
.end method

.method public abstract greylist-max-o getTimeZoneRules()[Landroid/icu/util/TimeZoneRule;
.end method

.method public greylist-max-o getTimeZoneRules(J)[Landroid/icu/util/TimeZoneRule;
    .registers 36
    .param p1, "start"    # J

    .line 228
    move-object/from16 v0, p0

    move-wide/from16 v7, p1

    invoke-virtual/range {p0 .. p0}, Landroid/icu/util/BasicTimeZone;->getTimeZoneRules()[Landroid/icu/util/TimeZoneRule;

    move-result-object v9

    .line 229
    .local v9, "all":[Landroid/icu/util/TimeZoneRule;
    const/4 v10, 0x1

    invoke-virtual {v0, v7, v8, v10}, Landroid/icu/util/BasicTimeZone;->getPreviousTransition(JZ)Landroid/icu/util/TimeZoneTransition;

    move-result-object v11

    .line 230
    .local v11, "tzt":Landroid/icu/util/TimeZoneTransition;
    if-nez v11, :cond_10

    .line 232
    return-object v9

    .line 235
    :cond_10
    new-instance v1, Ljava/util/BitSet;

    array-length v2, v9

    invoke-direct {v1, v2}, Ljava/util/BitSet;-><init>(I)V

    move-object v12, v1

    .line 236
    .local v12, "isProcessed":Ljava/util/BitSet;
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    move-object v13, v1

    .line 239
    .local v13, "filteredRules":Ljava/util/List;, "Ljava/util/List<Landroid/icu/util/TimeZoneRule;>;"
    new-instance v1, Landroid/icu/util/InitialTimeZoneRule;

    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneRule;->getName()Ljava/lang/String;

    move-result-object v2

    .line 240
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v3

    invoke-virtual {v3}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v3

    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v4

    invoke-virtual {v4}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v4

    invoke-direct {v1, v2, v3, v4}, Landroid/icu/util/InitialTimeZoneRule;-><init>(Ljava/lang/String;II)V

    move-object v14, v1

    .line 241
    .local v14, "initial":Landroid/icu/util/TimeZoneRule;
    invoke-interface {v13, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 242
    const/4 v15, 0x0

    invoke-virtual {v12, v15}, Ljava/util/BitSet;->set(I)V

    .line 245
    const/4 v1, 0x1

    move v6, v1

    .local v6, "i":I
    :goto_44
    array-length v1, v9

    if-ge v6, v1, :cond_65

    .line 246
    aget-object v1, v9, v6

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v4

    .line 247
    invoke-virtual {v14}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v5

    .line 246
    const/16 v16, 0x0

    move-wide/from16 v2, p1

    move v10, v6

    .end local v6    # "i":I
    .local v10, "i":I
    move/from16 v6, v16

    invoke-virtual/range {v1 .. v6}, Landroid/icu/util/TimeZoneRule;->getNextStart(JIIZ)Ljava/util/Date;

    move-result-object v1

    .line 248
    .local v1, "d":Ljava/util/Date;
    if-nez v1, :cond_61

    .line 249
    invoke-virtual {v12, v10}, Ljava/util/BitSet;->set(I)V

    .line 245
    .end local v1    # "d":Ljava/util/Date;
    :cond_61
    add-int/lit8 v6, v10, 0x1

    const/4 v10, 0x1

    .end local v10    # "i":I
    .restart local v6    # "i":I
    goto :goto_44

    :cond_65
    move v10, v6

    .line 253
    .end local v6    # "i":I
    move-wide/from16 v1, p1

    .line 254
    .local v1, "time":J
    const/4 v3, 0x0

    .local v3, "bFinalStd":Z
    const/4 v4, 0x0

    .line 255
    .local v4, "bFinalDst":Z
    :goto_6a
    if-eqz v3, :cond_6e

    if-nez v4, :cond_75

    .line 256
    :cond_6e
    invoke-virtual {v0, v1, v2, v15}, Landroid/icu/util/BasicTimeZone;->getNextTransition(JZ)Landroid/icu/util/TimeZoneTransition;

    move-result-object v11

    .line 257
    if-nez v11, :cond_82

    .line 258
    nop

    .line 355
    :cond_75
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [Landroid/icu/util/TimeZoneRule;

    invoke-interface {v13, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Landroid/icu/util/TimeZoneRule;

    .line 356
    .local v5, "rules":[Landroid/icu/util/TimeZoneRule;
    return-object v5

    .line 260
    .end local v5    # "rules":[Landroid/icu/util/TimeZoneRule;
    :cond_82
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v1

    .line 262
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v5

    .line 263
    .local v5, "toRule":Landroid/icu/util/TimeZoneRule;
    const/4 v6, 0x1

    .line 264
    .local v6, "ruleIdx":I
    :goto_8b
    array-length v10, v9

    if-ge v6, v10, :cond_9a

    .line 265
    aget-object v10, v9, v6

    invoke-virtual {v10, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_97

    .line 266
    goto :goto_9a

    .line 264
    :cond_97
    add-int/lit8 v6, v6, 0x1

    goto :goto_8b

    .line 269
    :cond_9a
    :goto_9a
    array-length v10, v9

    if-ge v6, v10, :cond_1f2

    .line 272
    invoke-virtual {v12, v6}, Ljava/util/BitSet;->get(I)Z

    move-result v10

    if-eqz v10, :cond_a4

    .line 273
    goto :goto_6a

    .line 275
    :cond_a4
    instance-of v10, v5, Landroid/icu/util/TimeArrayTimeZoneRule;

    if-eqz v10, :cond_170

    .line 276
    move-object v10, v5

    check-cast v10, Landroid/icu/util/TimeArrayTimeZoneRule;

    .line 279
    .local v10, "tar":Landroid/icu/util/TimeArrayTimeZoneRule;
    move-wide/from16 v18, p1

    move-wide/from16 v31, v1

    move-wide/from16 v1, v18

    move-wide/from16 v18, v31

    .line 281
    .local v1, "t":J
    .local v18, "time":J
    :goto_b3
    invoke-virtual {v0, v1, v2, v15}, Landroid/icu/util/BasicTimeZone;->getNextTransition(JZ)Landroid/icu/util/TimeZoneTransition;

    move-result-object v11

    .line 282
    if-nez v11, :cond_ba

    .line 283
    goto :goto_c5

    .line 285
    :cond_ba
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v15

    invoke-virtual {v15, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_164

    .line 286
    nop

    .line 290
    :goto_c5
    if-eqz v11, :cond_15c

    .line 292
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v15

    invoke-virtual {v15}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v15

    .line 293
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v0

    .line 292
    invoke-virtual {v10, v15, v0}, Landroid/icu/util/TimeArrayTimeZoneRule;->getFirstStart(II)Ljava/util/Date;

    move-result-object v0

    .line 294
    .local v0, "firstStart":Ljava/util/Date;
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v20

    cmp-long v15, v20, v7

    if-lez v15, :cond_eb

    .line 296
    invoke-interface {v13, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v17, v3

    const/4 v0, 0x1

    goto/16 :goto_15f

    .line 299
    :cond_eb
    invoke-virtual {v10}, Landroid/icu/util/TimeArrayTimeZoneRule;->getStartTimes()[J

    move-result-object v15

    .line 300
    .local v15, "times":[J
    move-object/from16 v20, v0

    .end local v0    # "firstStart":Ljava/util/Date;
    .local v20, "firstStart":Ljava/util/Date;
    invoke-virtual {v10}, Landroid/icu/util/TimeArrayTimeZoneRule;->getTimeType()I

    move-result v0

    .line 302
    .local v0, "timeType":I
    const/16 v21, 0x0

    move-wide/from16 v31, v1

    move/from16 v1, v21

    move-wide/from16 v21, v31

    .local v1, "idx":I
    .local v21, "t":J
    :goto_fd
    array-length v2, v15

    if-ge v1, v2, :cond_12c

    .line 303
    aget-wide v21, v15, v1

    .line 304
    const/4 v2, 0x1

    if-ne v0, v2, :cond_113

    .line 305
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v2

    move/from16 v17, v3

    .end local v3    # "bFinalStd":Z
    .local v17, "bFinalStd":Z
    int-to-long v2, v2

    sub-long v21, v21, v2

    goto :goto_115

    .line 304
    .end local v17    # "bFinalStd":Z
    .restart local v3    # "bFinalStd":Z
    :cond_113
    move/from16 v17, v3

    .line 307
    .end local v3    # "bFinalStd":Z
    .restart local v17    # "bFinalStd":Z
    :goto_115
    if-nez v0, :cond_122

    .line 308
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v2

    int-to-long v2, v2

    sub-long v21, v21, v2

    .line 310
    :cond_122
    cmp-long v2, v21, v7

    if-lez v2, :cond_127

    .line 311
    goto :goto_12e

    .line 302
    :cond_127
    add-int/lit8 v1, v1, 0x1

    move/from16 v3, v17

    goto :goto_fd

    .end local v17    # "bFinalStd":Z
    .restart local v3    # "bFinalStd":Z
    :cond_12c
    move/from16 v17, v3

    .line 314
    .end local v3    # "bFinalStd":Z
    .restart local v17    # "bFinalStd":Z
    :goto_12e
    array-length v2, v15

    sub-int/2addr v2, v1

    .line 315
    .local v2, "asize":I
    if-lez v2, :cond_158

    .line 316
    new-array v3, v2, [J

    .line 317
    .local v3, "newtimes":[J
    move/from16 v30, v0

    const/4 v0, 0x0

    .end local v0    # "timeType":I
    .local v30, "timeType":I
    invoke-static {v15, v1, v3, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 318
    new-instance v0, Landroid/icu/util/TimeArrayTimeZoneRule;

    .line 319
    invoke-virtual {v10}, Landroid/icu/util/TimeArrayTimeZoneRule;->getName()Ljava/lang/String;

    move-result-object v25

    invoke-virtual {v10}, Landroid/icu/util/TimeArrayTimeZoneRule;->getRawOffset()I

    move-result v26

    invoke-virtual {v10}, Landroid/icu/util/TimeArrayTimeZoneRule;->getDSTSavings()I

    move-result v27

    .line 320
    invoke-virtual {v10}, Landroid/icu/util/TimeArrayTimeZoneRule;->getTimeType()I

    move-result v29

    move-object/from16 v24, v0

    move-object/from16 v28, v3

    invoke-direct/range {v24 .. v29}, Landroid/icu/util/TimeArrayTimeZoneRule;-><init>(Ljava/lang/String;II[JI)V

    .line 321
    .local v0, "newtar":Landroid/icu/util/TimeArrayTimeZoneRule;
    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    goto :goto_15f

    .line 315
    .end local v3    # "newtimes":[J
    .end local v30    # "timeType":I
    .local v0, "timeType":I
    :cond_158
    move/from16 v30, v0

    .end local v0    # "timeType":I
    .restart local v30    # "timeType":I
    const/4 v0, 0x1

    goto :goto_15f

    .line 290
    .end local v2    # "asize":I
    .end local v15    # "times":[J
    .end local v17    # "bFinalStd":Z
    .end local v20    # "firstStart":Ljava/util/Date;
    .end local v21    # "t":J
    .end local v30    # "timeType":I
    .local v1, "t":J
    .local v3, "bFinalStd":Z
    :cond_15c
    move/from16 v17, v3

    const/4 v0, 0x1

    .line 325
    .end local v1    # "t":J
    .end local v3    # "bFinalStd":Z
    .end local v10    # "tar":Landroid/icu/util/TimeArrayTimeZoneRule;
    .restart local v17    # "bFinalStd":Z
    :goto_15f
    move/from16 v3, v17

    const/4 v1, 0x0

    goto/16 :goto_1e8

    .line 288
    .end local v17    # "bFinalStd":Z
    .restart local v1    # "t":J
    .restart local v3    # "bFinalStd":Z
    .restart local v10    # "tar":Landroid/icu/util/TimeArrayTimeZoneRule;
    :cond_164
    move/from16 v17, v3

    const/4 v0, 0x1

    .end local v3    # "bFinalStd":Z
    .restart local v17    # "bFinalStd":Z
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v1

    move-object/from16 v0, p0

    const/4 v15, 0x0

    goto/16 :goto_b3

    .line 325
    .end local v10    # "tar":Landroid/icu/util/TimeArrayTimeZoneRule;
    .end local v17    # "bFinalStd":Z
    .end local v18    # "time":J
    .local v1, "time":J
    .restart local v3    # "bFinalStd":Z
    :cond_170
    move-wide/from16 v18, v1

    move/from16 v17, v3

    const/4 v0, 0x1

    .end local v1    # "time":J
    .end local v3    # "bFinalStd":Z
    .restart local v17    # "bFinalStd":Z
    .restart local v18    # "time":J
    instance-of v1, v5, Landroid/icu/util/AnnualTimeZoneRule;

    if-eqz v1, :cond_1e5

    .line 326
    move-object v1, v5

    check-cast v1, Landroid/icu/util/AnnualTimeZoneRule;

    .line 327
    .local v1, "ar":Landroid/icu/util/AnnualTimeZoneRule;
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v2

    invoke-virtual {v2}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v2

    .line 328
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v3

    invoke-virtual {v3}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v3

    .line 327
    invoke-virtual {v1, v2, v3}, Landroid/icu/util/AnnualTimeZoneRule;->getFirstStart(II)Ljava/util/Date;

    move-result-object v2

    .line 329
    .local v2, "firstStart":Ljava/util/Date;
    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v20

    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v22

    cmp-long v3, v20, v22

    if-nez v3, :cond_1a2

    .line 331
    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v10, v1

    const/4 v1, 0x0

    goto :goto_1ce

    .line 334
    :cond_1a2
    const/4 v3, 0x6

    new-array v3, v3, [I

    .line 335
    .local v3, "dfields":[I
    move-object v10, v1

    .end local v1    # "ar":Landroid/icu/util/AnnualTimeZoneRule;
    .local v10, "ar":Landroid/icu/util/AnnualTimeZoneRule;
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v0

    invoke-static {v0, v1, v3}, Landroid/icu/impl/Grego;->timeToFields(J[I)[I

    .line 337
    new-instance v0, Landroid/icu/util/AnnualTimeZoneRule;

    invoke-virtual {v10}, Landroid/icu/util/AnnualTimeZoneRule;->getName()Ljava/lang/String;

    move-result-object v25

    .line 338
    invoke-virtual {v10}, Landroid/icu/util/AnnualTimeZoneRule;->getRawOffset()I

    move-result v26

    invoke-virtual {v10}, Landroid/icu/util/AnnualTimeZoneRule;->getDSTSavings()I

    move-result v27

    .line 339
    invoke-virtual {v10}, Landroid/icu/util/AnnualTimeZoneRule;->getRule()Landroid/icu/util/DateTimeRule;

    move-result-object v28

    const/4 v1, 0x0

    aget v29, v3, v1

    invoke-virtual {v10}, Landroid/icu/util/AnnualTimeZoneRule;->getEndYear()I

    move-result v30

    move-object/from16 v24, v0

    invoke-direct/range {v24 .. v30}, Landroid/icu/util/AnnualTimeZoneRule;-><init>(Ljava/lang/String;IILandroid/icu/util/DateTimeRule;II)V

    .line 340
    .local v0, "newar":Landroid/icu/util/AnnualTimeZoneRule;
    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 343
    .end local v0    # "newar":Landroid/icu/util/AnnualTimeZoneRule;
    .end local v3    # "dfields":[I
    :goto_1ce
    invoke-virtual {v10}, Landroid/icu/util/AnnualTimeZoneRule;->getEndYear()I

    move-result v0

    const v3, 0x7fffffff

    if-ne v0, v3, :cond_1e6

    .line 346
    invoke-virtual {v10}, Landroid/icu/util/AnnualTimeZoneRule;->getDSTSavings()I

    move-result v0

    if-nez v0, :cond_1e0

    .line 347
    const/4 v0, 0x1

    move v3, v0

    .end local v17    # "bFinalStd":Z
    .local v0, "bFinalStd":Z
    goto :goto_1e8

    .line 349
    .end local v0    # "bFinalStd":Z
    .restart local v17    # "bFinalStd":Z
    :cond_1e0
    const/4 v0, 0x1

    move v4, v0

    move/from16 v3, v17

    .end local v4    # "bFinalDst":Z
    .local v0, "bFinalDst":Z
    goto :goto_1e8

    .line 325
    .end local v0    # "bFinalDst":Z
    .end local v2    # "firstStart":Ljava/util/Date;
    .end local v10    # "ar":Landroid/icu/util/AnnualTimeZoneRule;
    .restart local v4    # "bFinalDst":Z
    :cond_1e5
    const/4 v1, 0x0

    .line 353
    :cond_1e6
    move/from16 v3, v17

    .end local v17    # "bFinalStd":Z
    .local v3, "bFinalStd":Z
    :goto_1e8
    invoke-virtual {v12, v6}, Ljava/util/BitSet;->set(I)V

    .line 354
    .end local v5    # "toRule":Landroid/icu/util/TimeZoneRule;
    .end local v6    # "ruleIdx":I
    move-object/from16 v0, p0

    move v15, v1

    move-wide/from16 v1, v18

    goto/16 :goto_6a

    .line 270
    .end local v18    # "time":J
    .local v1, "time":J
    .restart local v5    # "toRule":Landroid/icu/util/TimeZoneRule;
    .restart local v6    # "ruleIdx":I
    :cond_1f2
    move-wide/from16 v18, v1

    .end local v1    # "time":J
    .restart local v18    # "time":J
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The rule was not found"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist-max-o hasEquivalentTransitions(Landroid/icu/util/TimeZone;JJ)Z
    .registers 13
    .param p1, "tz"    # Landroid/icu/util/TimeZone;
    .param p2, "start"    # J
    .param p4, "end"    # J

    .line 79
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v6}, Landroid/icu/util/BasicTimeZone;->hasEquivalentTransitions(Landroid/icu/util/TimeZone;JJZ)Z

    move-result v0

    return v0
.end method

.method public greylist-max-o hasEquivalentTransitions(Landroid/icu/util/TimeZone;JJZ)Z
    .registers 25
    .param p1, "tz"    # Landroid/icu/util/TimeZone;
    .param p2, "start"    # J
    .param p4, "end"    # J
    .param p6, "ignoreDstAmount"    # Z

    .line 103
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    const/4 v4, 0x1

    if-ne v0, v1, :cond_a

    .line 104
    return v4

    .line 107
    :cond_a
    instance-of v5, v1, Landroid/icu/util/BasicTimeZone;

    const/4 v6, 0x0

    if-nez v5, :cond_10

    .line 108
    return v6

    .line 112
    :cond_10
    const/4 v5, 0x2

    new-array v7, v5, [I

    .line 113
    .local v7, "offsets1":[I
    new-array v5, v5, [I

    .line 115
    .local v5, "offsets2":[I
    invoke-virtual {v0, v2, v3, v6, v7}, Landroid/icu/util/BasicTimeZone;->getOffset(JZ[I)V

    .line 116
    invoke-virtual {v1, v2, v3, v6, v5}, Landroid/icu/util/TimeZone;->getOffset(JZ[I)V

    .line 118
    if-eqz p6, :cond_3a

    .line 119
    aget v8, v7, v6

    aget v9, v7, v4

    add-int/2addr v8, v9

    aget v9, v5, v6

    aget v10, v5, v4

    add-int/2addr v9, v10

    if-ne v8, v9, :cond_39

    aget v8, v7, v4

    if-eqz v8, :cond_31

    aget v8, v5, v4

    if-eqz v8, :cond_39

    :cond_31
    aget v8, v7, v4

    if-nez v8, :cond_48

    aget v8, v5, v4

    if-eqz v8, :cond_48

    .line 122
    :cond_39
    return v6

    .line 125
    :cond_3a
    aget v8, v7, v6

    aget v9, v5, v6

    if-ne v8, v9, :cond_19e

    aget v8, v7, v4

    aget v9, v5, v4

    if-eq v8, v9, :cond_48

    goto/16 :goto_19e

    .line 131
    :cond_48
    move-wide/from16 v8, p2

    .line 133
    .local v8, "time":J
    :goto_4a
    invoke-virtual {v0, v8, v9, v6}, Landroid/icu/util/BasicTimeZone;->getNextTransition(JZ)Landroid/icu/util/TimeZoneTransition;

    move-result-object v10

    .line 134
    .local v10, "tr1":Landroid/icu/util/TimeZoneTransition;
    move-object v11, v1

    check-cast v11, Landroid/icu/util/BasicTimeZone;

    invoke-virtual {v11, v8, v9, v6}, Landroid/icu/util/BasicTimeZone;->getNextTransition(JZ)Landroid/icu/util/TimeZoneTransition;

    move-result-object v11

    .line 136
    .local v11, "tr2":Landroid/icu/util/TimeZoneTransition;
    if-eqz p6, :cond_f0

    .line 139
    :goto_57
    if-eqz v10, :cond_a2

    .line 140
    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v12

    cmp-long v12, v12, p4

    if-gtz v12, :cond_a2

    .line 141
    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v12

    invoke-virtual {v12}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v12

    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v13

    invoke-virtual {v13}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v13

    add-int/2addr v12, v13

    .line 142
    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v13

    invoke-virtual {v13}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v13

    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v14

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v14

    add-int/2addr v13, v14

    if-ne v12, v13, :cond_a2

    .line 143
    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v12

    invoke-virtual {v12}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v12

    if-eqz v12, :cond_a2

    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v12

    invoke-virtual {v12}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v12

    if-eqz v12, :cond_a2

    .line 144
    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v12

    invoke-virtual {v0, v12, v13, v6}, Landroid/icu/util/BasicTimeZone;->getNextTransition(JZ)Landroid/icu/util/TimeZoneTransition;

    move-result-object v10

    goto :goto_57

    .line 150
    :cond_a2
    :goto_a2
    if-eqz v11, :cond_f0

    .line 151
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v12

    cmp-long v12, v12, p4

    if-gtz v12, :cond_f0

    .line 152
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v12

    invoke-virtual {v12}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v12

    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v13

    invoke-virtual {v13}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v13

    add-int/2addr v12, v13

    .line 153
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v13

    invoke-virtual {v13}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v13

    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v14

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v14

    add-int/2addr v13, v14

    if-ne v12, v13, :cond_f0

    .line 154
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getFrom()Landroid/icu/util/TimeZoneRule;

    move-result-object v12

    invoke-virtual {v12}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v12

    if-eqz v12, :cond_f0

    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v12

    invoke-virtual {v12}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v12

    if-eqz v12, :cond_f0

    .line 155
    move-object v12, v1

    check-cast v12, Landroid/icu/util/BasicTimeZone;

    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14, v6}, Landroid/icu/util/BasicTimeZone;->getNextTransition(JZ)Landroid/icu/util/TimeZoneTransition;

    move-result-object v11

    goto :goto_a2

    .line 162
    :cond_f0
    const/4 v12, 0x0

    .line 163
    .local v12, "inRange1":Z
    const/4 v13, 0x0

    .line 164
    .local v13, "inRange2":Z
    if-eqz v10, :cond_fd

    .line 165
    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v14

    cmp-long v14, v14, p4

    if-gtz v14, :cond_fd

    .line 166
    const/4 v12, 0x1

    .line 169
    :cond_fd
    if-eqz v11, :cond_108

    .line 170
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v14

    cmp-long v14, v14, p4

    if-gtz v14, :cond_108

    .line 171
    const/4 v13, 0x1

    .line 174
    :cond_108
    if-nez v12, :cond_10e

    if-nez v13, :cond_10e

    .line 176
    nop

    .line 199
    .end local v10    # "tr1":Landroid/icu/util/TimeZoneTransition;
    .end local v11    # "tr2":Landroid/icu/util/TimeZoneTransition;
    .end local v12    # "inRange1":Z
    .end local v13    # "inRange2":Z
    return v4

    .line 178
    .restart local v10    # "tr1":Landroid/icu/util/TimeZoneTransition;
    .restart local v11    # "tr2":Landroid/icu/util/TimeZoneTransition;
    .restart local v12    # "inRange1":Z
    .restart local v13    # "inRange2":Z
    :cond_10e
    if-eqz v12, :cond_19d

    if-nez v13, :cond_114

    goto/16 :goto_19d

    .line 181
    :cond_114
    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v14

    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v16

    cmp-long v14, v14, v16

    if-eqz v14, :cond_121

    .line 182
    return v6

    .line 184
    :cond_121
    if-eqz p6, :cond_171

    .line 185
    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v14

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v14

    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v15

    invoke-virtual {v15}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v15

    add-int/2addr v14, v15

    .line 186
    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v15

    invoke-virtual {v15}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v15

    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v16

    add-int v15, v15, v16

    if-ne v14, v15, :cond_170

    .line 187
    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v14

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v14

    if-eqz v14, :cond_15c

    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v14

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v14

    if-eqz v14, :cond_170

    .line 188
    :cond_15c
    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v14

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v14

    if-nez v14, :cond_196

    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v14

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v14

    if-eqz v14, :cond_196

    .line 189
    :cond_170
    return v6

    .line 192
    :cond_171
    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v14

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v14

    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v15

    invoke-virtual {v15}, Landroid/icu/util/TimeZoneRule;->getRawOffset()I

    move-result v15

    if-ne v14, v15, :cond_19c

    .line 193
    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v14

    invoke-virtual {v14}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v14

    invoke-virtual {v11}, Landroid/icu/util/TimeZoneTransition;->getTo()Landroid/icu/util/TimeZoneRule;

    move-result-object v15

    invoke-virtual {v15}, Landroid/icu/util/TimeZoneRule;->getDSTSavings()I

    move-result v15

    if-eq v14, v15, :cond_196

    goto :goto_19c

    .line 197
    :cond_196
    invoke-virtual {v10}, Landroid/icu/util/TimeZoneTransition;->getTime()J

    move-result-wide v8

    .line 198
    .end local v10    # "tr1":Landroid/icu/util/TimeZoneTransition;
    .end local v11    # "tr2":Landroid/icu/util/TimeZoneTransition;
    .end local v12    # "inRange1":Z
    .end local v13    # "inRange2":Z
    goto/16 :goto_4a

    .line 194
    .restart local v10    # "tr1":Landroid/icu/util/TimeZoneTransition;
    .restart local v11    # "tr2":Landroid/icu/util/TimeZoneTransition;
    .restart local v12    # "inRange1":Z
    .restart local v13    # "inRange2":Z
    :cond_19c
    :goto_19c
    return v6

    .line 179
    :cond_19d
    :goto_19d
    return v6

    .line 126
    .end local v8    # "time":J
    .end local v10    # "tr1":Landroid/icu/util/TimeZoneTransition;
    .end local v11    # "tr2":Landroid/icu/util/TimeZoneTransition;
    .end local v12    # "inRange1":Z
    .end local v13    # "inRange2":Z
    :cond_19e
    :goto_19e
    return v6
.end method
