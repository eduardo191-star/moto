.class Lcom/android/server/wm/TaskFragment$ConfigOverrideHint;
.super Ljava/lang/Object;
.source "TaskFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/wm/TaskFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ConfigOverrideHint"
.end annotation


# instance fields
.field mParentAppBoundsOverride:Landroid/graphics/Rect;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field mTmpCompatInsets:Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field mTmpOverrideConfigOrientation:I

.field mTmpOverrideDisplayInfo:Landroid/view/DisplayInfo;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field mUseOverrideInsetsForConfig:Z


# direct methods
.method constructor <init>()V
    .registers 1

    .line 2286
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method resetTmpOverrides()V
    .registers 2

    .line 2321
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/wm/TaskFragment$ConfigOverrideHint;->mTmpOverrideDisplayInfo:Landroid/view/DisplayInfo;

    .line 2322
    iput-object v0, p0, Lcom/android/server/wm/TaskFragment$ConfigOverrideHint;->mTmpCompatInsets:Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;

    .line 2323
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/wm/TaskFragment$ConfigOverrideHint;->mTmpOverrideConfigOrientation:I

    .line 2324
    return-void
.end method

.method resolveTmpOverrides(Lcom/android/server/wm/DisplayContent;Landroid/content/res/Configuration;Z)V
    .registers 13
    .param p1, "dc"    # Lcom/android/server/wm/DisplayContent;
    .param p2, "parentConfig"    # Landroid/content/res/Configuration;
    .param p3, "isFixedRotationTransforming"    # Z

    .line 2295
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p2, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v1}, Landroid/app/WindowConfiguration;->getAppBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Lcom/android/server/wm/TaskFragment$ConfigOverrideHint;->mParentAppBoundsOverride:Landroid/graphics/Rect;

    .line 2297
    iget-boolean v0, p0, Lcom/android/server/wm/TaskFragment$ConfigOverrideHint;->mUseOverrideInsetsForConfig:Z

    if-eqz v0, :cond_5a

    if-eqz p1, :cond_5a

    .line 2301
    iget-object v0, p2, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getRotation()I

    move-result v0

    .line 2302
    .local v0, "rotation":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_22

    if-nez p3, :cond_22

    .line 2303
    invoke-virtual {p1}, Lcom/android/server/wm/DisplayContent;->getRotation()I

    move-result v0

    .line 2305
    :cond_22
    const/4 v1, 0x1

    if-eq v0, v1, :cond_28

    const/4 v2, 0x3

    if-ne v0, v2, :cond_29

    :cond_28
    goto :goto_2b

    :cond_29
    const/4 v2, 0x0

    goto :goto_2c

    :goto_2b
    move v2, v1

    .line 2306
    .local v2, "rotated":Z
    :goto_2c
    if-eqz v2, :cond_31

    iget v3, p1, Lcom/android/server/wm/DisplayContent;->mBaseDisplayHeight:I

    goto :goto_33

    :cond_31
    iget v3, p1, Lcom/android/server/wm/DisplayContent;->mBaseDisplayWidth:I

    .line 2307
    .local v3, "dw":I
    :goto_33
    if-eqz v2, :cond_38

    iget v4, p1, Lcom/android/server/wm/DisplayContent;->mBaseDisplayWidth:I

    goto :goto_3a

    :cond_38
    iget v4, p1, Lcom/android/server/wm/DisplayContent;->mBaseDisplayHeight:I

    .line 2308
    .local v4, "dh":I
    :goto_3a
    invoke-virtual {p1}, Lcom/android/server/wm/DisplayContent;->getDisplayPolicy()Lcom/android/server/wm/DisplayPolicy;

    move-result-object v5

    .line 2309
    invoke-virtual {v5, v0, v3, v4}, Lcom/android/server/wm/DisplayPolicy;->getDecorInsetsInfo(III)Lcom/android/server/wm/DisplayPolicy$DecorInsets$Info;

    move-result-object v5

    .line 2310
    .local v5, "decorInsets":Lcom/android/server/wm/DisplayPolicy$DecorInsets$Info;
    iget-object v6, v5, Lcom/android/server/wm/DisplayPolicy$DecorInsets$Info;->mOverrideConfigFrame:Landroid/graphics/Rect;

    .line 2311
    .local v6, "stableBounds":Landroid/graphics/Rect;
    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v7

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v8

    if-le v7, v8, :cond_50

    .line 2312
    const/4 v1, 0x2

    goto :goto_51

    :cond_50
    nop

    :goto_51
    iput v1, p0, Lcom/android/server/wm/TaskFragment$ConfigOverrideHint;->mTmpOverrideConfigOrientation:I

    .line 2313
    iget-object v1, v5, Lcom/android/server/wm/DisplayPolicy$DecorInsets$Info;->mOverrideNonDecorInsets:Landroid/graphics/Rect;

    invoke-static {v1}, Landroid/graphics/Insets;->of(Landroid/graphics/Rect;)Landroid/graphics/Insets;

    move-result-object v0

    .line 2314
    .end local v2    # "rotated":Z
    .end local v3    # "dw":I
    .end local v4    # "dh":I
    .end local v5    # "decorInsets":Lcom/android/server/wm/DisplayPolicy$DecorInsets$Info;
    .end local v6    # "stableBounds":Landroid/graphics/Rect;
    .local v0, "insets":Landroid/graphics/Insets;
    goto :goto_5c

    .line 2315
    .end local v0    # "insets":Landroid/graphics/Insets;
    :cond_5a
    sget-object v0, Landroid/graphics/Insets;->NONE:Landroid/graphics/Insets;

    .line 2317
    .restart local v0    # "insets":Landroid/graphics/Insets;
    :goto_5c
    iget-object v1, p0, Lcom/android/server/wm/TaskFragment$ConfigOverrideHint;->mParentAppBoundsOverride:Landroid/graphics/Rect;

    invoke-virtual {v1, v0}, Landroid/graphics/Rect;->inset(Landroid/graphics/Insets;)V

    .line 2318
    return-void
.end method
