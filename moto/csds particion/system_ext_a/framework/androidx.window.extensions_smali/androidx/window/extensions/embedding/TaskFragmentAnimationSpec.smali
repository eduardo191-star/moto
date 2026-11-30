.class Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;
.super Ljava/lang/Object;
.source "TaskFragmentAnimationSpec.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec$SettingsObserver;
    }
.end annotation


# static fields
.field private static final CHANGE_ANIMATION_DURATION:I = 0x205

.field private static final CHANGE_ANIMATION_FADE_DURATION:I = 0x50

.field private static final CHANGE_ANIMATION_FADE_OFFSET:I = 0x1e

.field private static final TAG:Ljava/lang/String; = "TaskFragAnimationSpec"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mFastOutExtraSlowInInterpolator:Landroid/view/animation/Interpolator;

.field private final mLinearInterpolator:Landroid/view/animation/LinearInterpolator;

.field private final mTransitionAnimation:Lcom/android/internal/policy/TransitionAnimation;

.field private mTransitionAnimationScaleSetting:F


# direct methods
.method static bridge synthetic -$$Nest$fputmTransitionAnimationScaleSetting(Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;F)V
    .registers 2

    iput p1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mTransitionAnimationScaleSetting:F

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetTransitionAnimationScaleSetting(Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;)F
    .registers 1

    invoke-direct {p0}, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->getTransitionAnimationScaleSetting()F

    move-result p0

    return p0
.end method

.method constructor <init>(Landroid/os/Handler;)V
    .registers 6
    .param p1, "handler"    # Landroid/os/Handler;

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityThread;->getApplication()Landroid/app/Application;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mContext:Landroid/content/Context;

    .line 63
    new-instance v0, Lcom/android/internal/policy/TransitionAnimation;

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mContext:Landroid/content/Context;

    const-string v2, "TaskFragAnimationSpec"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Lcom/android/internal/policy/TransitionAnimation;-><init>(Landroid/content/Context;ZLjava/lang/String;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mTransitionAnimation:Lcom/android/internal/policy/TransitionAnimation;

    .line 65
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/internal/policy/AttributeCache;->init(Landroid/content/Context;)V

    .line 66
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mContext:Landroid/content/Context;

    const v1, 0x10c001a

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mFastOutExtraSlowInInterpolator:Landroid/view/animation/Interpolator;

    .line 68
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mLinearInterpolator:Landroid/view/animation/LinearInterpolator;

    .line 71
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 72
    .local v0, "resolver":Landroid/content/ContentResolver;
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->getTransitionAnimationScaleSetting()F

    move-result v1

    iput v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mTransitionAnimationScaleSetting:F

    .line 73
    nop

    .line 74
    const-string v1, "transition_animation_scale"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    new-instance v2, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec$SettingsObserver;

    invoke-direct {v2, p0, p1}, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec$SettingsObserver;-><init>(Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;Landroid/os/Handler;)V

    .line 73
    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 76
    return-void
.end method

.method static createNoopAnimation(Landroid/view/RemoteAnimationTarget;)Landroid/view/animation/Animation;
    .registers 3
    .param p0, "target"    # Landroid/view/RemoteAnimationTarget;

    .line 82
    iget v0, p0, Landroid/view/RemoteAnimationTarget;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_7

    const/4 v0, 0x0

    goto :goto_9

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    .line 83
    .local v0, "alpha":F
    :goto_9
    new-instance v1, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v1, v0, v0}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    return-object v1
.end method

.method private getTransitionAnimationScaleSetting()F
    .registers 4

    .line 252
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mContext:Landroid/content/Context;

    .line 253
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x10500c3

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getFloat(I)F

    move-result v1

    .line 252
    const-string v2, "transition_animation_scale"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v0

    invoke-static {v0}, Landroid/view/WindowManager;->fixScale(F)F

    move-result v0

    return v0
.end method


