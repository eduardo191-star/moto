.class public Landroidx/window/extensions/embedding/ActivityRule;
.super Landroidx/window/extensions/embedding/EmbeddingRule;
.source "ActivityRule.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/ActivityRule$Builder;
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

.field private final mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field private final mShouldAlwaysExpand:Z


# direct methods
.method constructor <init>(Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;ZLjava/lang/String;)V
    .registers 5
    .param p3, "shouldAlwaysExpand"    # Z
    .param p4, "tag"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/app/Activity;",
            ">;",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/content/Intent;",
            ">;Z",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 46
    .local p1, "activityPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/app/Activity;>;"
    .local p2, "intentPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/content/Intent;>;"
    invoke-direct {p0, p4}, Landroidx/window/extensions/embedding/EmbeddingRule;-><init>(Ljava/lang/String;)V

    .line 47
    iput-object p1, p0, Landroidx/window/extensions/embedding/ActivityRule;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 48
    iput-object p2, p0, Landroidx/window/extensions/embedding/ActivityRule;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 49
    iput-boolean p3, p0, Landroidx/window/extensions/embedding/ActivityRule;->mShouldAlwaysExpand:Z

    .line 50
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 145
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 146
    :cond_4
    instance-of v1, p1, Landroidx/window/extensions/embedding/ActivityRule;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 147
    :cond_a
    move-object v1, p1

    check-cast v1, Landroidx/window/extensions/embedding/ActivityRule;

    .line 148
    .local v1, "that":Landroidx/window/extensions/embedding/ActivityRule;
    invoke-super {p0, p1}, Landroidx/window/extensions/embedding/EmbeddingRule;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    iget-boolean v3, p0, Landroidx/window/extensions/embedding/ActivityRule;->mShouldAlwaysExpand:Z

    iget-boolean v4, v1, Landroidx/window/extensions/embedding/ActivityRule;->mShouldAlwaysExpand:Z

    if-ne v3, v4, :cond_2e

    iget-object v3, p0, Landroidx/window/extensions/embedding/ActivityRule;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-object v4, v1, Landroidx/window/extensions/embedding/ActivityRule;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 150
    invoke-interface {v3, v4}, Landroidx/window/extensions/core/util/function/Predicate;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    iget-object v3, p0, Landroidx/window/extensions/embedding/ActivityRule;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-object v4, v1, Landroidx/window/extensions/embedding/ActivityRule;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 151
    invoke-interface {v3, v4}, Landroidx/window/extensions/core/util/function/Predicate;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    goto :goto_2f

    :cond_2e
    move v0, v2

    .line 148
    :goto_2f
    return v0
.end method

.method public hashCode()I
    .registers 4

    .line 156
    invoke-super {p0}, Landroidx/window/extensions/embedding/EmbeddingRule;->hashCode()I

    move-result v0

    .line 157
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/ActivityRule;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-interface {v2}, Landroidx/window/extensions/core/util/function/Predicate;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 158
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/ActivityRule;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-interface {v2}, Landroidx/window/extensions/core/util/function/Predicate;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    .line 159
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Landroidx/window/extensions/embedding/ActivityRule;->mShouldAlwaysExpand:Z

    add-int/2addr v1, v2

    .line 160
    .end local v0    # "result":I
    .restart local v1    # "result":I
    return v1
.end method

.method public matchesActivity(Landroid/app/Activity;)Z
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;

    .line 58
    iget-object v0, p0, Landroidx/window/extensions/embedding/ActivityRule;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-interface {v0, p1}, Landroidx/window/extensions/core/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public matchesIntent(Landroid/content/Intent;)Z
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 67
    iget-object v0, p0, Landroidx/window/extensions/embedding/ActivityRule;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    invoke-interface {v0, p1}, Landroidx/window/extensions/core/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public shouldAlwaysExpand()Z
    .registers 2

    .line 75
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/ActivityRule;->mShouldAlwaysExpand:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 166
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ActivityRule{mTag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/window/extensions/embedding/ActivityRule;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "mShouldAlwaysExpand="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroidx/window/extensions/embedding/ActivityRule;->mShouldAlwaysExpand:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
