.class public Landroidx/window/extensions/embedding/SplitPairRule;
.super Landroidx/window/extensions/embedding/SplitRule;
.source "SplitPairRule.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/SplitPairRule$Builder;
    }
.end annotation


# instance fields
.field private final mActivityIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/util/Pair<",
            "Landroid/app/Activity;",
            "Landroid/content/Intent;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mActivityPairPredicate:Landroidx/window/extensions/core/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/util/Pair<",
            "Landroid/app/Activity;",
            "Landroid/app/Activity;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mClearTop:Z

.field private final mFinishPrimaryWithSecondary:I

.field private final mFinishSecondaryWithPrimary:I


# direct methods
.method constructor <init>(Landroidx/window/extensions/embedding/SplitAttributes;IIZLandroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;Ljava/lang/String;)V
    .registers 9
    .param p1, "defaultSplitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p2, "finishPrimaryWithSecondary"    # I
    .param p3, "finishSecondaryWithPrimary"    # I
    .param p4, "clearTop"    # Z
    .param p8, "tag"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/embedding/SplitAttributes;",
            "IIZ",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/util/Pair<",
            "Landroid/app/Activity;",
            "Landroid/app/Activity;",
            ">;>;",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/util/Pair<",
            "Landroid/app/Activity;",
            "Landroid/content/Intent;",
            ">;>;",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/view/WindowMetrics;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 58
    .local p5, "activityPairPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/util/Pair<Landroid/app/Activity;Landroid/app/Activity;>;>;"
    .local p6, "activityIntentPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/util/Pair<Landroid/app/Activity;Landroid/content/Intent;>;>;"
    .local p7, "parentWindowMetricsPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/view/WindowMetrics;>;"
    invoke-direct {p0, p7, p1, p8}, Landroidx/window/extensions/embedding/SplitRule;-><init>(Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/embedding/SplitAttributes;Ljava/lang/String;)V

    .line 59
    iput-object p5, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mActivityPairPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 60
    iput-object p6, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mActivityIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 61
    iput p2, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mFinishPrimaryWithSecondary:I

    .line 62
    iput p3, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mFinishSecondaryWithPrimary:I

    .line 63
    iput-boolean p4, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mClearTop:Z

    .line 64
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 285
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 286
    :cond_4
    instance-of v1, p1, Landroidx/window/extensions/embedding/SplitPairRule;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 287
    :cond_a
    move-object v1, p1

    check-cast v1, Landroidx/window/extensions/embedding/SplitPairRule;

    .line 288
    .local v1, "that":Landroidx/window/extensions/embedding/SplitPairRule;
    invoke-super {p0, p1}, Landroidx/window/extensions/embedding/SplitRule;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mActivityPairPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-object v4, v1, Landroidx/window/extensions/embedding/SplitPairRule;->mActivityPairPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 289
    invoke-interface {v3, v4}, Landroidx/window/extensions/core/util/function/Predicate;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mActivityIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-object v4, v1, Landroidx/window/extensions/embedding/SplitPairRule;->mActivityIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 290
    invoke-interface {v3, v4}, Landroidx/window/extensions/core/util/function/Predicate;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    iget v3, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mFinishPrimaryWithSecondary:I

    iget v4, v1, Landroidx/window/extensions/embedding/SplitPairRule;->mFinishPrimaryWithSecondary:I

    if-ne v3, v4, :cond_3a

    iget v3, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mFinishSecondaryWithPrimary:I

    iget v4, v1, Landroidx/window/extensions/embedding/SplitPairRule;->mFinishSecondaryWithPrimary:I

    if-ne v3, v4, :cond_3a

    iget-boolean v3, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mClearTop:Z

    iget-boolean v4, v1, Landroidx/window/extensions/embedding/SplitPairRule;->mClearTop:Z

    if-ne v3, v4, :cond_3a

    goto :goto_3b

    :cond_3a
    move v0, v2

    .line 288
    :goto_3b
    return v0
.end method

.method public getFinishPrimaryWithSecondary()I
    .registers 2

    .line 93
    iget v0, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mFinishPrimaryWithSecondary:I

    return v0
.end method

.method public getFinishSecondaryWithPrimary()I
    .registers 2

    .line 102
    iget v0, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mFinishSecondaryWithPrimary:I

    return v0
.end method

.method public hashCode()I
    .registers 4

    .line 298
    invoke-super {p0}, Landroidx/window/extensions/embedding/SplitRule;->hashCode()I

    move-result v0

    .line 299
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mActivityPairPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-interface {v2}, Landroidx/window/extensions/core/util/function/Predicate;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 300
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mActivityIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-interface {v2}, Landroidx/window/extensions/core/util/function/Predicate;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    .line 301
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mFinishPrimaryWithSecondary:I

    add-int/2addr v1, v2

    .line 302
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mFinishSecondaryWithPrimary:I

    add-int/2addr v0, v2

    .line 303
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mClearTop:Z

    add-int/2addr v1, v2

    .line 304
    .end local v0    # "result":I
    .restart local v1    # "result":I
    return v1
.end method

.method public matchesActivityIntentPair(Landroid/app/Activity;Landroid/content/Intent;)Z
    .registers 5
    .param p1, "primaryActivity"    # Landroid/app/Activity;
    .param p2, "secondaryActivityIntent"    # Landroid/content/Intent;

    .line 84
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mActivityIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Landroidx/window/extensions/core/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public matchesActivityPair(Landroid/app/Activity;Landroid/app/Activity;)Z
    .registers 5
    .param p1, "primaryActivity"    # Landroid/app/Activity;
    .param p2, "secondaryActivity"    # Landroid/app/Activity;

    .line 73
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mActivityPairPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Landroidx/window/extensions/core/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public shouldClearTop()Z
    .registers 2

    .line 111
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mClearTop:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 310
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SplitPairRule{mTag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 311
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitPairRule;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDefaultSplitAttributes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 312
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitPairRule;->getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mFinishPrimaryWithSecondary="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mFinishPrimaryWithSecondary:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mFinishSecondaryWithPrimary="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mFinishSecondaryWithPrimary:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mClearTop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroidx/window/extensions/embedding/SplitPairRule;->mClearTop:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 310
    return-object v0
.end method
