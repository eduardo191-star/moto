.class public Landroidx/window/extensions/embedding/SplitPinRule;
.super Landroidx/window/extensions/embedding/SplitRule;
.source "SplitPinRule.java"


# annotations
.annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
    level = 0x5
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/SplitPinRule$Builder;
    }
.end annotation


# instance fields
.field private final mIsSticky:Z


# direct methods
.method constructor <init>(Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/core/util/function/Predicate;ZLjava/lang/String;)V
    .registers 5
    .param p1, "defaultSplitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p3, "isSticky"    # Z
    .param p4, "tag"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/embedding/SplitAttributes;",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/view/WindowMetrics;",
            ">;Z",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 46
    .local p2, "parentWindowMetricsPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/view/WindowMetrics;>;"
    invoke-direct {p0, p2, p1, p4}, Landroidx/window/extensions/embedding/SplitRule;-><init>(Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/embedding/SplitAttributes;Ljava/lang/String;)V

    .line 47
    iput-boolean p3, p0, Landroidx/window/extensions/embedding/SplitPinRule;->mIsSticky:Z

    .line 48
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 122
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 123
    :cond_4
    instance-of v1, p1, Landroidx/window/extensions/embedding/SplitPinRule;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 124
    :cond_a
    move-object v1, p1

    check-cast v1, Landroidx/window/extensions/embedding/SplitPinRule;

    .line 125
    .local v1, "that":Landroidx/window/extensions/embedding/SplitPinRule;
    invoke-super {p0, p1}, Landroidx/window/extensions/embedding/SplitRule;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a

    iget-boolean v3, p0, Landroidx/window/extensions/embedding/SplitPinRule;->mIsSticky:Z

    iget-boolean v4, v1, Landroidx/window/extensions/embedding/SplitPinRule;->mIsSticky:Z

    if-ne v3, v4, :cond_1a

    goto :goto_1b

    :cond_1a
    move v0, v2

    :goto_1b
    return v0
.end method

.method public hashCode()I
    .registers 4

    .line 131
    invoke-super {p0}, Landroidx/window/extensions/embedding/SplitRule;->hashCode()I

    move-result v0

    .line 132
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Landroidx/window/extensions/embedding/SplitPinRule;->mIsSticky:Z

    add-int/2addr v1, v2

    .line 133
    .end local v0    # "result":I
    .local v1, "result":I
    return v1
.end method

.method public isSticky()Z
    .registers 2

    .line 60
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/SplitPinRule;->mIsSticky:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SplitPinRule{mTag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 140
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitPinRule;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDefaultSplitAttributes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 141
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitPinRule;->getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIsSticky="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroidx/window/extensions/embedding/SplitPinRule;->mIsSticky:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 139
    return-object v0
.end method
