.class Landroid/icu/util/IslamicCalendar$IslamicAlgorithm;
.super Ljava/lang/Object;
.source "IslamicCalendar.java"

# interfaces
.implements Landroid/icu/util/IslamicCalendar$Algorithm;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/icu/util/IslamicCalendar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IslamicAlgorithm"
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 367
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/icu/util/IslamicCalendar$IslamicAlgorithm-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/icu/util/IslamicCalendar$IslamicAlgorithm;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist compute(JJLjava/util/function/IntConsumer;Ljava/util/function/IntConsumer;Ljava/util/function/IntConsumer;Ljava/util/function/IntConsumer;)V
    .registers 24
    .param p1, "julianDays"    # J
    .param p3, "current"    # J
    .param p5, "yearConsumer"    # Ljava/util/function/IntConsumer;
    .param p6, "monthConsumer"    # Ljava/util/function/IntConsumer;
    .param p7, "dayOfMonthConsumer"    # Ljava/util/function/IntConsumer;
    .param p8, "dayOfYearConsumer"    # Ljava/util/function/IntConsumer;

    .line 396
    move-object v0, p0

    invoke-virtual {p0}, Landroid/icu/util/IslamicCalendar$IslamicAlgorithm;->epoch()J

    move-result-wide v1

    sub-long v1, p1, v1

    .line 398
    .local v1, "days":J
    long-to-double v3, v1

    const-wide v5, 0x403d87d4abcb41d5L    # 29.530588853

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 399
    .local v3, "month":I
    int-to-double v7, v3

    mul-double/2addr v7, v5

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v7, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-long v4, v4

    .line 400
    .local v4, "monthStart":J
    sub-long v6, v1, v4

    const-wide/16 v8, 0x19

    cmp-long v6, v6, v8

    if-ltz v6, :cond_31

    invoke-static/range {p3 .. p4}, Landroid/icu/util/IslamicCalendar;->moonAge(J)D

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmpl-double v6, v6, v8

    if-lez v6, :cond_31

    .line 402
    add-int/lit8 v3, v3, 0x1

    .line 406
    :cond_31
    :goto_31
    int-to-long v6, v3

    invoke-static {v6, v7}, Landroid/icu/util/IslamicCalendar;->-$$Nest$smtrueMonthStart(J)J

    move-result-wide v6

    move-wide v4, v6

    cmp-long v6, v6, v1

    if-lez v6, :cond_3e

    .line 408
    add-int/lit8 v3, v3, -0x1

    goto :goto_31

    .line 410
    :cond_3e
    if-ltz v3, :cond_45

    div-int/lit8 v6, v3, 0xc

    add-int/lit8 v6, v6, 0x1

    goto :goto_49

    :cond_45
    add-int/lit8 v6, v3, 0x1

    div-int/lit8 v6, v6, 0xc

    .line 411
    .local v6, "year":I
    :goto_49
    rem-int/lit8 v7, v3, 0xc

    add-int/lit8 v7, v7, 0xc

    rem-int/lit8 v7, v7, 0xc

    .line 412
    .end local v3    # "month":I
    .local v7, "month":I
    move-object/from16 v3, p5

    invoke-interface {v3, v6}, Ljava/util/function/IntConsumer;->accept(I)V

    .line 413
    move-object/from16 v8, p6

    invoke-interface {v8, v7}, Ljava/util/function/IntConsumer;->accept(I)V

    .line 414
    invoke-virtual {p0, v6, v7}, Landroid/icu/util/IslamicCalendar$IslamicAlgorithm;->monthStart(II)J

    move-result-wide v9

    sub-long v9, v1, v9

    long-to-int v9, v9

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v10, p7

    invoke-interface {v10, v9}, Ljava/util/function/IntConsumer;->accept(I)V

    .line 415
    invoke-virtual {p0, v6}, Landroid/icu/util/IslamicCalendar$IslamicAlgorithm;->yearStart(I)J

    move-result-wide v11

    sub-long v11, v1, v11

    const-wide/16 v13, 0x1

    add-long/2addr v11, v13

    long-to-int v9, v11

    move-object/from16 v11, p8

    invoke-interface {v11, v9}, Ljava/util/function/IntConsumer;->accept(I)V

    .line 416
    return-void
.end method

.method public blacklist epoch()J
    .registers 3

    .line 375
    const-wide/32 v0, 0x1dbb18

    return-wide v0
.end method

.method public blacklist getType()Landroid/icu/util/IslamicCalendar$CalculationType;
    .registers 2

    .line 372
    sget-object v0, Landroid/icu/util/IslamicCalendar$CalculationType;->ISLAMIC:Landroid/icu/util/IslamicCalendar$CalculationType;

    return-object v0
.end method

.method public blacklist isCivil()Z
    .registers 2

    .line 369
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist monthLength(II)I
    .registers 7
    .param p1, "year"    # I
    .param p2, "month"    # I

    .line 386
    add-int/lit8 v0, p1, -0x1

    mul-int/lit8 v0, v0, 0xc

    add-int/2addr p2, v0

    .line 387
    add-int/lit8 v0, p2, 0x1

    int-to-long v0, v0

    invoke-static {v0, v1}, Landroid/icu/util/IslamicCalendar;->-$$Nest$smtrueMonthStart(J)J

    move-result-wide v0

    int-to-long v2, p2

    invoke-static {v2, v3}, Landroid/icu/util/IslamicCalendar;->-$$Nest$smtrueMonthStart(J)J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public blacklist monthStart(II)J
    .registers 5
    .param p1, "year"    # I
    .param p2, "month"    # I

    .line 383
    div-int/lit8 v0, p2, 0xc

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    mul-int/lit8 v0, v0, 0xc

    rem-int/lit8 v1, p2, 0xc

    add-int/2addr v0, v1

    int-to-long v0, v0

    invoke-static {v0, v1}, Landroid/icu/util/IslamicCalendar;->-$$Nest$smtrueMonthStart(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist yearLength(I)I
    .registers 7
    .param p1, "year"    # I

    .line 390
    add-int/lit8 v0, p1, -0x1

    mul-int/lit8 v0, v0, 0xc

    .line 391
    .local v0, "month":I
    add-int/lit8 v1, v0, 0xc

    int-to-long v1, v1

    invoke-static {v1, v2}, Landroid/icu/util/IslamicCalendar;->-$$Nest$smtrueMonthStart(J)J

    move-result-wide v1

    int-to-long v3, v0

    invoke-static {v3, v4}, Landroid/icu/util/IslamicCalendar;->-$$Nest$smtrueMonthStart(J)J

    move-result-wide v3

    sub-long/2addr v1, v3

    long-to-int v1, v1

    return v1
.end method

.method public blacklist yearStart(I)J
    .registers 4
    .param p1, "year"    # I

    .line 378
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/icu/util/IslamicCalendar$IslamicAlgorithm;->monthStart(II)J

    move-result-wide v0

    return-wide v0
.end method
