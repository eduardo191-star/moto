.class public final Landroidx/window/extensions/embedding/SplitPairRule$Builder;
.super Ljava/lang/Object;
.source "SplitPairRule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/SplitPairRule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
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

.field private mClearTop:Z

.field private mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

.field private mFinishPrimaryWithSecondary:I

.field private mFinishSecondaryWithPrimary:I

.field private mLayoutDirection:I

.field private final mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/view/WindowMetrics;",
            ">;"
        }
    .end annotation
.end field

.field private mSplitRatio:F

.field private mTag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;)V
    .registers 4
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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
            ">;)V"
        }
    .end annotation

    .line 172
    .local p1, "activityPairPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/util/Pair<Landroid/app/Activity;Landroid/app/Activity;>;>;"
    .local p2, "activityIntentPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/util/Pair<Landroid/app/Activity;Landroid/content/Intent;>;>;"
    .local p3, "parentWindowMetricsPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/view/WindowMetrics;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 173
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mActivityPairPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 174
    iput-object p2, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mActivityIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 175
    iput-object p3, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 176
    return-void
.end method

.method public constructor <init>(Ljava/util/function/Predicate;Ljava/util/function/Predicate;Ljava/util/function/Predicate;)V
    .registers 5
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x2
        level = 0x1
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Landroid/util/Pair<",
            "Landroid/app/Activity;",
            "Landroid/app/Activity;",
            ">;>;",
            "Ljava/util/function/Predicate<",
            "Landroid/util/Pair<",
            "Landroid/app/Activity;",
            "Landroid/content/Intent;",
            ">;>;",
            "Ljava/util/function/Predicate<",
            "Landroid/view/WindowMetrics;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 152
    .local p1, "activityPairPredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/util/Pair<Landroid/app/Activity;Landroid/app/Activity;>;>;"
    .local p2, "activityIntentPredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/util/Pair<Landroid/app/Activity;Landroid/content/Intent;>;>;"
    .local p3, "parentWindowMetricsPredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/view/WindowMetrics;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/window/extensions/embedding/SplitPairRule$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Landroidx/window/extensions/embedding/SplitPairRule$Builder$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mActivityPairPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 154
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/window/extensions/embedding/SplitPairRule$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Landroidx/window/extensions/embedding/SplitPairRule$Builder$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mActivityIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 155
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/window/extensions/embedding/SplitPairRule$Builder$$ExternalSyntheticLambda1;

    invoke-direct {v0, p3}, Landroidx/window/extensions/embedding/SplitPairRule$Builder$$ExternalSyntheticLambda1;-><init>(Ljava/util/function/Predicate;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 156
    return-void
.end method


# virtual methods
.method public build()Landroidx/window/extensions/embedding/SplitPairRule;
    .registers 11

    .line 270
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    if-eqz v0, :cond_7

    .line 271
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    goto :goto_20

    .line 275
    :cond_7
    new-instance v0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;

    invoke-direct {v0}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;-><init>()V

    iget v1, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mSplitRatio:F

    .line 273
    invoke-static {v1}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType;->createSplitTypeFromLegacySplitRatio(F)Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->setSplitType(Landroidx/window/extensions/embedding/SplitAttributes$SplitType;)Landroidx/window/extensions/embedding/SplitAttributes$Builder;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mLayoutDirection:I

    .line 274
    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->setLayoutDirection(I)Landroidx/window/extensions/embedding/SplitAttributes$Builder;

    move-result-object v0

    .line 275
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->build()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v0

    :goto_20
    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    .line 276
    new-instance v0, Landroidx/window/extensions/embedding/SplitPairRule;

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    iget v3, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mFinishPrimaryWithSecondary:I

    iget v4, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mFinishSecondaryWithPrimary:I

    iget-boolean v5, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mClearTop:Z

    iget-object v6, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mActivityPairPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-object v7, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mActivityIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-object v8, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-object v9, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mTag:Ljava/lang/String;

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Landroidx/window/extensions/embedding/SplitPairRule;-><init>(Landroidx/window/extensions/embedding/SplitAttributes;IIZLandroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;Ljava/lang/String;)V

    return-object v0
.end method

.method public setDefaultSplitAttributes(Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/embedding/SplitPairRule$Builder;
    .registers 2
    .param p1, "attrs"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .line 215
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    .line 216
    return-object p0
.end method

.method public setFinishPrimaryWithSecondary(I)Landroidx/window/extensions/embedding/SplitPairRule$Builder;
    .registers 2
    .param p1, "finishBehavior"    # I

    .line 237
    iput p1, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mFinishPrimaryWithSecondary:I

    .line 238
    return-object p0
.end method

.method public setFinishSecondaryWithPrimary(I)Landroidx/window/extensions/embedding/SplitPairRule$Builder;
    .registers 2
    .param p1, "finishBehavior"    # I

    .line 244
    iput p1, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mFinishSecondaryWithPrimary:I

    .line 245
    return-object p0
.end method

.method public setLayoutDirection(I)Landroidx/window/extensions/embedding/SplitPairRule$Builder;
    .registers 2
    .param p1, "layoutDirection"    # I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x2
        level = 0x1
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 203
    iput p1, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mLayoutDirection:I

    .line 204
    return-object p0
.end method

.method public setShouldClearTop(Z)Landroidx/window/extensions/embedding/SplitPairRule$Builder;
    .registers 2
    .param p1, "shouldClearTop"    # Z

    .line 251
    iput-boolean p1, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mClearTop:Z

    .line 252
    return-object p0
.end method

.method public setShouldFinishPrimaryWithSecondary(Z)Landroidx/window/extensions/embedding/SplitPairRule$Builder;
    .registers 2
    .param p1, "finishPrimaryWithSecondary"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 224
    return-object p0
.end method

.method public setShouldFinishSecondaryWithPrimary(Z)Landroidx/window/extensions/embedding/SplitPairRule$Builder;
    .registers 2
    .param p1, "finishSecondaryWithPrimary"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 231
    return-object p0
.end method

.method public setSplitRatio(F)Landroidx/window/extensions/embedding/SplitPairRule$Builder;
    .registers 2
    .param p1, "splitRatio"    # F
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x2
        level = 0x1
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 190
    iput p1, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mSplitRatio:F

    .line 191
    return-object p0
.end method

.method public setTag(Ljava/lang/String;)Landroidx/window/extensions/embedding/SplitPairRule$Builder;
    .registers 3
    .param p1, "tag"    # Ljava/lang/String;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .line 261
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitPairRule$Builder;->mTag:Ljava/lang/String;

    .line 262
    return-object p0
.end method
