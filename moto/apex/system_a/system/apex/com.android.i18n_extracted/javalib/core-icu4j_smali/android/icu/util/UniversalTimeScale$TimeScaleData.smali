.class final Landroid/icu/util/UniversalTimeScale$TimeScaleData;
.super Ljava/lang/Object;
.source "UniversalTimeScale.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/icu/util/UniversalTimeScale;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TimeScaleData"
.end annotation


# instance fields
.field greylist-max-o epochOffset:J

.field greylist-max-o epochOffsetM1:J

.field greylist-max-o epochOffsetP1:J

.field greylist-max-o fromMax:J

.field greylist-max-o fromMin:J

.field greylist-max-o maxRound:J

.field greylist-max-o minRound:J

.field greylist-max-o toMax:J

.field greylist-max-o toMin:J

.field greylist-max-o units:J

.field greylist-max-o unitsRound:J


# direct methods
.method constructor greylist-max-o <init>(JJJJJJ)V
    .registers 24
    .param p1, "theUnits"    # J
    .param p3, "theEpochOffset"    # J
    .param p5, "theToMin"    # J
    .param p7, "theToMax"    # J
    .param p9, "theFromMin"    # J
    .param p11, "theFromMax"    # J

    .line 269
    move-object v0, p0

    move-wide v1, p1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 270
    iput-wide v1, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->units:J

    .line 271
    const-wide/16 v3, 0x2

    div-long v3, v1, v3

    iput-wide v3, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->unitsRound:J

    .line 273
    const-wide/high16 v3, -0x8000000000000000L

    iget-wide v5, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->unitsRound:J

    add-long/2addr v5, v3

    iput-wide v5, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->minRound:J

    .line 274
    const-wide v3, 0x7fffffffffffffffL

    iget-wide v5, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->unitsRound:J

    sub-long/2addr v3, v5

    iput-wide v3, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->maxRound:J

    .line 276
    div-long v3, p3, v1

    iput-wide v3, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->epochOffset:J

    .line 278
    const-wide/16 v3, 0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_2f

    .line 279
    iget-wide v3, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->epochOffset:J

    iput-wide v3, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->epochOffsetM1:J

    iput-wide v3, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->epochOffsetP1:J

    goto :goto_39

    .line 281
    :cond_2f
    iget-wide v5, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->epochOffset:J

    add-long/2addr v5, v3

    iput-wide v5, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->epochOffsetP1:J

    .line 282
    iget-wide v5, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->epochOffset:J

    sub-long/2addr v5, v3

    iput-wide v5, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->epochOffsetM1:J

    .line 285
    :goto_39
    move-wide/from16 v3, p5

    iput-wide v3, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->toMin:J

    .line 286
    move-wide/from16 v5, p7

    iput-wide v5, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->toMax:J

    .line 288
    move-wide/from16 v7, p9

    iput-wide v7, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->fromMin:J

    .line 289
    move-wide/from16 v9, p11

    iput-wide v9, v0, Landroid/icu/util/UniversalTimeScale$TimeScaleData;->fromMax:J

    .line 290
    return-void
.end method
