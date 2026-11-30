.class Lorg/apache/commons/math/optimization/MultiStartDifferentiableMultivariateRealOptimizer$1;
.super Ljava/lang/Object;
.source "MultiStartDifferentiableMultivariateRealOptimizer.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/commons/math/optimization/MultiStartDifferentiableMultivariateRealOptimizer;->optimize(Lorg/apache/commons/math/analysis/DifferentiableMultivariateRealFunction;Lorg/apache/commons/math/optimization/GoalType;[D)Lorg/apache/commons/math/optimization/RealPointValuePair;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/apache/commons/math/optimization/RealPointValuePair;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/commons/math/optimization/MultiStartDifferentiableMultivariateRealOptimizer;

.field final synthetic val$goalType:Lorg/apache/commons/math/optimization/GoalType;


# direct methods
.method constructor <init>(Lorg/apache/commons/math/optimization/MultiStartDifferentiableMultivariateRealOptimizer;Lorg/apache/commons/math/optimization/GoalType;)V
    .registers 3
    .param p1, "this$0"    # Lorg/apache/commons/math/optimization/MultiStartDifferentiableMultivariateRealOptimizer;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 203
    iput-object p1, p0, Lorg/apache/commons/math/optimization/MultiStartDifferentiableMultivariateRealOptimizer$1;->this$0:Lorg/apache/commons/math/optimization/MultiStartDifferentiableMultivariateRealOptimizer;

    iput-object p2, p0, Lorg/apache/commons/math/optimization/MultiStartDifferentiableMultivariateRealOptimizer$1;->val$goalType:Lorg/apache/commons/math/optimization/GoalType;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 203
    check-cast p1, Lorg/apache/commons/math/optimization/RealPointValuePair;

    check-cast p2, Lorg/apache/commons/math/optimization/RealPointValuePair;

    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/math/optimization/MultiStartDifferentiableMultivariateRealOptimizer$1;->compare(Lorg/apache/commons/math/optimization/RealPointValuePair;Lorg/apache/commons/math/optimization/RealPointValuePair;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/apache/commons/math/optimization/RealPointValuePair;Lorg/apache/commons/math/optimization/RealPointValuePair;)I
    .registers 9
    .param p1, "o1"    # Lorg/apache/commons/math/optimization/RealPointValuePair;
    .param p2, "o2"    # Lorg/apache/commons/math/optimization/RealPointValuePair;

    .line 205
    if-nez p1, :cond_8

    .line 206
    if-nez p2, :cond_6

    const/4 v0, 0x0

    goto :goto_7

    :cond_6
    const/4 v0, 0x1

    :goto_7
    return v0

    .line 207
    :cond_8
    if-nez p2, :cond_c

    .line 208
    const/4 v0, -0x1

    return v0

    .line 210
    :cond_c
    invoke-virtual {p1}, Lorg/apache/commons/math/optimization/RealPointValuePair;->getValue()D

    move-result-wide v0

    .line 211
    .local v0, "v1":D
    invoke-virtual {p2}, Lorg/apache/commons/math/optimization/RealPointValuePair;->getValue()D

    move-result-wide v2

    .line 212
    .local v2, "v2":D
    iget-object v4, p0, Lorg/apache/commons/math/optimization/MultiStartDifferentiableMultivariateRealOptimizer$1;->val$goalType:Lorg/apache/commons/math/optimization/GoalType;

    sget-object v5, Lorg/apache/commons/math/optimization/GoalType;->MINIMIZE:Lorg/apache/commons/math/optimization/GoalType;

    if-ne v4, v5, :cond_1f

    .line 213
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Double;->compare(DD)I

    move-result v4

    goto :goto_23

    :cond_1f
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Double;->compare(DD)I

    move-result v4

    .line 212
    :goto_23
    return v4
.end method
