.class public final Landroid/ranging/RangingMeasurement$Builder;
.super Ljava/lang/Object;
.source "RangingMeasurement.java"


# instance fields
.field private mConfidence:I

.field private mError:D

.field private mMeasurement:D

.field private mRawConfidence:D


# direct methods
.method static bridge synthetic -$$Nest$fgetmConfidence(Landroid/ranging/RangingMeasurement$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/RangingMeasurement$Builder;->mConfidence:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmError(Landroid/ranging/RangingMeasurement$Builder;)D
    .registers 3

    .line 0
    iget-wide v0, p0, Landroid/ranging/RangingMeasurement$Builder;->mError:D

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmMeasurement(Landroid/ranging/RangingMeasurement$Builder;)D
    .registers 3

    .line 0
    iget-wide v0, p0, Landroid/ranging/RangingMeasurement$Builder;->mMeasurement:D

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmRawConfidence(Landroid/ranging/RangingMeasurement$Builder;)D
    .registers 3

    .line 0
    iget-wide v0, p0, Landroid/ranging/RangingMeasurement$Builder;->mRawConfidence:D

    return-wide v0
.end method

.method public constructor <init>()V
    .registers 4

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 181
    iput-wide v0, p0, Landroid/ranging/RangingMeasurement$Builder;->mMeasurement:D

    const/4 v2, 0x1

    .line 182
    iput v2, p0, Landroid/ranging/RangingMeasurement$Builder;->mConfidence:I

    .line 183
    iput-wide v0, p0, Landroid/ranging/RangingMeasurement$Builder;->mRawConfidence:D

    .line 184
    iput-wide v0, p0, Landroid/ranging/RangingMeasurement$Builder;->mError:D

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/RangingMeasurement;
    .registers 3

    .line 258
    new-instance v0, Landroid/ranging/RangingMeasurement;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/RangingMeasurement;-><init>(Landroid/ranging/RangingMeasurement$Builder;Landroid/ranging/RangingMeasurement-IA;)V

    return-object v0
.end method

.method public setConfidence(I)Landroid/ranging/RangingMeasurement$Builder;
    .registers 2

    .line 207
    iput p1, p0, Landroid/ranging/RangingMeasurement$Builder;->mConfidence:I

    return-object p0
.end method

.method public setError(D)Landroid/ranging/RangingMeasurement$Builder;
    .registers 5

    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-ltz v0, :cond_9

    .line 247
    iput-wide p1, p0, Landroid/ranging/RangingMeasurement$Builder;->mError:D

    return-object p0

    .line 245
    :cond_9
    const-string p0, "Provided error must be positive"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setMeasurement(D)Landroid/ranging/RangingMeasurement$Builder;
    .registers 3

    .line 195
    iput-wide p1, p0, Landroid/ranging/RangingMeasurement$Builder;->mMeasurement:D

    return-object p0
.end method

.method public setRawConfidence(D)Landroid/ranging/RangingMeasurement$Builder;
    .registers 5

    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-ltz v0, :cond_f

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, p1, v0

    if-gtz v0, :cond_f

    .line 226
    iput-wide p1, p0, Landroid/ranging/RangingMeasurement$Builder;->mRawConfidence:D

    return-object p0

    .line 223
    :cond_f
    const-string p0, "Provided raw confidence value must be in [0.0, 1.0]"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
