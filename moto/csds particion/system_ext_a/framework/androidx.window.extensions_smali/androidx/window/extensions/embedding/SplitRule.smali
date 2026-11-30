.class public abstract Landroidx/window/extensions/embedding/SplitRule;
.super Landroidx/window/extensions/embedding/EmbeddingRule;
.source "SplitRule.java"


# static fields
.field public static final FINISH_ADJACENT:I = 0x2

.field public static final FINISH_ALWAYS:I = 0x1

.field public static final FINISH_NEVER:I


# instance fields
.field private final mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

.field private final mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/view/WindowMetrics;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/embedding/SplitAttributes;Ljava/lang/String;)V
    .registers 4
    .param p2, "defaultSplitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p3, "tag"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/view/WindowMetrics;",
            ">;",
            "Landroidx/window/extensions/embedding/SplitAttributes;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 89
    .local p1, "parentWindowMetricsPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/view/WindowMetrics;>;"
    invoke-direct {p0, p3}, Landroidx/window/extensions/embedding/EmbeddingRule;-><init>(Ljava/lang/String;)V

    .line 90
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitRule;->mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 91
    iput-object p2, p0, Landroidx/window/extensions/embedding/SplitRule;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    .line 92
    return-void
.end method


# virtual methods
.method public checkParentMetrics(Landroid/view/WindowMetrics;)Z
    .registers 3
    .param p1, "parentMetrics"    # Landroid/view/WindowMetrics;

    .line 109
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitRule;->mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-interface {v0, p1}, Landroidx/window/extensions/core/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 152
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 153
    :cond_4
    instance-of v1, p1, Landroidx/window/extensions/embedding/SplitRule;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 154
    :cond_a
    move-object v1, p1

    check-cast v1, Landroidx/window/extensions/embedding/SplitRule;

    .line 155
    .local v1, "that":Landroidx/window/extensions/embedding/SplitRule;
    invoke-super {p0, v1}, Landroidx/window/extensions/embedding/EmbeddingRule;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitRule;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    iget-object v4, v1, Landroidx/window/extensions/embedding/SplitRule;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    .line 156
    invoke-virtual {v3, v4}, Landroidx/window/extensions/embedding/SplitAttributes;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitRule;->mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-object v4, v1, Landroidx/window/extensions/embedding/SplitRule;->mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 157
    invoke-interface {v3, v4}, Landroidx/window/extensions/core/util/function/Predicate;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    goto :goto_29

    :cond_28
    move v0, v2

    .line 155
    :goto_29
    return v0
.end method

.method public getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .line 147
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitRule;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    return-object v0
.end method

.method public getLayoutDirection()I
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x2
        level = 0x1
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 137
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitRule;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes;->getLayoutDirection()I

    move-result v0

    return v0
.end method

.method public getSplitRatio()F
    .registers 3
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x2
        level = 0x1
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 120
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitRule;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes;->getSplitType()Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v0

    .line 121
    .local v0, "splitType":Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    instance-of v1, v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    if-eqz v1, :cond_12

    .line 122
    move-object v1, v0

    check-cast v1, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;->getRatio()F

    move-result v1

    return v1

    .line 124
    :cond_12
    const/4 v1, 0x0

    return v1
.end method

.method public hashCode()I
    .registers 4

    .line 162
    invoke-super {p0}, Landroidx/window/extensions/embedding/EmbeddingRule;->hashCode()I

    move-result v0

    .line 163
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitRule;->mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-interface {v2}, Landroidx/window/extensions/core/util/function/Predicate;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 164
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitRule;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    invoke-static {v2}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v0, v2

    .line 165
    .end local v1    # "result":I
    .restart local v0    # "result":I
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SplitRule{mTag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 172
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitRule;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDefaultSplitAttributes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitRule;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 171
    return-object v0
.end method
