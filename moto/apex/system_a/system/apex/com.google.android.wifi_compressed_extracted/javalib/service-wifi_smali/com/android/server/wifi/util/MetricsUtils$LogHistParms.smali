.class public Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;
.super Ljava/lang/Object;
.source "MetricsUtils.java"


# instance fields
.field public b:I

.field public bb:[D

.field public m:I

.field public mLog:D

.field public n:I

.field public p:I

.field public s:I

.field public sbw:[D


# direct methods
.method public constructor <init>(IIIII)V
    .registers 12

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput p1, p0, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->b:I

    .line 56
    iput p2, p0, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->p:I

    .line 57
    iput p3, p0, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->m:I

    .line 58
    iput p4, p0, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->s:I

    .line 59
    iput p5, p0, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->n:I

    int-to-double v0, p3

    .line 62
    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->mLog:D

    .line 63
    new-array p3, p5, [D

    iput-object p3, p0, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->bb:[D

    .line 64
    new-array v2, p5, [D

    iput-object v2, p0, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->sbw:[D

    add-int v3, p1, p2

    int-to-double v3, v3

    const/4 v5, 0x0

    .line 65
    aput-wide v3, p3, v5

    int-to-double p2, p2

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    sub-double v3, v0, v3

    mul-double/2addr p2, v3

    int-to-double v3, p4

    div-double/2addr p2, v3

    .line 66
    aput-wide p2, v2, v5

    const/4 p2, 0x1

    :goto_2d
    if-ge p2, p5, :cond_45

    .line 68
    iget-object p3, p0, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->bb:[D

    add-int/lit8 p4, p2, -0x1

    aget-wide v2, p3, p4

    int-to-double v4, p1

    sub-double/2addr v2, v4

    mul-double/2addr v2, v0

    add-double/2addr v2, v4

    aput-wide v2, p3, p2

    .line 69
    iget-object p3, p0, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->sbw:[D

    aget-wide v2, p3, p4

    mul-double/2addr v2, v0

    aput-wide v2, p3, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_2d

    :cond_45
    return-void
.end method
