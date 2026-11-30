.class public interface abstract Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;
.super Ljava/lang/Object;
.source "IRefreshRateEx.java"


# virtual methods
.method public abstract blacklist calculateGap(JIIIDDIII[F)D
.end method

.method public abstract blacklist checkIfRefreshRateChangeNeeded(DDIIF)Z
.end method

.method public abstract blacklist getRefreshRateIndex(FJJII)I
.end method

.method public abstract blacklist getSmoothFlingSplinePosition()[F
.end method

.method public abstract blacklist getSmoothFlingSplinePositionCount()I
.end method

.method public abstract blacklist getSplineFlingDistance(FFFFFI[FZ)D
.end method

.method public abstract blacklist getSplineFlingDuration(FFFFFI[FZ)I
.end method

.method public abstract blacklist isRefreshRateMarkerSet()Z
.end method

.method public abstract blacklist resetRefreshRateMarker()V
.end method

.method public abstract blacklist setVeloctiyThreshhold(Ljava/util/ArrayList;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation
.end method
