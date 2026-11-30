.class public Lcom/android/uwb/fusion/math/Vector3;
.super Ljava/lang/Object;
.source "Vector3.java"


# static fields
.field public static final ORIGIN:Lcom/android/uwb/fusion/math/Vector3;


# instance fields
.field public final x:F

.field public final y:F

.field public final z:F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 32
    new-instance v0, Lcom/android/uwb/fusion/math/Vector3;

    invoke-direct {v0}, Lcom/android/uwb/fusion/math/Vector3;-><init>()V

    sput-object v0, Lcom/android/uwb/fusion/math/Vector3;->ORIGIN:Lcom/android/uwb/fusion/math/Vector3;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput v0, p0, Lcom/android/uwb/fusion/math/Vector3;->x:F

    .line 44
    iput v0, p0, Lcom/android/uwb/fusion/math/Vector3;->y:F

    .line 45
    iput v0, p0, Lcom/android/uwb/fusion/math/Vector3;->z:F

    return-void
.end method

.method public constructor <init>(FFF)V
    .registers 4

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput p1, p0, Lcom/android/uwb/fusion/math/Vector3;->x:F

    .line 57
    iput p2, p0, Lcom/android/uwb/fusion/math/Vector3;->y:F

    .line 58
    iput p3, p0, Lcom/android/uwb/fusion/math/Vector3;->z:F

    return-void
.end method


# virtual methods
.method public add(Lcom/android/uwb/fusion/math/Vector3;)Lcom/android/uwb/fusion/math/Vector3;
    .registers 6

    .line 90
    new-instance v0, Lcom/android/uwb/fusion/math/Vector3;

    iget v1, p0, Lcom/android/uwb/fusion/math/Vector3;->x:F

    iget v2, p1, Lcom/android/uwb/fusion/math/Vector3;->x:F

    add-float/2addr v1, v2

    iget v2, p0, Lcom/android/uwb/fusion/math/Vector3;->y:F

    iget v3, p1, Lcom/android/uwb/fusion/math/Vector3;->y:F

    add-float/2addr v2, v3

    iget p0, p0, Lcom/android/uwb/fusion/math/Vector3;->z:F

    iget p1, p1, Lcom/android/uwb/fusion/math/Vector3;->z:F

    add-float/2addr p0, p1

    invoke-direct {v0, v1, v2, p0}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    return-object v0
.end method

.method public inverted()Lcom/android/uwb/fusion/math/Vector3;
    .registers 4

    .line 227
    new-instance v0, Lcom/android/uwb/fusion/math/Vector3;

    iget v1, p0, Lcom/android/uwb/fusion/math/Vector3;->x:F

    neg-float v1, v1

    iget v2, p0, Lcom/android/uwb/fusion/math/Vector3;->y:F

    neg-float v2, v2

    iget p0, p0, Lcom/android/uwb/fusion/math/Vector3;->z:F

    neg-float p0, p0

    invoke-direct {v0, v1, v2, p0}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    return-object v0
.end method

.method public lengthSquared()F
    .registers 3

    .line 139
    iget v0, p0, Lcom/android/uwb/fusion/math/Vector3;->x:F

    mul-float/2addr v0, v0

    iget v1, p0, Lcom/android/uwb/fusion/math/Vector3;->y:F

    mul-float/2addr v1, v1

    add-float/2addr v0, v1

    iget p0, p0, Lcom/android/uwb/fusion/math/Vector3;->z:F

    mul-float/2addr p0, p0

    add-float/2addr v0, p0

    return v0
.end method

.method public normalized()Lcom/android/uwb/fusion/math/Vector3;
    .registers 5

    .line 70
    invoke-virtual {p0}, Lcom/android/uwb/fusion/math/Vector3;->lengthSquared()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_c

    .line 73
    sget-object p0, Lcom/android/uwb/fusion/math/Vector3;->ORIGIN:Lcom/android/uwb/fusion/math/Vector3;

    return-object p0

    .line 75
    :cond_c
    invoke-static {v0}, Lcom/android/uwb/fusion/math/MathHelper;->rsqrt(F)F

    move-result v0

    .line 76
    new-instance v1, Lcom/android/uwb/fusion/math/Vector3;

    iget v2, p0, Lcom/android/uwb/fusion/math/Vector3;->x:F

    mul-float/2addr v2, v0

    iget v3, p0, Lcom/android/uwb/fusion/math/Vector3;->y:F

    mul-float/2addr v3, v0

    iget p0, p0, Lcom/android/uwb/fusion/math/Vector3;->z:F

    mul-float/2addr p0, v0

    invoke-direct {v1, v2, v3, p0}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 64
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    iget v1, p0, Lcom/android/uwb/fusion/math/Vector3;->x:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget v2, p0, Lcom/android/uwb/fusion/math/Vector3;->y:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget p0, p0, Lcom/android/uwb/fusion/math/Vector3;->z:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "[% 5.1f,% 5.1f,% 5.1f]"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
