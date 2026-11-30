.class public final Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;
.super Ljava/lang/Object;
.source "SplitPlaceholderRule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/SplitPlaceholderRule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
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

.field private mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

.field private mFinishPrimaryWithPlaceholder:I

.field private final mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field private mIsSticky:Z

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

.field private final mPlaceholderIntent:Landroid/content/Intent;

.field private mSplitRatio:F

.field private mTag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Intent;Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;)V
    .registers 6
    .param p1, "placeholderIntent"    # Landroid/content/Intent;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/app/Activity;",
            ">;",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/content/Intent;",
            ">;",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroid/view/WindowMetrics;",
            ">;)V"
        }
    .end annotation

    .line 199
    .local p2, "activityPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/app/Activity;>;"
    .local p3, "intentPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/content/Intent;>;"
    .local p4, "parentWindowMetricsPredicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroid/view/WindowMetrics;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 157
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mIsSticky:Z

    .line 158
    const/4 v0, 0x1

    iput v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mFinishPrimaryWithPlaceholder:I

    .line 200
    iput-object p2, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 201
    iput-object p3, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 202
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mPlaceholderIntent:Landroid/content/Intent;

    .line 203
    iput-object p4, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 204
    return-void
.end method

.method public constructor <init>(Landroid/content/Intent;Ljava/util/function/Predicate;Ljava/util/function/Predicate;Ljava/util/function/Predicate;)V
    .registers 6
    .param p1, "placeholderIntent"    # Landroid/content/Intent;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x2
        level = 0x1
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            "Ljava/util/function/Predicate<",
            "Landroid/app/Activity;",
            ">;",
            "Ljava/util/function/Predicate<",
            "Landroid/content/Intent;",
            ">;",
            "Ljava/util/function/Predicate<",
            "Landroid/view/WindowMetrics;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 175
    .local p2, "activityPredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/app/Activity;>;"
    .local p3, "intentPredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/content/Intent;>;"
    .local p4, "parentWindowMetricsPredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/view/WindowMetrics;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 157
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mIsSticky:Z

    .line 158
    const/4 v0, 0x1

    iput v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mFinishPrimaryWithPlaceholder:I

    .line 176
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/window/extensions/embedding/ActivityRule$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Landroidx/window/extensions/embedding/ActivityRule$Builder$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Predicate;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 177
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/window/extensions/embedding/ActivityRule$Builder$$ExternalSyntheticLambda1;

    invoke-direct {v0, p3}, Landroidx/window/extensions/embedding/ActivityRule$Builder$$ExternalSyntheticLambda1;-><init>(Ljava/util/function/Predicate;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 178
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mPlaceholderIntent:Landroid/content/Intent;

    .line 179
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/window/extensions/embedding/SplitPairRule$Builder$$ExternalSyntheticLambda1;

    invoke-direct {v0, p4}, Landroidx/window/extensions/embedding/SplitPairRule$Builder$$ExternalSyntheticLambda1;-><init>(Ljava/util/function/Predicate;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    .line 180
    return-void
.end method


# virtual methods
.method public build()Landroidx/window/extensions/embedding/SplitPlaceholderRule;
    .registers 11

    .line 293
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    if-eqz v0, :cond_7

    .line 294
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    goto :goto_20

    .line 298
    :cond_7
    new-instance v0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;

    invoke-direct {v0}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;-><init>()V

    iget v1, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mSplitRatio:F

    .line 296
    invoke-static {v1}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType;->createSplitTypeFromLegacySplitRatio(F)Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->setSplitType(Landroidx/window/extensions/embedding/SplitAttributes$SplitType;)Landroidx/window/extensions/embedding/SplitAttributes$Builder;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mLayoutDirection:I

    .line 297
    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->setLayoutDirection(I)Landroidx/window/extensions/embedding/SplitAttributes$Builder;

    move-result-object v0

    .line 298
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->build()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v0

    :goto_20
    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    .line 299
    new-instance v0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mPlaceholderIntent:Landroid/content/Intent;

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    iget-boolean v4, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mIsSticky:Z

    iget v5, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mFinishPrimaryWithPlaceholder:I

    iget-object v6, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mActivityPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-object v7, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mIntentPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-object v8, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mParentWindowMetricsPredicate:Landroidx/window/extensions/core/util/function/Predicate;

    iget-object v9, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mTag:Ljava/lang/String;

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Landroidx/window/extensions/embedding/SplitPlaceholderRule;-><init>(Landroid/content/Intent;Landroidx/window/extensions/embedding/SplitAttributes;ZILandroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;Landroidx/window/extensions/core/util/function/Predicate;Ljava/lang/String;)V

    return-object v0
.end method

.method public setDefaultSplitAttributes(Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;
    .registers 2
    .param p1, "attrs"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .line 243
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    .line 244
    return-object p0
.end method

.method public setFinishPrimaryWithPlaceholder(I)Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;
    .registers 2
    .param p1, "finishBehavior"    # I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .line 276
    iput p1, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mFinishPrimaryWithPlaceholder:I

    .line 277
    return-object p0
.end method

.method public setFinishPrimaryWithSecondary(I)Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;
    .registers 3
    .param p1, "finishBehavior"    # I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x2
        level = 0x1
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 263
    if-nez p1, :cond_3

    .line 264
    const/4 p1, 0x1

    .line 266
    :cond_3
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->setFinishPrimaryWithPlaceholder(I)Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;

    move-result-object v0

    return-object v0
.end method

.method public setLayoutDirection(I)Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;
    .registers 2
    .param p1, "layoutDirection"    # I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x2
        level = 0x1
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 231
    iput p1, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mLayoutDirection:I

    .line 232
    return-object p0
.end method

.method public setSplitRatio(F)Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;
    .registers 2
    .param p1, "splitRatio"    # F
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x2
        level = 0x1
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 218
    iput p1, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mSplitRatio:F

    .line 219
    return-object p0
.end method

.method public setSticky(Z)Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;
    .registers 2
    .param p1, "sticky"    # Z

    .line 250
    iput-boolean p1, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mIsSticky:Z

    .line 251
    return-object p0
.end method

.method public setTag(Ljava/lang/String;)Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;
    .registers 3
    .param p1, "tag"    # Ljava/lang/String;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .line 284
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule$Builder;->mTag:Ljava/lang/String;

    .line 285
    return-object p0
.end method