# virtual methods
.method createChangeBoundsChangeAnimations(Landroid/view/RemoteAnimationTarget;)[Landroid/view/animation/Animation;
    .registers 23
    .param p1, "target"    # Landroid/view/RemoteAnimationTarget;

    .line 150
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Landroid/view/RemoteAnimationTarget;->startBounds:Landroid/graphics/Rect;

    .line 151
    .local v2, "startBounds":Landroid/graphics/Rect;
    iget-object v3, v1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v3, v3, Landroid/app/ActivityManager$RunningTaskInfo;->configuration:Landroid/content/res/Configuration;

    iget-object v3, v3, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v3}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    .line 152
    .local v3, "parentBounds":Landroid/graphics/Rect;
    iget-object v4, v1, Landroid/view/RemoteAnimationTarget;->screenSpaceBounds:Landroid/graphics/Rect;

    .line 153
    .local v4, "endBounds":Landroid/graphics/Rect;
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    .line 154
    .local v5, "scaleX":F
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    .line 157
    .local v6, "scaleY":F
    const/high16 v7, 0x3f800000    # 1.0f

    div-float v8, v7, v5

    .line 158
    .local v8, "startScaleX":F
    div-float v9, v7, v6

    .line 161
    .local v9, "startScaleY":F
    new-instance v10, Landroid/view/animation/AnimationSet;

    const/4 v11, 0x0

    invoke-direct {v10, v11}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 162
    .local v10, "startSet":Landroid/view/animation/AnimationSet;
    new-instance v12, Landroid/view/animation/AlphaAnimation;

    const/4 v13, 0x0

    invoke-direct {v12, v7, v13}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 163
    .local v12, "startAlpha":Landroid/view/animation/Animation;
    iget-object v14, v0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mLinearInterpolator:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {v12, v14}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 164
    const-wide/16 v14, 0x50

    invoke-virtual {v12, v14, v15}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 165
    const-wide/16 v14, 0x1e

    invoke-virtual {v12, v14, v15}, Landroid/view/animation/Animation;->setStartOffset(J)V

    .line 166
    invoke-virtual {v10, v12}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 167
    new-instance v14, Landroid/view/animation/ScaleAnimation;

    invoke-direct {v14, v8, v8, v9, v9}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    .line 169
    .local v14, "startScale":Landroid/view/animation/Animation;
    iget-object v15, v0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mFastOutExtraSlowInInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {v14, v15}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 170
    move-object/from16 v16, v12

    .end local v12    # "startAlpha":Landroid/view/animation/Animation;
    .local v16, "startAlpha":Landroid/view/animation/Animation;
    const-wide/16 v11, 0x205

    invoke-virtual {v14, v11, v12}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 171
    invoke-virtual {v10, v14}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 172
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v15

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v13

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v11

    .line 173
    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v12

    .line 172
    invoke-virtual {v10, v15, v13, v11, v12}, Landroid/view/animation/AnimationSet;->initialize(IIII)V

    .line 174
    iget v11, v0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mTransitionAnimationScaleSetting:F

    invoke-virtual {v10, v11}, Landroid/view/animation/AnimationSet;->scaleCurrentDuration(F)V

    .line 177
    new-instance v11, Landroid/view/animation/AnimationSet;

    const/4 v12, 0x1

    invoke-direct {v11, v12}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 178
    .local v11, "endSet":Landroid/view/animation/AnimationSet;
    iget-object v13, v0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mFastOutExtraSlowInInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {v11, v13}, Landroid/view/animation/AnimationSet;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 179
    new-instance v13, Landroid/view/animation/ScaleAnimation;

    invoke-direct {v13, v5, v7, v6, v7}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    move-object v7, v13

    .line 180
    .local v7, "endScale":Landroid/view/animation/Animation;
    const-wide/16 v12, 0x205

    invoke-virtual {v7, v12, v13}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 181
    invoke-virtual {v11, v7}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 184
    new-instance v12, Landroid/view/animation/TranslateAnimation;

    iget v13, v2, Landroid/graphics/Rect;->left:I

    iget v15, v4, Landroid/graphics/Rect;->left:I

    sub-int/2addr v13, v15

    int-to-float v13, v13

    iget v15, v2, Landroid/graphics/Rect;->top:I

    iget v1, v4, Landroid/graphics/Rect;->top:I

    sub-int/2addr v15, v1

    int-to-float v1, v15

    const/4 v15, 0x0

    invoke-direct {v12, v13, v15, v1, v15}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    move-object v1, v12

    .line 186
    .local v1, "endTranslate":Landroid/view/animation/Animation;
    const-wide/16 v12, 0x205

    invoke-virtual {v1, v12, v13}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 187
    invoke-virtual {v11, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 189
    new-instance v12, Landroid/graphics/Rect;

    invoke-direct {v12, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 190
    .local v12, "startClip":Landroid/graphics/Rect;
    new-instance v13, Landroid/graphics/Rect;

    invoke-direct {v13, v4}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 191
    .local v13, "endClip":Landroid/graphics/Rect;
    const/4 v15, 0x0

    invoke-virtual {v12, v15, v15}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 192
    invoke-virtual {v13, v15, v15}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 193
    new-instance v15, Landroid/view/animation/ClipRectAnimation;

    invoke-direct {v15, v12, v13}, Landroid/view/animation/ClipRectAnimation;-><init>(Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 194
    .local v15, "clipAnim":Landroid/view/animation/Animation;
    move-object/from16 v17, v4

    move/from16 v20, v5

    const-wide/16 v4, 0x205

    .end local v4    # "endBounds":Landroid/graphics/Rect;
    .end local v5    # "scaleX":F
    .local v17, "endBounds":Landroid/graphics/Rect;
    .local v20, "scaleX":F
    invoke-virtual {v15, v4, v5}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 195
    invoke-virtual {v11, v15}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 196
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v5

    move-object/from16 v18, v1

    .end local v1    # "endTranslate":Landroid/view/animation/Animation;
    .local v18, "endTranslate":Landroid/view/animation/Animation;
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 197
    move-object/from16 v19, v2

    .end local v2    # "startBounds":Landroid/graphics/Rect;
    .local v19, "startBounds":Landroid/graphics/Rect;
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 196
    invoke-virtual {v11, v4, v5, v1, v2}, Landroid/view/animation/AnimationSet;->initialize(IIII)V

    .line 198
    iget v1, v0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mTransitionAnimationScaleSetting:F

    invoke-virtual {v11, v1}, Landroid/view/animation/AnimationSet;->scaleCurrentDuration(F)V

    .line 200
    const/4 v1, 0x2

    new-array v1, v1, [Landroid/view/animation/Animation;

    const/4 v2, 0x0

    aput-object v10, v1, v2

    const/4 v2, 0x1

    aput-object v11, v1, v2

    return-object v1
.end method

.method createChangeBoundsCloseAnimation(Landroid/view/RemoteAnimationTarget;)Landroid/view/animation/Animation;
    .registers 11
    .param p1, "target"    # Landroid/view/RemoteAnimationTarget;

    .line 116
    iget-object v0, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->configuration:Landroid/content/res/Configuration;

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 118
    .local v0, "parentBounds":Landroid/graphics/Rect;
    iget-object v1, p1, Landroid/view/RemoteAnimationTarget;->startBounds:Landroid/graphics/Rect;

    .line 121
    .local v1, "bounds":Landroid/graphics/Rect;
    iget v2, v0, Landroid/graphics/Rect;->top:I

    iget v3, v1, Landroid/graphics/Rect;->top:I

    if-ne v2, v3, :cond_2a

    iget v2, v0, Landroid/graphics/Rect;->bottom:I

    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    if-ne v2, v3, :cond_2a

    .line 123
    const/4 v2, 0x0

    .line 124
    .local v2, "endTop":I
    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget v4, v1, Landroid/graphics/Rect;->left:I

    if-ne v3, v4, :cond_25

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    neg-int v3, v3

    goto :goto_29

    :cond_25
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    .local v3, "endLeft":I
    :goto_29
    goto :goto_3b

    .line 127
    .end local v2    # "endTop":I
    .end local v3    # "endLeft":I
    :cond_2a
    iget v2, v0, Landroid/graphics/Rect;->top:I

    iget v3, v1, Landroid/graphics/Rect;->top:I

    if-ne v2, v3, :cond_36

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    neg-int v2, v2

    goto :goto_3a

    :cond_36
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 128
    .restart local v2    # "endTop":I
    :goto_3a
    const/4 v3, 0x0

    .line 133
    .restart local v3    # "endLeft":I
    :goto_3b
    new-instance v4, Landroid/view/animation/TranslateAnimation;

    int-to-float v5, v3

    int-to-float v6, v2

    const/4 v7, 0x0

    invoke-direct {v4, v7, v5, v7, v6}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 134
    .local v4, "animation":Landroid/view/animation/Animation;
    iget-object v5, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mFastOutExtraSlowInInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {v4, v5}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 135
    const-wide/16 v5, 0x205

    invoke-virtual {v4, v5, v6}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 136
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v6

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v7

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v8

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/view/animation/Animation;->initialize(IIII)V

    .line 137
    iget v5, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mTransitionAnimationScaleSetting:F

    invoke-virtual {v4, v5}, Landroid/view/animation/Animation;->scaleCurrentDuration(F)V

    .line 138
    return-object v4
.end method

.method createChangeBoundsOpenAnimation(Landroid/view/RemoteAnimationTarget;)Landroid/view/animation/Animation;
    .registers 11
    .param p1, "target"    # Landroid/view/RemoteAnimationTarget;

    .line 89
    iget-object v0, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->configuration:Landroid/content/res/Configuration;

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 90
    .local v0, "parentBounds":Landroid/graphics/Rect;
    iget-object v1, p1, Landroid/view/RemoteAnimationTarget;->screenSpaceBounds:Landroid/graphics/Rect;

    .line 93
    .local v1, "bounds":Landroid/graphics/Rect;
    iget v2, v0, Landroid/graphics/Rect;->top:I

    iget v3, v1, Landroid/graphics/Rect;->top:I

    if-ne v2, v3, :cond_2a

    iget v2, v0, Landroid/graphics/Rect;->bottom:I

    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    if-ne v2, v3, :cond_2a

    .line 95
    const/4 v2, 0x0

    .line 96
    .local v2, "startTop":I
    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget v4, v1, Landroid/graphics/Rect;->left:I

    if-ne v3, v4, :cond_25

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    neg-int v3, v3

    goto :goto_29

    :cond_25
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    .local v3, "startLeft":I
    :goto_29
    goto :goto_3b

    .line 99
    .end local v2    # "startTop":I
    .end local v3    # "startLeft":I
    :cond_2a
    iget v2, v0, Landroid/graphics/Rect;->top:I

    iget v3, v1, Landroid/graphics/Rect;->top:I

    if-ne v2, v3, :cond_36

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    neg-int v2, v2

    goto :goto_3a

    :cond_36
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 100
    .restart local v2    # "startTop":I
    :goto_3a
    const/4 v3, 0x0

    .line 105
    .restart local v3    # "startLeft":I
    :goto_3b
    new-instance v4, Landroid/view/animation/TranslateAnimation;

    int-to-float v5, v3

    int-to-float v6, v2

    const/4 v7, 0x0

    invoke-direct {v4, v5, v7, v6, v7}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 106
    .local v4, "animation":Landroid/view/animation/Animation;
    iget-object v5, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mFastOutExtraSlowInInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {v4, v5}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 107
    const-wide/16 v5, 0x205

    invoke-virtual {v4, v5, v6}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 108
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v6

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v7

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v8

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/view/animation/Animation;->initialize(IIII)V

    .line 109
    iget v5, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mTransitionAnimationScaleSetting:F

    invoke-virtual {v4, v5}, Landroid/view/animation/Animation;->scaleCurrentDuration(F)V

    .line 110
    return-object v4
.end method

.method loadCloseAnimation(Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;)Landroid/view/animation/Animation;
    .registers 9
    .param p1, "target"    # Landroid/view/RemoteAnimationTarget;
    .param p2, "wholeAnimationBounds"    # Landroid/graphics/Rect;

    .line 231
    iget v0, p1, Landroid/view/RemoteAnimationTarget;->mode:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    move v0, v1

    .line 233
    .local v0, "isEnter":Z
    iget-boolean v1, p1, Landroid/view/RemoteAnimationTarget;->showBackdrop:Z

    if-eqz v1, :cond_1c

    .line 234
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mTransitionAnimation:Lcom/android/internal/policy/TransitionAnimation;

    if-eqz v0, :cond_14

    .line 235
    const v2, 0x10a00aa

    goto :goto_17

    .line 236
    :cond_14
    const v2, 0x10a00ab

    .line 234
    :goto_17
    invoke-virtual {v1, v2}, Lcom/android/internal/policy/TransitionAnimation;->loadDefaultAnimationRes(I)Landroid/view/animation/Animation;

    move-result-object v1

    .local v1, "animation":Landroid/view/animation/Animation;
    goto :goto_2b

    .line 238
    .end local v1    # "animation":Landroid/view/animation/Animation;
    :cond_1c
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mTransitionAnimation:Lcom/android/internal/policy/TransitionAnimation;

    if-eqz v0, :cond_24

    .line 239
    const v2, 0x10a00ae

    goto :goto_27

    .line 240
    :cond_24
    const v2, 0x10a00af

    .line 238
    :goto_27
    invoke-virtual {v1, v2}, Lcom/android/internal/policy/TransitionAnimation;->loadDefaultAnimationRes(I)Landroid/view/animation/Animation;

    move-result-object v1

    .line 245
    .restart local v1    # "animation":Landroid/view/animation/Animation;
    :goto_2b
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v3

    .line 246
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v5

    .line 245
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/view/animation/Animation;->initialize(IIII)V

    .line 247
    iget v2, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mTransitionAnimationScaleSetting:F

    invoke-virtual {v1, v2}, Landroid/view/animation/Animation;->scaleCurrentDuration(F)V

    .line 248
    return-object v1
.end method

.method loadOpenAnimation(Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;)Landroid/view/animation/Animation;
    .registers 9
    .param p1, "target"    # Landroid/view/RemoteAnimationTarget;
    .param p2, "wholeAnimationBounds"    # Landroid/graphics/Rect;

    .line 206
    iget v0, p1, Landroid/view/RemoteAnimationTarget;->mode:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    move v0, v1

    .line 210
    .local v0, "isEnter":Z
    iget-boolean v1, p1, Landroid/view/RemoteAnimationTarget;->showBackdrop:Z

    if-eqz v1, :cond_1c

    .line 211
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mTransitionAnimation:Lcom/android/internal/policy/TransitionAnimation;

    if-eqz v0, :cond_14

    .line 212
    const v2, 0x10a00ac

    goto :goto_17

    .line 213
    :cond_14
    const v2, 0x10a00ad

    .line 211
    :goto_17
    invoke-virtual {v1, v2}, Lcom/android/internal/policy/TransitionAnimation;->loadDefaultAnimationRes(I)Landroid/view/animation/Animation;

    move-result-object v1

    .local v1, "animation":Landroid/view/animation/Animation;
    goto :goto_2b

    .line 215
    .end local v1    # "animation":Landroid/view/animation/Animation;
    :cond_1c
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mTransitionAnimation:Lcom/android/internal/policy/TransitionAnimation;

    if-eqz v0, :cond_24

    .line 216
    const v2, 0x10a00b0

    goto :goto_27

    .line 217
    :cond_24
    const v2, 0x10a00b1

    .line 215
    :goto_27
    invoke-virtual {v1, v2}, Lcom/android/internal/policy/TransitionAnimation;->loadDefaultAnimationRes(I)Landroid/view/animation/Animation;

    move-result-object v1

    .line 222
    .restart local v1    # "animation":Landroid/view/animation/Animation;
    :goto_2b
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v3

    .line 223
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v5

    .line 222
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/view/animation/Animation;->initialize(IIII)V

    .line 224
    iget v2, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->mTransitionAnimationScaleSetting:F

    invoke-virtual {v1, v2}, Landroid/view/animation/Animation;->scaleCurrentDuration(F)V

    .line 225
    return-object v1
.end method
