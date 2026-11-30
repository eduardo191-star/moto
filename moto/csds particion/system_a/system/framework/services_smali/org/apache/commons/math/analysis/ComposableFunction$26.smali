.class Lorg/apache/commons/math/analysis/ComposableFunction$26;
.super Lorg/apache/commons/math/analysis/ComposableFunction;
.source "ComposableFunction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/math/analysis/ComposableFunction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 257
    invoke-direct {p0}, Lorg/apache/commons/math/analysis/ComposableFunction;-><init>()V

    return-void
.end method


# virtual methods
.method public value(D)D
    .registers 5
    .param p1, "d"    # D

    .line 261
    invoke-static {p1, p2}, Lorg/apache/commons/math/util/FastMath;->signum(D)D

    move-result-wide v0

    return-wide v0
.end method
