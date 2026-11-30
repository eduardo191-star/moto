.class Lcom/android/internal/location/altitude/S2CellIdUtils$11;
.super Ljava/lang/Object;
.source "S2CellIdUtils.java"

# interfaces
.implements Lcom/android/internal/location/altitude/S2CellIdUtils$XyzTransform;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/internal/location/altitude/S2CellIdUtils;->createXyzTransforms()[Lcom/android/internal/location/altitude/S2CellIdUtils$XyzTransform;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 583
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist uvToX(DD)D
    .registers 5
    .param p1, "u"    # D
    .param p3, "v"    # D

    .line 587
    return-wide p3
.end method

.method public blacklist uvToY(DD)D
    .registers 7
    .param p1, "u"    # D
    .param p3, "v"    # D

    .line 592
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    return-wide v0
.end method

.method public blacklist uvToZ(DD)D
    .registers 7
    .param p1, "u"    # D
    .param p3, "v"    # D

    .line 597
    neg-double v0, p1

    return-wide v0
.end method
