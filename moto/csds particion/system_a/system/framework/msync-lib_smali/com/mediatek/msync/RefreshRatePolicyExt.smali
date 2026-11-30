.class public Lcom/mediatek/msync/RefreshRatePolicyExt;
.super Ljava/lang/Object;
.source "RefreshRatePolicyExt.java"

# interfaces
.implements Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;


# static fields
.field private static final h:I = 0x64

.field private static final i:I = 0x5

.field private static final j:F = 0.26f

.field private static final k:F = 0.35f

.field private static final l:F = 0.5f

.field private static final m:F = 1.0f

.field private static final n:F

.field private static final o:F = 3.5f

.field private static final p:F = 1.28f

.field private static final q:F = 8.5f

.field private static final r:F = 1.68f

.field private static final s:I = 0x12c

.field private static final t:I = 0xc8


# instance fields
.field private a:[F

.field private b:[F

.field private c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private e:I

.field private f:Z

.field private g:[F


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-wide v0, 0x3fe8f5c28f5c28f6L    # 0.78

    .line 1
    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide v2, 0x3feccccccccccccdL    # 0.9

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    double-to-float v0, v0

    sput v0, Lcom/mediatek/msync/RefreshRatePolicyExt;->n:F

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x65

    new-array v1, v0, [F

    .line 2
    iput-object v1, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->a:[F

    new-array v0, v0, [F

    .line 3
    iput-object v0, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->b:[F

    .line 4
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->c:Ljava/util/ArrayList;

    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->e:I

    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->f:Z

    const/16 v0, 0xb0

    new-array v0, v0, [F

    .line 7
    fill-array-data v0, :array_26

    iput-object v0, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->g:[F

    return-void

    nop

    :array_26
    .array-data 4
        0x0
        0x3d3e0ded    # 0.0464f
        0x3d9d7dbf    # 0.0769f
        0x3dd8bd66    # 0.10583f
        0x3e09bcfd    # 0.13451f
        0x3e253b8e    # 0.16136f
        0x3e40ba1f    # 0.18821f
        0x3e5a9fbe    # 0.2135f
        0x3e74855e    # 0.23879f
        0x3e8645a2    # 0.26225f
        0x3e926aa9    # 0.28597f
        0x3e9dc337    # 0.30813f
        0x3ea91bc5
        0x3eb42edc    # 0.35192f
        0x3ebe54b5
        0x3ec8bd66    # 0.39207f
        0x3ed2bfdb    # 0.41162f
        0x3edbf5d8
        0x3ee54de8    # 0.44786f
        0x3eee6080
        0x3ef6ca04    # 0.48201f
        0x3eff544c    # 0.49869f
        0x3f03cd36
        0x3f07ced9    # 0.5305f
        0x3f0b79fb
        0x3f0f36ce    # 0.55943f
        0x3f12d18d    # 0.57351f
        0x3f165b42
        0x3f198f1d
        0x3f1cd402
        0x3f200885    # 0.62513f
        0x3f232b56    # 0.63738f
        0x3f261b09
        0x3f28d79d    # 0.65954f
        0x3f2ba53c
        0x3f2e6128
        0x3f30fba9
        0x3f33851f
        0x3f35c9c5    # 0.71011f
        0x3f38307f    # 0.71949f
        0x3f3a86d7    # 0.72862f
        0x3f3ccb7d
        0x3f3eee0f
        0x3f411149    # 0.75417f
        0x3f4311c7
        0x3f44df26
        0x3f46ce9a
        0x3f48ac5c    # 0.78388f
        0x3f4a68b2
        0x3f4c2507    # 0.79744f
        0x3f4de15d
        0x3f4f7af6
        0x3f511538
        0x3f529e6f    # 0.82273f
        0x3f53e2d6    # 0.82768f
        0x3f554952
        0x3f56b075
        0x3f5805e6    # 0.84384f
        0x3f595bff    # 0.84906f
        0x3f5aa066
        0x3f5bd3c3    # 0.8587f
        0x3f5d0721
        0x3f5e2a1b
        0x3f5f4c6e
        0x3f605db7
        0x3f615df6
        0x3f623c21    # 0.88373f
        0x3f632b56    # 0.88738f
        0x3f641a8b
        0x3f6509c0
        0x3f65e7ea
        0x3f66c56d
        0x3f67a398    # 0.90484f
        0x3f6870b9
        0x3f693dd9    # 0.9111f
        0x3f69f9f0    # 0.91397f
        0x3f6ab607
        0x3f6b7176    # 0.9197f
        0x3f6c1c82    # 0.92231f
        0x3f6cc78f
        0x3f6d60e9
        0x3f6e0bf6    # 0.92987f
        0x3f6ea5f8
        0x3f6f3f53    # 0.93456f
        0x3f6fc84b
        0x3f704b5e
        0x3f70c73b
        0x3f714270    # 0.94242f
        0x3f71b7bf    # 0.94421f
        0x3f722d0e    # 0.946f
        0x3f72a066
        0x3f73111f    # 0.94948f
        0x3f7381d8    # 0.9512f
        0x3f73f5d8
        0x3f746349
        0x3f74c986    # 0.9562f
        0x3f751eb8    # 0.9575f
        0x3f75859d
        0x3f75ebd9    # 0.96063f
        0x3f76410b
        0x3f7696e6
        0x3f76ec18    # 0.96454f
        0x3f77414a
        0x3f77861a
        0x3f77db4d
        0x3f781f75    # 0.96923f
        0x3f786445    # 0.97028f
        0x3f78a86d
        0x3f78e9f7
        0x3f792a30    # 0.9733f
        0x3f796873
        0x3f79a6b5    # 0.9752f
        0x3f79e647    # 0.97617f
        0x3f7a1ff3    # 0.97705f
        0x3f7a53b9    # 0.97784f
        0x3f7a8ac6
        0x3f7ac083    # 0.9795f
        0x3f7af4f1    # 0.9803f
        0x3f7b26c0
        0x3f7b5697    # 0.98179f
        0x3f7b8716    # 0.98253f
        0x3f7bb795
        0x3f7be2d6    # 0.98393f
        0x3f7c0b78    # 0.98455f
        0x3f7c3223
        0x3f7c5437
        0x3f7c764b    # 0.98618f
        0x3f7c985f    # 0.9867f
        0x3f7cb7d4    # 0.98718f
        0x3f7cd4aa    # 0.98762f
        0x3f7cf030
        0x3f7d0b0f    # 0.98845f
        0x3f7d2546    # 0.98885f
        0x3f7d3e2d
        0x3f7d6ead
        0x3f7d8644
        0x3f7d9d34
        0x3f7db37d
        0x3f7dc91d    # 0.99135f
        0x3f7dde16
        0x3f7df267
        0x3f7e0610    # 0.99228f
        0x3f7e1911
        0x3f7e2b6b    # 0.99285f
        0x3f7e3d1d
        0x3f7e4ecf
        0x3f7e5fd9
        0x3f7e70e3
        0x3f7e81ed
        0x3f7e924f    # 0.99442f
        0x3f7ea2b1
        0x3f7eb314
        0x3f7ec2ce
        0x3f7ed289    # 0.9954f
        0x3f7ee243
        0x3f7ef1fe    # 0.99588f
        0x3f7f0111
        0x3f7f1023
        0x3f7f1f36    # 0.99657f
        0x3f7f2e49    # 0.9968f
        0x3f7f3cb4    # 0.99702f
        0x3f7f4b1f    # 0.99724f
        0x3f7f598a    # 0.99746f
        0x3f7f67f5    # 0.99768f
        0x3f7f75b8    # 0.99789f
        0x3f7f837b    # 0.9981f
        0x3f7f913f
        0x3f7f9f02
        0x3f7facc5    # 0.99873f
        0x3f7fb9e0
        0x3f7fc6fc
        0x3f7fd417
        0x3f7fe133
        0x3f7fee4e    # 0.99973f
        0x3f7ffb6a    # 0.99993f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private a(Ljava/util/ArrayList;)F
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;)F"
        }
    .end annotation

    .line 1
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    add-float/2addr p1, v0

    goto :goto_5

    :cond_17
    const/high16 p0, 0x40a00000    # 5.0f

    div-float/2addr p1, p0

    return p1
.end method

.method private b(JIIIDDIII[F)D
    .registers 14

    if-ne p3, p5, :cond_4a

    if-ne p3, p4, :cond_4a

    long-to-double p0, p1

    const-wide p2, 0x412e848000000000L    # 1000000.0

    div-double/2addr p0, p2

    add-double/2addr p0, p6

    double-to-float p2, p0

    int-to-float p3, p10

    div-float/2addr p2, p3

    add-double/2addr p0, p8

    double-to-float p0, p0

    div-float/2addr p0, p3

    int-to-float p1, p12

    mul-float p3, p1, p2

    float-to-int p3, p3

    mul-float p4, p1, p0

    float-to-int p4, p4

    if-ge p4, p12, :cond_3c

    int-to-float p5, p3

    div-float/2addr p5, p1

    add-int/lit8 p6, p3, 0x1

    int-to-float p7, p6

    div-float/2addr p7, p1

    .line 1
    aget p3, p13, p3

    .line 2
    aget p6, p13, p6

    sub-float/2addr p6, p3

    sub-float/2addr p7, p5

    div-float/2addr p6, p7

    sub-float/2addr p2, p5

    mul-float/2addr p2, p6

    add-float/2addr p3, p2

    int-to-float p2, p4

    div-float/2addr p2, p1

    add-int/lit8 p5, p4, 0x1

    int-to-float p6, p5

    div-float/2addr p6, p1

    .line 3
    aget p1, p13, p4

    .line 4
    aget p4, p13, p5

    sub-float/2addr p4, p1

    sub-float/2addr p6, p2

    div-float/2addr p4, p6

    sub-float/2addr p0, p2

    mul-float/2addr p0, p4

    add-float/2addr p1, p0

    goto :goto_3f

    :cond_3c
    const/high16 p3, 0x3f800000    # 1.0f

    move p1, p3

    :goto_3f
    int-to-float p0, p11

    mul-float/2addr p3, p0

    float-to-double p2, p3

    mul-float/2addr p1, p0

    float-to-double p0, p1

    sub-double/2addr p2, p0

    .line 5
    invoke-static {p2, p3}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    return-wide p0

    :cond_4a
    const-wide/high16 p0, -0x4010000000000000L    # -1.0

    return-wide p0
.end method

.method private c(FI)I
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_21

    .line 2
    iget-object v2, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->d:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    cmpl-float v2, p1, v2

    if-lez v2, :cond_1e

    if-le v1, p2, :cond_1c

    goto :goto_1d

    :cond_1c
    move p2, v1

    :goto_1d
    return p2

    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_21
    return p2
.end method

.method private d(DDIIF)Z
    .registers 8

    sub-double/2addr p3, p1

    .line 1
    invoke-static {p3, p4}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    double-to-float p0, p0

    if-ge p5, p6, :cond_14

    cmpg-float p1, p0, p7

    if-gtz p1, :cond_14

    const/high16 p1, -0x40800000    # -1.0f

    cmpl-float p0, p0, p1

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method private e(FFFF)D
    .registers 5

    .line 1
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p0

    mul-float/2addr p1, p0

    mul-float/2addr p3, p4

    div-float/2addr p1, p3

    float-to-double p0, p1

    invoke-static {p0, p1}, Ljava/lang/Math;->log(D)D

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method public calculateGap(JIIIDDIII[F)D
    .registers 14

    .line 1
    invoke-direct/range {p0 .. p13}, Lcom/mediatek/msync/RefreshRatePolicyExt;->b(JIIIDDIII[F)D

    .line 2
    .line 3
    .line 4
    move-result-wide p0

    .line 5
    return-wide p0
.end method

.method public checkIfRefreshRateChangeNeeded(DDIIF)Z
    .registers 8

    .line 1
    invoke-direct/range {p0 .. p7}, Lcom/mediatek/msync/RefreshRatePolicyExt;->d(DDIIF)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public getRefreshRateIndex(FJJII)I
    .registers 11

    .line 1
    iget-object v0, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr p1, v1

    .line 2
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float v1, p1, v1

    const/4 v2, -0x1

    if-gez v1, :cond_13

    return v2

    :cond_13
    const/4 v1, 0x5

    if-lt v0, v1, :cond_45

    .line 3
    iget-object v0, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->c:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 4
    iget-object v0, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->c:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-wide/16 v0, 0x12c

    cmp-long p1, p2, v0

    if-lez p1, :cond_44

    sub-long/2addr p2, p4

    const-wide/16 p4, 0xc8

    cmp-long p1, p2, p4

    if-lez p1, :cond_44

    .line 5
    iget-object p1, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->c:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Lcom/mediatek/msync/RefreshRatePolicyExt;->a(Ljava/util/ArrayList;)F

    move-result p1

    .line 6
    invoke-direct {p0, p1, p6}, Lcom/mediatek/msync/RefreshRatePolicyExt;->c(FI)I

    move-result p1

    iput p1, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->e:I

    if-eq p1, p7, :cond_44

    const/4 p2, 0x1

    .line 7
    iput-boolean p2, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->f:Z

    return p1

    :cond_44
    return v2

    .line 8
    :cond_45
    iget-object p0, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->c:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return v2
.end method

.method public getSmoothFlingSplinePosition()[F
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->g:[F

    .line 2
    .line 3
    return-object p0
.end method

.method public getSmoothFlingSplinePositionCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->g:[F

    .line 2
    .line 3
    array-length p0, p0

    .line 4
    add-int/lit8 p0, p0, -0x1

    .line 5
    .line 6
    return p0
.end method

.method public getSplineFlingDistance(FFFFFI[FZ)D
    .registers 14

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mediatek/msync/RefreshRatePolicyExt;->e(FFFF)D

    move-result-wide p0

    .line 2
    sget v0, Lcom/mediatek/msync/RefreshRatePolicyExt;->n:F

    float-to-double v1, v0

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v1, v3

    .line 3
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    div-float/2addr p2, p5

    int-to-float p5, p6

    mul-float/2addr p5, p2

    float-to-int p2, p5

    if-le p2, p6, :cond_15

    goto :goto_16

    :cond_15
    move p6, p2

    :goto_16
    const/high16 p2, 0x3f800000    # 1.0f

    .line 4
    aget p5, p7, p6

    sub-float/2addr p2, p5

    const/high16 p5, 0x40600000    # 3.5f

    mul-float/2addr p2, p5

    const p5, 0x3fa3d70a    # 1.28f

    add-float/2addr p2, p5

    float-to-double p5, p2

    if-nez p8, :cond_26

    goto :goto_27

    :cond_26
    move-wide v3, p5

    :goto_27
    float-to-double p2, p3

    mul-double/2addr p2, v3

    float-to-double p4, p4

    mul-double/2addr p2, p4

    float-to-double p4, v0

    div-double/2addr p4, v1

    mul-double/2addr p4, p0

    .line 5
    invoke-static {p4, p5}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    mul-double/2addr p2, p0

    return-wide p2
.end method

.method public getSplineFlingDuration(FFFFFI[FZ)I
    .registers 11

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mediatek/msync/RefreshRatePolicyExt;->e(FFFF)D

    move-result-wide p0

    .line 2
    sget p3, Lcom/mediatek/msync/RefreshRatePolicyExt;->n:F

    float-to-double p3, p3

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sub-double/2addr p3, v0

    .line 3
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    div-float/2addr p2, p5

    int-to-float p5, p6

    mul-float/2addr p5, p2

    float-to-int p2, p5

    if-le p2, p6, :cond_15

    goto :goto_16

    :cond_15
    move p6, p2

    :goto_16
    const/high16 p2, 0x3f800000    # 1.0f

    .line 4
    aget p5, p7, p6

    sub-float/2addr p2, p5

    const/high16 p5, 0x41080000    # 8.5f

    mul-float/2addr p2, p5

    const p5, 0x3fd70a3d    # 1.68f

    add-float/2addr p2, p5

    float-to-double p5, p2

    if-nez p8, :cond_26

    goto :goto_27

    :cond_26
    move-wide v0, p5

    :goto_27
    const-wide p5, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, p5

    div-double/2addr p0, p3

    .line 5
    invoke-static {p0, p1}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    mul-double/2addr v0, p0

    double-to-int p0, v0

    return p0
.end method

.method public isRefreshRateMarkerSet()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->f:Z

    .line 2
    .line 3
    return p0
.end method

.method public resetRefreshRateMarker()V
    .registers 2

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->f:Z

    .line 3
    .line 4
    return-void
.end method

.method public setVeloctiyThreshhold(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/mediatek/msync/RefreshRatePolicyExt;->d:Ljava/util/ArrayList;

    .line 2
    .line 3
    return-void
.end method
