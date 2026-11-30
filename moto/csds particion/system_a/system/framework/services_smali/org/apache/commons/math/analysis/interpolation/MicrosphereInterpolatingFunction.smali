.class public Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;
.super Ljava/lang/Object;
.source "MicrosphereInterpolatingFunction.java"

# interfaces
.implements Lorg/apache/commons/math/analysis/MultivariateRealFunction;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;
    }
.end annotation


# instance fields
.field private final brightnessExponent:D

.field private final dimension:I

.field private final microsphere:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;",
            ">;"
        }
    .end annotation
.end field

.field private final samples:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/apache/commons/math/linear/RealVector;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>([[D[DIILorg/apache/commons/math/random/UnitSphereRandomVectorGenerator;)V
    .registers 12
    .param p1, "xval"    # [[D
    .param p2, "yval"    # [D
    .param p3, "brightnessExponent"    # I
    .param p4, "microsphereElements"    # I
    .param p5, "rand"    # Lorg/apache/commons/math/random/UnitSphereRandomVectorGenerator;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/commons/math/DimensionMismatchException;,
            Lorg/apache/commons/math/exception/NoDataException;
        }
    .end annotation

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    array-length v0, p1

    if-eqz v0, :cond_6c

    const/4 v0, 0x0

    aget-object v1, p1, v0

    if-eqz v1, :cond_6c

    .line 157
    array-length v1, p1

    array-length v2, p2

    if-ne v1, v2, :cond_64

    .line 161
    aget-object v0, p1, v0

    array-length v0, v0

    iput v0, p0, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;->dimension:I

    .line 162
    int-to-double v0, p3

    iput-wide v0, p0, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;->brightnessExponent:D

    .line 165
    new-instance v0, Ljava/util/HashMap;

    array-length v1, p2

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;->samples:Ljava/util/Map;

    .line 166
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_20
    array-length v1, p1

    if-ge v0, v1, :cond_46

    .line 167
    aget-object v1, p1, v0

    .line 168
    .local v1, "xvalI":[D
    array-length v2, v1

    iget v3, p0, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;->dimension:I

    if-ne v2, v3, :cond_3d

    .line 172
    iget-object v2, p0, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;->samples:Ljava/util/Map;

    new-instance v3, Lorg/apache/commons/math/linear/ArrayRealVector;

    invoke-direct {v3, v1}, Lorg/apache/commons/math/linear/ArrayRealVector;-><init>([D)V

    aget-wide v4, p2, v0

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    .end local v1    # "xvalI":[D
    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    .line 169
    .restart local v1    # "xvalI":[D
    :cond_3d
    new-instance v2, Lorg/apache/commons/math/DimensionMismatchException;

    array-length v3, v1

    iget v4, p0, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;->dimension:I

    invoke-direct {v2, v3, v4}, Lorg/apache/commons/math/DimensionMismatchException;-><init>(II)V

    throw v2

    .line 166
    .end local v1    # "xvalI":[D
    :cond_46
    nop

    .line 175
    .end local v0    # "i":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p4}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;->microsphere:Ljava/util/List;

    .line 178
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_4f
    if-ge v0, p4, :cond_62

    .line 179
    iget-object v1, p0, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;->microsphere:Ljava/util/List;

    new-instance v2, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;

    invoke-virtual {p5}, Lorg/apache/commons/math/random/UnitSphereRandomVectorGenerator;->nextVector()[D

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;-><init>([D)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 178
    add-int/lit8 v0, v0, 0x1

    goto :goto_4f

    :cond_62
    nop

    .line 182
    .end local v0    # "i":I
    return-void

    .line 158
    :cond_64
    new-instance v0, Lorg/apache/commons/math/DimensionMismatchException;

    array-length v1, p1

    array-length v2, p2

    invoke-direct {v0, v1, v2}, Lorg/apache/commons/math/DimensionMismatchException;-><init>(II)V

    throw v0

    .line 154
    :cond_6c
    new-instance v0, Lorg/apache/commons/math/exception/NoDataException;

    invoke-direct {v0}, Lorg/apache/commons/math/exception/NoDataException;-><init>()V

    throw v0
.end method

.method private cosAngle(Lorg/apache/commons/math/linear/RealVector;Lorg/apache/commons/math/linear/RealVector;)D
    .registers 9
    .param p1, "v"    # Lorg/apache/commons/math/linear/RealVector;
    .param p2, "w"    # Lorg/apache/commons/math/linear/RealVector;

    .line 241
    invoke-interface {p1, p2}, Lorg/apache/commons/math/linear/RealVector;->dotProduct(Lorg/apache/commons/math/linear/RealVector;)D

    move-result-wide v0

    invoke-interface {p1}, Lorg/apache/commons/math/linear/RealVector;->getNorm()D

    move-result-wide v2

    invoke-interface {p2}, Lorg/apache/commons/math/linear/RealVector;->getNorm()D

    move-result-wide v4

    mul-double/2addr v2, v4

    div-double/2addr v0, v2

    return-wide v0
.end method


# virtual methods
.method public value([D)D
    .registers 14
    .param p1, "point"    # [D

    .line 190
    new-instance v0, Lorg/apache/commons/math/linear/ArrayRealVector;

    invoke-direct {v0, p1}, Lorg/apache/commons/math/linear/ArrayRealVector;-><init>([D)V

    .line 193
    .local v0, "p":Lorg/apache/commons/math/linear/RealVector;
    iget-object v1, p0, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;->microsphere:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;

    .line 194
    .local v2, "md":Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;
    invoke-virtual {v2}, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;->reset()V

    .line 195
    .end local v2    # "md":Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;
    goto :goto_b

    .line 198
    :cond_1b
    iget-object v1, p0, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;->samples:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_25
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_80

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 201
    .local v2, "sd":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Lorg/apache/commons/math/linear/RealVector;Ljava/lang/Double;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/commons/math/linear/RealVector;

    invoke-interface {v3, v0}, Lorg/apache/commons/math/linear/RealVector;->subtract(Lorg/apache/commons/math/linear/RealVector;)Lorg/apache/commons/math/linear/RealVector;

    move-result-object v3

    .line 202
    .local v3, "diff":Lorg/apache/commons/math/linear/RealVector;
    invoke-interface {v3}, Lorg/apache/commons/math/linear/RealVector;->getNorm()D

    move-result-wide v4

    .line 204
    .local v4, "diffNorm":D
    invoke-static {v4, v5}, Lorg/apache/commons/math/util/FastMath;->abs(D)D

    move-result-wide v6

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    invoke-static {v8, v9}, Lorg/apache/commons/math/util/FastMath;->ulp(D)D

    move-result-wide v8

    cmpg-double v6, v6, v8

    if-gez v6, :cond_58

    .line 207
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    return-wide v6

    .line 210
    :cond_58
    iget-object v6, p0, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;->microsphere:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    nop

    if-eqz v7, :cond_7f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;

    .line 211
    .local v7, "md":Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;
    iget-wide v8, p0, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;->brightnessExponent:D

    neg-double v8, v8

    invoke-static {v4, v5, v8, v9}, Lorg/apache/commons/math/util/FastMath;->pow(DD)D

    move-result-wide v8

    .line 212
    .local v8, "w":D
    invoke-virtual {v7}, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;->normal()Lorg/apache/commons/math/linear/RealVector;

    move-result-object v10

    invoke-direct {p0, v3, v10}, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;->cosAngle(Lorg/apache/commons/math/linear/RealVector;Lorg/apache/commons/math/linear/RealVector;)D

    move-result-wide v10

    mul-double/2addr v10, v8

    invoke-virtual {v7, v10, v11, v2}, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;->store(DLjava/util/Map$Entry;)V

    .line 213
    .end local v7    # "md":Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;
    .end local v8    # "w":D
    goto :goto_5e

    .line 215
    .end local v2    # "sd":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Lorg/apache/commons/math/linear/RealVector;Ljava/lang/Double;>;"
    .end local v3    # "diff":Lorg/apache/commons/math/linear/RealVector;
    .end local v4    # "diffNorm":D
    :cond_7f
    goto :goto_25

    .line 218
    :cond_80
    const-wide/16 v1, 0x0

    .line 219
    .local v1, "value":D
    const-wide/16 v3, 0x0

    .line 220
    .local v3, "totalWeight":D
    iget-object v5, p0, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction;->microsphere:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_8a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_ae

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;

    .line 221
    .local v6, "md":Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;
    invoke-virtual {v6}, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;->illumination()D

    move-result-wide v7

    .line 222
    .local v7, "iV":D
    invoke-virtual {v6}, Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;->sample()Ljava/util/Map$Entry;

    move-result-object v9

    .line 223
    .local v9, "sd":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Lorg/apache/commons/math/linear/RealVector;Ljava/lang/Double;>;"
    if-eqz v9, :cond_ad

    .line 224
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Double;

    invoke-virtual {v10}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v10

    mul-double/2addr v10, v7

    add-double/2addr v1, v10

    .line 225
    add-double/2addr v3, v7

    .line 227
    .end local v6    # "md":Lorg/apache/commons/math/analysis/interpolation/MicrosphereInterpolatingFunction$MicrosphereSurfaceElement;
    .end local v7    # "iV":D
    .end local v9    # "sd":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Lorg/apache/commons/math/linear/RealVector;Ljava/lang/Double;>;"
    :cond_ad
    goto :goto_8a

    .line 229
    :cond_ae
    div-double v5, v1, v3

    return-wide v5
.end method
