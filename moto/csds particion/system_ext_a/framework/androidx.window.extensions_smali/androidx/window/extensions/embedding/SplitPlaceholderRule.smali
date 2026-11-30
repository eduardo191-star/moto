.class public Landroidx/window/extensions/embedding/SplitPlaceholderRule;
.super Landroidx/window/extensions/embedding/SplitRule;
.source "SplitPlaceholderRule.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;
    }
.end annotation


# instance fields
.field private final mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private final mFinishPrimaryWithPlaceholder:I

.field private final mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field private final mIsSticky:Z

.field private final mPlaceholderIntent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Landroid/content/Intent;Landroidx/window/extensions/embedding/SplitAttributes;ZILandroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;Ljava/lang/String;)V
    .registers 9
    .param p1, "placeholderIntent"    # Landroid/content/Intent;
    .param p2, "defaultSplitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p3, "isSticky"    # Z
    .param p4, "finishPrimaryWithPlaceholder"    # I
    .param p8, "tag"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            "Landroidx/window/extensions/embedding/SplitAttributes;",
            "ZI",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/app/Activity;",
            ">;",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/content/Intent;",
            ">;",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/view/WindowMetrics;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 74
    .local p5, "activityPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/app/Activity;>;"
    .local p6, "intentPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/content/Intent;>;"
    .local p7, "parentWindowMetricsPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/view/WindowMetrics;>;"
    invoke-direct {p0, p7, p2, p8}, Landroidx/window/extensions/embedding/SplitRule;-><init>(Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/embedding/SplitAttributes;Ljava/lang/String;)V

    .line 75
    iput-boolean p3, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mIsSticky:Z

    .line 76
    iput p4, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mFinishPrimaryWithPlaceholder:I

    .line 77
    iput-object p5, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 78
    iput-object p6, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 79
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mPlaceholderIntent:Landroid/content/Intent;

    .line 80
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6
    .param p1, "o"    # Ljava/lang/Object;

    .line 307
    if-ne p0, p1, :cond_4

    const/4 v0, 0x1

    return v0

    .line 308
    :cond_4
    instance-of v0, p1, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 309
    :cond_a
    invoke-super {p0, p1}, Landroidx/window/extensions/embedding/SplitRule;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    return v1

    .line 311
    :cond_11
    move-object v0, p1

    check-cast v0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    .line 313
    .local v0, "that":Landroidx/window/extensions/embedding/SplitPlaceholderRule;
    iget-boolean v2, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mIsSticky:Z

    iget-boolean v3, v0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mIsSticky:Z

    if-eq v2, v3, :cond_1b

    return v1

    .line 314
    :cond_1b
    iget v2, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mFinishPrimaryWithPlaceholder:I

    iget v3, v0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mFinishPrimaryWithPlaceholder:I

    if-eq v2, v3, :cond_22

    return v1

    .line 315
    :cond_22
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-object v3, v0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-interface {v2, v3}, Landroidx/window/extensions/core/util/function/Predicate;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2d

    return v1

    .line 316
    :cond_2d
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-object v3, v0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-interface {v2, v3}, Landroidx/window/extensions/core/util/function/Predicate;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_38

    return v1

    .line 317
    :cond_38
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mPlaceholderIntent:Landroid/content/Intent;

    iget-object v2, v0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mPlaceholderIntent:Landroid/content/Intent;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method public getFinishPrimaryWithPlaceholder()I
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .line 135
    iget v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mFinishPrimaryWithPlaceholder:I

    return v0
.end method

.method public getFinishPrimaryWithSecondary()I
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x2
        level = 0x1
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 125
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->getFinishPrimaryWithPlaceholder()I

    move-result v0

    return v0
.end method

.method public getPlaceholderIntent()Landroid/content/Intent;
    .registers 2

    .line 105
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mPlaceholderIntent:Landroid/content/Intent;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    .line 322
    invoke-super {p0}, Landroidx/window/extensions/embedding/SplitRule;->hashCode()I

    move-result v0

    .line 323
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-interface {v2}, Landroidx/window/extensions/core/util/function/Predicate;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 324
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-interface {v2}, Landroidx/window/extensions/core/util/function/Predicate;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    .line 325
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mPlaceholderIntent:Landroid/content/Intent;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 326
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mIsSticky:Z

    add-int/2addr v0, v2

    .line 327
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mFinishPrimaryWithPlaceholder:I

    add-int/2addr v1, v2

    .line 328
    .end local v0    # "result":I
    .restart local v1    # "result":I
    return v1
.end method

.method public isSticky()Z
    .registers 2

    .line 113
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mIsSticky:Z

    return v0
.end method

.method public matchesActivity(Landroid/app/Activity;)Z
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;

    .line 88
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-interface {v0, p1}, Landroidx/window/extensions/core/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public matchesIntent(Landroid/content/Intent;)Z
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 97
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-interface {v0, p1}, Landroidx/window/extensions/core/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SplitPlaceholderRule{mTag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 335
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDefaultSplitAttributes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 336
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mActivityPredicate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIsSticky="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mIsSticky:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mFinishPrimaryWithPlaceholder="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->mFinishPrimaryWithPlaceholder:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 334
    return-object v0
.end method
