.class Lcom/android/server/wm/TaskLaunchParamsModifier;
.super Ljava/lang/Object;
.source "TaskLaunchParamsModifier.java"

# interfaces
.implements Lcom/android/server/wm/LaunchParamsController$LaunchParamsModifier;


# static fields
.field private static final BOUNDS_CONFLICT_THRESHOLD:I = 0x4

.field private static final CASCADING_OFFSET_DP:I = 0x4b

.field private static final DEBUG:Z = false

.field private static final EPSILON:I = 0x2

.field private static final MINIMAL_STEP:I = 0x1

.field private static final STEP_DENOMINATOR:I = 0x10

.field private static final TAG:Ljava/lang/String; = "ActivityTaskManager"


# instance fields
.field private mLogBuilder:Ljava/lang/StringBuilder;

.field private final mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

.field private final mTmpBounds:Landroid/graphics/Rect;

.field private final mTmpDirections:[I

.field private mTmpDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

.field private final mTmpStableBounds:Landroid/graphics/Rect;


# direct methods
.method public static synthetic $r8$lambda$KZI_3ccMGutdSalJhMt1ed153yY(ILcom/android/server/wm/TaskDisplayArea;)Lcom/android/server/wm/TaskDisplayArea;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wm/TaskLaunchParamsModifier;->lambda$getPreferredLaunchTaskDisplayArea$1(ILcom/android/server/wm/TaskDisplayArea;)Lcom/android/server/wm/TaskDisplayArea;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$TjxGreTpw9xhmmPZAU-spdevuA4(Ljava/util/List;Lcom/android/server/wm/Task;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wm/TaskLaunchParamsModifier;->lambda$adjustBoundsToAvoidConflictInDisplayArea$2(Ljava/util/List;Lcom/android/server/wm/Task;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cOwEsqAlVxZJC8Bgaj_hUt2vkL8(Lcom/android/server/wm/TaskLaunchParamsModifier;IILcom/android/server/wm/TaskDisplayArea;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wm/TaskLaunchParamsModifier;->lambda$calculate$0(IILcom/android/server/wm/TaskDisplayArea;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/android/server/wm/ActivityTaskSupervisor;)V
    .registers 3
    .param p1, "supervisor"    # Lcom/android/server/wm/ActivityTaskSupervisor;

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    .line 87
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpStableBounds:Landroid/graphics/Rect;

    .line 88
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDirections:[I

    .line 95
    iput-object p1, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    .line 96
    return-void
.end method

.method private adjustBoundsToAvoidConflictInDisplayArea(Lcom/android/server/wm/TaskDisplayArea;Landroid/graphics/Rect;)V
    .registers 6
    .param p1, "displayArea"    # Lcom/android/server/wm/TaskDisplayArea;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "inOutBounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 845
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 846
    .local v0, "taskBoundsToCheck":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    new-instance v1, Lcom/android/server/wm/TaskLaunchParamsModifier$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Lcom/android/server/wm/TaskLaunchParamsModifier$$ExternalSyntheticLambda2;-><init>(Ljava/util/List;)V

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lcom/android/server/wm/WindowContainer;->forAllRootTasks(Ljava/util/function/Consumer;Z)V

    .line 855
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {p0, v1, v0, p2}, Lcom/android/server/wm/TaskLaunchParamsModifier;->adjustBoundsToAvoidConflict(Landroid/graphics/Rect;Ljava/util/List;Landroid/graphics/Rect;)V

    .line 856
    return-void
.end method

.method private adjustBoundsToFitInDisplayArea(Lcom/android/server/wm/TaskDisplayArea;Landroid/content/pm/ActivityInfo$WindowLayout;Landroid/graphics/Rect;)V
    .registers 5
    .param p1, "displayArea"    # Lcom/android/server/wm/TaskDisplayArea;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "layout"    # Landroid/content/pm/ActivityInfo$WindowLayout;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "inOutBounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 825
    iget-object v0, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v0}, Lcom/android/server/wm/ConfigurationContainer;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 826
    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v0

    .line 827
    .local v0, "layoutDirection":I
    invoke-static {p1, v0, p2, p3}, Lcom/android/server/wm/LaunchParamsUtil;->adjustBoundsToFitInDisplayArea(Lcom/android/server/wm/TaskDisplayArea;ILandroid/content/pm/ActivityInfo$WindowLayout;Landroid/graphics/Rect;)V

    .line 829
    return-void
.end method

.method private appendLog(Ljava/lang/String;)V
    .registers 2
    .param p1, "log"    # Ljava/lang/String;

    .line 1015
    return-void
.end method

.method private boundsConflict(Ljava/util/List;Landroid/graphics/Rect;)Z
    .registers 13
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "candidateBounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;",
            "Landroid/graphics/Rect;",
            ")Z"
        }
    .end annotation

    .line 957
    .local p1, "taskBoundsToCheck":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    .line 958
    .local v1, "taskBounds":Landroid/graphics/Rect;
    iget v3, v1, Landroid/graphics/Rect;->left:I

    iget v4, p2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    const/4 v4, 0x4

    const/4 v5, 0x1

    if-ge v3, v4, :cond_20

    move v3, v5

    goto :goto_21

    :cond_20
    move v3, v2

    .line 960
    .local v3, "leftClose":Z
    :goto_21
    iget v6, v1, Landroid/graphics/Rect;->top:I

    iget v7, p2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    if-ge v6, v4, :cond_2e

    move v6, v5

    goto :goto_2f

    :cond_2e
    move v6, v2

    .line 962
    .local v6, "topClose":Z
    :goto_2f
    iget v7, v1, Landroid/graphics/Rect;->right:I

    iget v8, p2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    if-ge v7, v4, :cond_3c

    move v7, v5

    goto :goto_3d

    :cond_3c
    move v7, v2

    .line 964
    .local v7, "rightClose":Z
    :goto_3d
    iget v8, v1, Landroid/graphics/Rect;->bottom:I

    iget v9, p2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    if-ge v8, v4, :cond_49

    move v2, v5

    .line 967
    .local v2, "bottomClose":Z
    :cond_49
    if-eqz v3, :cond_4d

    if-nez v6, :cond_59

    :cond_4d
    if-eqz v3, :cond_51

    if-nez v2, :cond_59

    :cond_51
    if-eqz v7, :cond_55

    if-nez v6, :cond_59

    :cond_55
    if-eqz v7, :cond_5a

    if-eqz v2, :cond_5a

    .line 969
    :cond_59
    return v5

    .line 971
    .end local v1    # "taskBounds":Landroid/graphics/Rect;
    .end local v2    # "bottomClose":Z
    .end local v3    # "leftClose":Z
    .end local v6    # "topClose":Z
    .end local v7    # "rightClose":Z
    :cond_5a
    goto :goto_4

    .line 973
    :cond_5b
    return v2
.end method

.method private calculate(Lcom/android/server/wm/Task;Landroid/content/pm/ActivityInfo$WindowLayout;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;Lcom/android/server/wm/ActivityStarter$Request;ILcom/android/server/wm/LaunchParamsController$LaunchParams;Lcom/android/server/wm/LaunchParamsController$LaunchParams;)I
    .registers 40
    .param p1, "task"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "layout"    # Landroid/content/pm/ActivityInfo$WindowLayout;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "activity"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "source"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "options"    # Landroid/app/ActivityOptions;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "request"    # Lcom/android/server/wm/ActivityStarter$Request;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "phase"    # I
    .param p8, "currentParams"    # Lcom/android/server/wm/LaunchParamsController$LaunchParams;
    .param p9, "outParams"    # Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    .line 115
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    move/from16 v12, p7

    move-object/from16 v13, p8

    move-object/from16 v14, p9

    if-eqz v8, :cond_21

    .line 116
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/Task;->getRootActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    if-nez v0, :cond_1b

    move-object/from16 v0, p3

    goto :goto_1f

    :cond_1b
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/Task;->getRootActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    :goto_1f
    move-object v15, v0

    .local v0, "root":Lcom/android/server/wm/ActivityRecord;
    goto :goto_24

    .line 118
    .end local v0    # "root":Lcom/android/server/wm/ActivityRecord;
    :cond_21
    move-object/from16 v0, p3

    move-object v15, v0

    .line 121
    .local v15, "root":Lcom/android/server/wm/ActivityRecord;
    :goto_24
    const/16 v16, 0x0

    if-nez v15, :cond_2b

    if-eqz v12, :cond_2b

    .line 129
    return v16

    .line 133
    :cond_2b
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p5

    move-object/from16 v3, p4

    move-object/from16 v4, p8

    move-object/from16 v5, p3

    move-object/from16 v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wm/TaskLaunchParamsModifier;->getPreferredLaunchTaskDisplayArea(Lcom/android/server/wm/Task;Landroid/app/ActivityOptions;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/LaunchParamsController$LaunchParams;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityStarter$Request;)Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v6

    .line 135
    .local v6, "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    iput-object v6, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 136
    iget-object v5, v6, Lcom/android/server/wm/TaskDisplayArea;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 143
    .local v5, "display":Lcom/android/server/wm/DisplayContent;
    const/4 v4, 0x2

    if-nez v12, :cond_45

    .line 144
    return v4

    .line 152
    :cond_45
    if-eqz v11, :cond_4c

    invoke-virtual/range {p5 .. p5}, Landroid/app/ActivityOptions;->getLaunchWindowingMode()I

    move-result v0

    goto :goto_4e

    .line 153
    :cond_4c
    move/from16 v0, v16

    :goto_4e
    nop

    .line 157
    .local v0, "launchMode":I
    if-nez v0, :cond_5f

    .line 158
    invoke-direct {v7, v5, v6, v10}, Lcom/android/server/wm/TaskLaunchParamsModifier;->canInheritWindowingModeFromSource(Lcom/android/server/wm/DisplayContent;Lcom/android/server/wm/TaskDisplayArea;Lcom/android/server/wm/ActivityRecord;)Z

    move-result v1

    if-eqz v1, :cond_5f

    .line 162
    invoke-virtual/range {p4 .. p4}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v0

    .line 172
    :cond_5f
    if-nez v0, :cond_75

    if-eqz v8, :cond_75

    .line 173
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowContainer;->getTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v1

    if-ne v1, v6, :cond_75

    .line 174
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/TaskFragment;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v1

    iget-boolean v1, v1, Lcom/android/server/wm/Task;->mReparentLeafTaskIfRelaunch:Z

    if-nez v1, :cond_75

    .line 175
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v0

    .line 183
    :cond_75
    const/4 v1, 0x0

    .line 187
    .local v1, "hasInitialBounds":Z
    const/4 v2, 0x0

    .line 190
    .local v2, "hasInitialBoundsForSuggestedDisplayAreaInFreeformWindow":Z
    nop

    .line 191
    invoke-direct {v7, v6, v0}, Lcom/android/server/wm/TaskLaunchParamsModifier;->canCalculateBoundsForFullscreenTask(Lcom/android/server/wm/TaskDisplayArea;I)Z

    move-result v17

    .line 192
    .local v17, "canCalculateBoundsForFullscreenTask":Z
    nop

    .line 193
    invoke-direct {v7, v6, v0}, Lcom/android/server/wm/TaskLaunchParamsModifier;->canApplyFreeformWindowPolicy(Lcom/android/server/wm/TaskDisplayArea;I)Z

    move-result v18

    .line 194
    .local v18, "canApplyFreeformWindowPolicy":Z
    if-eqz v9, :cond_8a

    if-nez v18, :cond_87

    if-eqz v17, :cond_8a

    :cond_87
    const/16 v19, 0x1

    goto :goto_8c

    :cond_8a
    move/from16 v19, v16

    .line 196
    .local v19, "canApplyWindowLayout":Z
    :goto_8c
    iget-object v3, v7, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    .line 197
    invoke-virtual {v3, v11}, Lcom/android/server/wm/ActivityTaskSupervisor;->canUseActivityOptionsLaunchBounds(Landroid/app/ActivityOptions;)Z

    move-result v3

    nop

    if-eqz v3, :cond_a1

    if-nez v18, :cond_9f

    .line 199
    invoke-direct {v7, v0}, Lcom/android/server/wm/TaskLaunchParamsModifier;->canApplyPipWindowPolicy(I)Z

    move-result v3

    if-nez v3, :cond_9f

    if-eqz v17, :cond_a1

    :cond_9f
    const/4 v3, 0x1

    goto :goto_a3

    :cond_a1
    move/from16 v3, v16

    :goto_a3
    move/from16 v21, v3

    .line 202
    .local v21, "canApplyBoundsFromActivityOptions":Z
    if-eqz v21, :cond_c1

    .line 203
    const/4 v1, 0x1

    .line 206
    if-nez v0, :cond_af

    if-eqz v18, :cond_af

    .line 207
    const/16 v22, 0x5

    goto :goto_b1

    .line 208
    :cond_af
    move/from16 v22, v0

    :goto_b1
    move/from16 v0, v22

    .line 209
    iget-object v4, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    invoke-virtual/range {p5 .. p5}, Landroid/app/ActivityOptions;->getLaunchBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    move/from16 v24, v1

    move/from16 v25, v2

    goto :goto_109

    .line 211
    :cond_c1
    if-eqz v19, :cond_eb

    .line 212
    iget-object v3, v7, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    iget-object v4, v13, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v3, v4}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 213
    iget-object v3, v7, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    invoke-direct {v7, v6, v15, v9, v3}, Lcom/android/server/wm/TaskLaunchParamsModifier;->getLayoutBounds(Lcom/android/server/wm/TaskDisplayArea;Lcom/android/server/wm/ActivityRecord;Landroid/content/pm/ActivityInfo$WindowLayout;Landroid/graphics/Rect;)V

    .line 214
    iget-object v3, v7, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_105

    .line 215
    if-eqz v18, :cond_db

    const/4 v3, 0x5

    goto :goto_dc

    :cond_db
    move v3, v0

    :goto_dc
    move v0, v3

    .line 216
    iget-object v3, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    iget-object v4, v7, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    invoke-virtual {v3, v4}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 217
    const/4 v1, 0x1

    .line 218
    const/4 v2, 0x1

    move/from16 v24, v1

    move/from16 v25, v2

    goto :goto_109

    .line 223
    :cond_eb
    const/4 v3, 0x6

    if-ne v0, v3, :cond_105

    if-eqz v11, :cond_105

    .line 224
    invoke-virtual/range {p5 .. p5}, Landroid/app/ActivityOptions;->getLaunchBounds()Landroid/graphics/Rect;

    move-result-object v3

    if-eqz v3, :cond_105

    .line 227
    iget-object v3, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    invoke-virtual/range {p5 .. p5}, Landroid/app/ActivityOptions;->getLaunchBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 228
    const/4 v1, 0x1

    move/from16 v24, v1

    move/from16 v25, v2

    goto :goto_109

    .line 243
    :cond_105
    move/from16 v24, v1

    move/from16 v25, v2

    .end local v1    # "hasInitialBounds":Z
    .end local v2    # "hasInitialBoundsForSuggestedDisplayAreaInFreeformWindow":Z
    .local v24, "hasInitialBounds":Z
    .local v25, "hasInitialBoundsForSuggestedDisplayAreaInFreeformWindow":Z
    :goto_109
    const/4 v1, 0x0

    .line 248
    .local v1, "fullyResolvedCurrentParam":Z
    invoke-virtual/range {p8 .. p8}, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_156

    if-nez v24, :cond_156

    iget-object v2, v13, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    nop

    if-eqz v2, :cond_126

    iget-object v2, v13, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 250
    invoke-virtual {v2}, Lcom/android/server/wm/TaskDisplayArea;->getDisplayId()I

    move-result v2

    .line 251
    invoke-virtual {v5}, Lcom/android/server/wm/DisplayContent;->getDisplayId()I

    move-result v3

    if-ne v2, v3, :cond_124

    goto :goto_126

    :cond_124
    const/4 v3, 0x5

    goto :goto_157

    .line 254
    :cond_126
    :goto_126
    invoke-virtual/range {p8 .. p8}, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->hasWindowingMode()Z

    move-result v2

    if-eqz v2, :cond_13f

    .line 255
    invoke-virtual {v6}, Lcom/android/server/wm/ConfigurationContainer;->inFreeformWindowingMode()Z

    move-result v2

    if-eqz v2, :cond_13d

    .line 256
    iget v0, v13, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mWindowingMode:I

    .line 257
    const/4 v3, 0x5

    if-eq v0, v3, :cond_139

    const/4 v2, 0x1

    goto :goto_13b

    :cond_139
    move/from16 v2, v16

    :goto_13b
    move v1, v2

    goto :goto_140

    .line 255
    :cond_13d
    const/4 v3, 0x5

    goto :goto_140

    .line 254
    :cond_13f
    const/4 v3, 0x5

    .line 263
    :goto_140
    iget-object v2, v13, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_153

    .line 266
    iget-object v2, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    iget-object v4, v13, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v2, v4}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 267
    const/4 v1, 0x1

    .line 268
    move/from16 v23, v1

    goto :goto_159

    .line 263
    :cond_153
    move/from16 v23, v1

    goto :goto_159

    .line 248
    :cond_156
    const/4 v3, 0x5

    .line 284
    :goto_157
    move/from16 v23, v1

    .end local v1    # "fullyResolvedCurrentParam":Z
    .local v23, "fullyResolvedCurrentParam":Z
    :goto_159
    const/16 v26, 0x0

    .line 285
    .local v26, "hasInitialBoundsForSuggestedDisplayAreaInFreeformMode":Z
    invoke-virtual {v6}, Lcom/android/server/wm/ConfigurationContainer;->inFreeformWindowingMode()Z

    move-result v1

    if-eqz v1, :cond_1b8

    .line 286
    const/4 v4, 0x2

    if-ne v0, v4, :cond_16a

    move-object/from16 v29, v5

    move-object/from16 v20, v6

    const/4 v10, 0x1

    goto :goto_1bd

    .line 288
    :cond_16a
    invoke-virtual {v15}, Lcom/android/server/wm/ActivityRecord;->isResizeable()Z

    move-result v1

    if-nez v1, :cond_1b2

    .line 289
    invoke-direct {v7, v15, v6, v11}, Lcom/android/server/wm/TaskLaunchParamsModifier;->shouldLaunchUnresizableAppInFreeform(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/TaskDisplayArea;Landroid/app/ActivityOptions;)Z

    move-result v1

    if-eqz v1, :cond_1a5

    .line 290
    const/16 v22, 0x5

    .line 291
    .end local v0    # "launchMode":I
    .local v22, "launchMode":I
    iget-object v0, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_19d

    .line 292
    iget-object v2, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    move-object/from16 v0, p0

    move-object v1, v15

    move-object/from16 v27, v2

    move-object v2, v6

    const/4 v10, 0x1

    move-object/from16 v3, p2

    move/from16 v4, v22

    move-object/from16 v29, v5

    .end local v5    # "display":Lcom/android/server/wm/DisplayContent;
    .local v29, "display":Lcom/android/server/wm/DisplayContent;
    move/from16 v5, v24

    move-object/from16 v20, v6

    .end local v6    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .local v20, "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    move-object/from16 v6, v27

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wm/TaskLaunchParamsModifier;->getTaskBounds(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/TaskDisplayArea;Landroid/content/pm/ActivityInfo$WindowLayout;IZLandroid/graphics/Rect;)V

    .line 294
    const/16 v26, 0x1

    move/from16 v6, v22

    goto :goto_1be

    .line 291
    .end local v20    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .end local v29    # "display":Lcom/android/server/wm/DisplayContent;
    .restart local v5    # "display":Lcom/android/server/wm/DisplayContent;
    .restart local v6    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    :cond_19d
    move-object/from16 v29, v5

    move-object/from16 v20, v6

    const/4 v10, 0x1

    .end local v5    # "display":Lcom/android/server/wm/DisplayContent;
    .end local v6    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .restart local v20    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .restart local v29    # "display":Lcom/android/server/wm/DisplayContent;
    move/from16 v6, v22

    goto :goto_1be

    .line 298
    .end local v20    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .end local v22    # "launchMode":I
    .end local v29    # "display":Lcom/android/server/wm/DisplayContent;
    .restart local v0    # "launchMode":I
    .restart local v5    # "display":Lcom/android/server/wm/DisplayContent;
    .restart local v6    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    :cond_1a5
    move-object/from16 v29, v5

    move-object/from16 v20, v6

    const/4 v10, 0x1

    .end local v5    # "display":Lcom/android/server/wm/DisplayContent;
    .end local v6    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .restart local v20    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .restart local v29    # "display":Lcom/android/server/wm/DisplayContent;
    const/4 v0, 0x1

    .line 299
    iget-object v1, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->setEmpty()V

    move v6, v0

    goto :goto_1be

    .line 288
    .end local v20    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .end local v29    # "display":Lcom/android/server/wm/DisplayContent;
    .restart local v5    # "display":Lcom/android/server/wm/DisplayContent;
    .restart local v6    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    :cond_1b2
    move-object/from16 v29, v5

    move-object/from16 v20, v6

    const/4 v10, 0x1

    .end local v5    # "display":Lcom/android/server/wm/DisplayContent;
    .end local v6    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .restart local v20    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .restart local v29    # "display":Lcom/android/server/wm/DisplayContent;
    goto :goto_1bd

    .line 285
    .end local v20    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .end local v29    # "display":Lcom/android/server/wm/DisplayContent;
    .restart local v5    # "display":Lcom/android/server/wm/DisplayContent;
    .restart local v6    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    :cond_1b8
    move-object/from16 v29, v5

    move-object/from16 v20, v6

    const/4 v10, 0x1

    .line 307
    :goto_1bd
    move v6, v0

    .end local v0    # "launchMode":I
    .end local v5    # "display":Lcom/android/server/wm/DisplayContent;
    .local v6, "launchMode":I
    .restart local v20    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .restart local v29    # "display":Lcom/android/server/wm/DisplayContent;
    :goto_1be
    nop

    .line 308
    nop

    .line 307
    invoke-virtual/range {v20 .. v20}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v0

    if-ne v6, v0, :cond_1cf

    .line 308
    invoke-direct {v7, v8, v6}, Lcom/android/server/wm/TaskLaunchParamsModifier;->shouldUpdateExistingTaskWindowingMode(Lcom/android/server/wm/Task;I)Z

    move-result v0

    if-nez v0, :cond_1cf

    .line 309
    move/from16 v0, v16

    goto :goto_1d0

    :cond_1cf
    move v0, v6

    :goto_1d0
    iput v0, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mWindowingMode:I

    .line 311
    if-ne v12, v10, :cond_1d6

    .line 312
    const/4 v5, 0x2

    return v5

    .line 317
    :cond_1d6
    const/4 v5, 0x2

    if-eqz v6, :cond_1db

    move v0, v6

    goto :goto_1df

    .line 318
    :cond_1db
    invoke-virtual/range {v20 .. v20}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v0

    :goto_1df
    move v4, v0

    .line 319
    .local v4, "resolvedMode":I
    move-object/from16 v22, v20

    .line 322
    .local v22, "taskDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    nop

    nop

    if-eqz v11, :cond_201

    invoke-virtual/range {p5 .. p5}, Landroid/app/ActivityOptions;->getLaunchTaskDisplayArea()Landroid/window/WindowContainerToken;

    move-result-object v0

    if-nez v0, :cond_1f4

    .line 323
    invoke-virtual/range {p5 .. p5}, Landroid/app/ActivityOptions;->getLaunchTaskDisplayAreaFeatureId()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1f4

    goto :goto_201

    .line 362
    :cond_1f4
    move/from16 v28, v4

    move v8, v5

    move-object/from16 v16, v20

    move-object/from16 v10, v22

    move-object/from16 v20, v29

    move/from16 v29, v6

    goto/16 :goto_2d2

    .line 324
    :cond_201
    :goto_201
    iget-object v0, v7, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    .line 325
    invoke-virtual {v0, v15, v11, v8}, Lcom/android/server/wm/RootWindowContainer;->resolveActivityType(Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;Lcom/android/server/wm/Task;)I

    move-result v3

    .line 326
    .local v3, "activityType":I
    new-instance v0, Lcom/android/server/wm/TaskLaunchParamsModifier$$ExternalSyntheticLambda1;

    invoke-direct {v0, v7, v4, v3}, Lcom/android/server/wm/TaskLaunchParamsModifier$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wm/TaskLaunchParamsModifier;II)V

    move-object/from16 v2, v29

    .end local v29    # "display":Lcom/android/server/wm/DisplayContent;
    .local v2, "display":Lcom/android/server/wm/DisplayContent;
    invoke-virtual {v2, v0}, Lcom/android/server/wm/WindowContainer;->forAllTaskDisplayAreas(Ljava/util/function/Predicate;)Z

    .line 339
    iget-object v0, v7, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    if-eqz v0, :cond_28b

    iget-object v0, v7, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    move-object/from16 v1, v20

    .end local v20    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .local v1, "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    if-eq v0, v1, :cond_27f

    .line 340
    iget-object v0, v7, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    invoke-virtual {v0}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v0

    if-ne v6, v0, :cond_228

    .line 341
    move/from16 v0, v16

    goto :goto_229

    :cond_228
    move v0, v6

    :goto_229
    iput v0, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mWindowingMode:I

    .line 342
    if-eqz v25, :cond_24e

    .line 343
    iget-object v0, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->setEmpty()V

    .line 344
    iget-object v0, v7, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    iget-object v5, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    invoke-direct {v7, v0, v15, v9, v5}, Lcom/android/server/wm/TaskLaunchParamsModifier;->getLayoutBounds(Lcom/android/server/wm/TaskDisplayArea;Lcom/android/server/wm/ActivityRecord;Landroid/content/pm/ActivityInfo$WindowLayout;Landroid/graphics/Rect;)V

    .line 345
    iget-object v0, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v10

    move/from16 v24, v0

    move-object/from16 v16, v1

    move-object/from16 v20, v2

    move/from16 v27, v3

    move/from16 v28, v4

    move/from16 v29, v6

    const/4 v8, 0x2

    goto :goto_296

    .line 346
    :cond_24e
    if-eqz v26, :cond_273

    .line 347
    iget-object v0, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->setEmpty()V

    .line 348
    iget-object v5, v7, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    iget-object v10, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    move-object/from16 v0, p0

    move-object/from16 v16, v1

    .end local v1    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .local v16, "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    move-object v1, v15

    move-object/from16 v20, v2

    .end local v2    # "display":Lcom/android/server/wm/DisplayContent;
    .local v20, "display":Lcom/android/server/wm/DisplayContent;
    move-object v2, v5

    move/from16 v27, v3

    .end local v3    # "activityType":I
    .local v27, "activityType":I
    move-object/from16 v3, p2

    move v5, v4

    .end local v4    # "resolvedMode":I
    .local v5, "resolvedMode":I
    move v4, v6

    move/from16 v28, v5

    const/4 v8, 0x2

    .end local v5    # "resolvedMode":I
    .local v28, "resolvedMode":I
    move/from16 v5, v24

    move/from16 v29, v6

    .end local v6    # "launchMode":I
    .local v29, "launchMode":I
    move-object v6, v10

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wm/TaskLaunchParamsModifier;->getTaskBounds(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/TaskDisplayArea;Landroid/content/pm/ActivityInfo$WindowLayout;IZLandroid/graphics/Rect;)V

    goto :goto_296

    .line 346
    .end local v16    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .end local v20    # "display":Lcom/android/server/wm/DisplayContent;
    .end local v27    # "activityType":I
    .end local v28    # "resolvedMode":I
    .end local v29    # "launchMode":I
    .restart local v1    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .restart local v2    # "display":Lcom/android/server/wm/DisplayContent;
    .restart local v3    # "activityType":I
    .restart local v4    # "resolvedMode":I
    .restart local v6    # "launchMode":I
    :cond_273
    move-object/from16 v16, v1

    move-object/from16 v20, v2

    move/from16 v27, v3

    move/from16 v28, v4

    move/from16 v29, v6

    const/4 v8, 0x2

    .end local v1    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .end local v2    # "display":Lcom/android/server/wm/DisplayContent;
    .end local v3    # "activityType":I
    .end local v4    # "resolvedMode":I
    .end local v6    # "launchMode":I
    .restart local v16    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .restart local v20    # "display":Lcom/android/server/wm/DisplayContent;
    .restart local v27    # "activityType":I
    .restart local v28    # "resolvedMode":I
    .restart local v29    # "launchMode":I
    goto :goto_296

    .line 339
    .end local v16    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .end local v20    # "display":Lcom/android/server/wm/DisplayContent;
    .end local v27    # "activityType":I
    .end local v28    # "resolvedMode":I
    .end local v29    # "launchMode":I
    .restart local v1    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .restart local v2    # "display":Lcom/android/server/wm/DisplayContent;
    .restart local v3    # "activityType":I
    .restart local v4    # "resolvedMode":I
    .restart local v6    # "launchMode":I
    :cond_27f
    move-object/from16 v16, v1

    move-object/from16 v20, v2

    move/from16 v27, v3

    move/from16 v28, v4

    move v8, v5

    move/from16 v29, v6

    .end local v1    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .end local v2    # "display":Lcom/android/server/wm/DisplayContent;
    .end local v3    # "activityType":I
    .end local v4    # "resolvedMode":I
    .end local v6    # "launchMode":I
    .restart local v16    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .restart local v20    # "display":Lcom/android/server/wm/DisplayContent;
    .restart local v27    # "activityType":I
    .restart local v28    # "resolvedMode":I
    .restart local v29    # "launchMode":I
    goto :goto_296

    .end local v16    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .end local v27    # "activityType":I
    .end local v28    # "resolvedMode":I
    .end local v29    # "launchMode":I
    .restart local v2    # "display":Lcom/android/server/wm/DisplayContent;
    .restart local v3    # "activityType":I
    .restart local v4    # "resolvedMode":I
    .restart local v6    # "launchMode":I
    .local v20, "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    :cond_28b
    move/from16 v27, v3

    move/from16 v28, v4

    move v8, v5

    move/from16 v29, v6

    move-object/from16 v16, v20

    move-object/from16 v20, v2

    .line 353
    .end local v2    # "display":Lcom/android/server/wm/DisplayContent;
    .end local v3    # "activityType":I
    .end local v4    # "resolvedMode":I
    .end local v6    # "launchMode":I
    .restart local v16    # "suggestedDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .local v20, "display":Lcom/android/server/wm/DisplayContent;
    .restart local v27    # "activityType":I
    .restart local v28    # "resolvedMode":I
    .restart local v29    # "launchMode":I
    :goto_296
    iget-object v0, v7, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    if-eqz v0, :cond_2d0

    .line 354
    iget-object v0, v7, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 355
    .end local v22    # "taskDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .local v0, "taskDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    const/4 v1, 0x0

    iput-object v1, v7, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 356
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "overridden-display-area=["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 357
    invoke-static/range {v27 .. v27}, Landroid/app/WindowConfiguration;->activityTypeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 358
    invoke-static/range {v28 .. v28}, Landroid/app/WindowConfiguration;->windowingModeToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 356
    invoke-direct {v7, v1}, Lcom/android/server/wm/TaskLaunchParamsModifier;->appendLog(Ljava/lang/String;)V

    move-object v10, v0

    goto :goto_2d2

    .line 353
    .end local v0    # "taskDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .restart local v22    # "taskDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    :cond_2d0
    move-object/from16 v10, v22

    .line 362
    .end local v22    # "taskDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    .end local v27    # "activityType":I
    .local v10, "taskDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    :goto_2d2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "display-area="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v0}, Lcom/android/server/wm/TaskLaunchParamsModifier;->appendLog(Ljava/lang/String;)V

    .line 363
    iput-object v10, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 365
    if-ne v12, v8, :cond_2eb

    .line 366
    return v8

    .line 375
    :cond_2eb
    if-eqz v23, :cond_306

    .line 376
    move/from16 v6, v28

    const/4 v0, 0x5

    .end local v28    # "resolvedMode":I
    .local v6, "resolvedMode":I
    if-ne v6, v0, :cond_303

    .line 378
    iget-object v0, v13, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    if-eq v0, v10, :cond_2fb

    .line 379
    iget-object v0, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    invoke-direct {v7, v10, v9, v0}, Lcom/android/server/wm/TaskLaunchParamsModifier;->adjustBoundsToFitInDisplayArea(Lcom/android/server/wm/TaskDisplayArea;Landroid/content/pm/ActivityInfo$WindowLayout;Landroid/graphics/Rect;)V

    .line 383
    :cond_2fb
    iget-object v0, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    invoke-direct {v7, v10, v0}, Lcom/android/server/wm/TaskLaunchParamsModifier;->adjustBoundsToAvoidConflictInDisplayArea(Lcom/android/server/wm/TaskDisplayArea;Landroid/graphics/Rect;)V

    move/from16 v27, v6

    goto :goto_344

    .line 376
    :cond_303
    move/from16 v27, v6

    goto :goto_344

    .line 386
    .end local v6    # "resolvedMode":I
    .restart local v28    # "resolvedMode":I
    :cond_306
    move/from16 v6, v28

    const/4 v0, 0x5

    .end local v28    # "resolvedMode":I
    .restart local v6    # "resolvedMode":I
    if-eqz p4, :cond_330

    invoke-virtual/range {p4 .. p4}, Lcom/android/server/wm/ConfigurationContainer;->inFreeformWindowingMode()Z

    move-result v1

    if-eqz v1, :cond_330

    if-ne v6, v0, :cond_330

    iget-object v0, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    .line 388
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_330

    .line 389
    invoke-virtual/range {p4 .. p4}, Lcom/android/server/wm/ActivityRecord;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    if-ne v0, v10, :cond_330

    .line 391
    invoke-virtual/range {p4 .. p4}, Lcom/android/server/wm/ConfigurationContainer;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget-object v1, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    invoke-direct {v7, v0, v10, v1}, Lcom/android/server/wm/TaskLaunchParamsModifier;->cascadeBounds(Landroid/graphics/Rect;Lcom/android/server/wm/TaskDisplayArea;Landroid/graphics/Rect;)V

    .line 394
    :cond_330
    iget-object v5, v14, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mBounds:Landroid/graphics/Rect;

    move-object/from16 v0, p0

    move-object v1, v15

    move-object v2, v10

    move-object/from16 v3, p2

    move v4, v6

    move-object/from16 v22, v5

    move/from16 v5, v24

    move/from16 v27, v6

    .end local v6    # "resolvedMode":I
    .local v27, "resolvedMode":I
    move-object/from16 v6, v22

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wm/TaskLaunchParamsModifier;->getTaskBounds(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/TaskDisplayArea;Landroid/content/pm/ActivityInfo$WindowLayout;IZLandroid/graphics/Rect;)V

    .line 397
    :goto_344
    return v8
.end method

.method private calculateCandidateShiftDirections(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .registers 14
    .param p1, "availableBounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "initialBounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 921
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDirections:[I

    array-length v1, v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_e

    .line 922
    iget-object v1, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDirections:[I

    aput v2, v1, v0

    .line 921
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    nop

    .line 925
    .end local v0    # "i":I
    iget v0, p1, Landroid/graphics/Rect;->left:I

    mul-int/lit8 v0, v0, 0x2

    iget v1, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v1

    const/4 v1, 0x3

    div-int/2addr v0, v1

    .line 926
    .local v0, "oneThirdWidth":I
    iget v3, p1, Landroid/graphics/Rect;->left:I

    iget v4, p1, Landroid/graphics/Rect;->right:I

    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    div-int/2addr v3, v1

    .line 927
    .local v3, "twoThirdWidth":I
    invoke-virtual {p2}, Landroid/graphics/Rect;->centerX()I

    move-result v4

    .line 928
    .local v4, "centerX":I
    const/4 v5, 0x5

    if-ge v4, v0, :cond_2c

    .line 930
    iget-object v1, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDirections:[I

    aput v5, v1, v2

    .line 931
    return-void

    .line 932
    :cond_2c
    if-le v4, v3, :cond_33

    .line 934
    iget-object v5, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDirections:[I

    aput v1, v5, v2

    .line 935
    return-void

    .line 938
    :cond_33
    iget v6, p1, Landroid/graphics/Rect;->top:I

    mul-int/lit8 v6, v6, 0x2

    iget v7, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v6, v7

    div-int/2addr v6, v1

    .line 939
    .local v6, "oneThirdHeight":I
    iget v7, p1, Landroid/graphics/Rect;->top:I

    iget v8, p1, Landroid/graphics/Rect;->bottom:I

    mul-int/lit8 v8, v8, 0x2

    add-int/2addr v7, v8

    div-int/2addr v7, v1

    .line 940
    .local v7, "twoThirdHeight":I
    invoke-virtual {p2}, Landroid/graphics/Rect;->centerY()I

    move-result v8

    .line 941
    .local v8, "centerY":I
    const/4 v9, 0x1

    if-lt v8, v6, :cond_4c

    if-le v8, v7, :cond_4d

    :cond_4c
    goto :goto_5a

    .line 951
    :cond_4d
    iget-object v1, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDirections:[I

    const/16 v5, 0x55

    aput v5, v1, v2

    .line 952
    iget-object v1, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDirections:[I

    const/16 v2, 0x33

    aput v2, v1, v9

    .line 953
    return-void

    .line 944
    :goto_5a
    iget-object v10, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDirections:[I

    aput v5, v10, v2

    .line 945
    iget-object v2, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDirections:[I

    aput v1, v2, v9

    .line 946
    return-void
.end method

.method private canApplyFreeformWindowPolicy(Lcom/android/server/wm/TaskDisplayArea;I)Z
    .registers 4
    .param p1, "suggestedDisplayArea"    # Lcom/android/server/wm/TaskDisplayArea;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "launchMode"    # I

    .line 619
    iget-object v0, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-boolean v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mSupportsFreeformWindowManagement:Z

    if-eqz v0, :cond_15

    .line 620
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->inFreeformWindowingMode()Z

    move-result v0

    if-eqz v0, :cond_10

    if-eqz p2, :cond_13

    :cond_10
    const/4 v0, 0x5

    if-ne p2, v0, :cond_15

    :cond_13
    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    .line 619
    :goto_16
    return v0
.end method

.method private canApplyPipWindowPolicy(I)Z
    .registers 3
    .param p1, "launchMode"    # I

    .line 626
    iget-object v0, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-boolean v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mSupportsPictureInPicture:Z

    if-eqz v0, :cond_d

    const/4 v0, 0x2

    if-ne p1, v0, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return v0
.end method

.method private canCalculateBoundsForFullscreenTask(Lcom/android/server/wm/TaskDisplayArea;I)Z
    .registers 5
    .param p1, "displayArea"    # Lcom/android/server/wm/TaskDisplayArea;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "launchMode"    # I

    .line 611
    iget-object v0, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-boolean v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mSupportsFreeformWindowManagement:Z

    if-eqz v0, :cond_14

    .line 612
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_11

    if-eqz p2, :cond_15

    :cond_11
    if-ne p2, v1, :cond_14

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    .line 611
    :cond_15
    :goto_15
    return v1
.end method

.method private canInheritWindowingModeFromSource(Lcom/android/server/wm/DisplayContent;Lcom/android/server/wm/TaskDisplayArea;Lcom/android/server/wm/ActivityRecord;)Z
    .registers 9
    .param p1, "display"    # Lcom/android/server/wm/DisplayContent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "suggestedDisplayArea"    # Lcom/android/server/wm/TaskDisplayArea;
    .param p3, "source"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 586
    const/4 v0, 0x0

    if-nez p3, :cond_4

    .line 587
    return v0

    .line 593
    :cond_4
    invoke-virtual {p2}, Lcom/android/server/wm/ConfigurationContainer;->inFreeformWindowingMode()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 594
    return v0

    .line 597
    :cond_b
    invoke-virtual {p3}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v1

    .line 598
    .local v1, "sourceWindowingMode":I
    const/4 v2, 0x1

    if-eq v1, v2, :cond_1a

    const/4 v3, 0x5

    if-eq v1, v3, :cond_1a

    .line 600
    return v0

    .line 606
    :cond_1a
    invoke-virtual {p1}, Lcom/android/server/wm/DisplayContent;->getDisplayId()I

    move-result v3

    invoke-virtual {p3}, Lcom/android/server/wm/ActivityRecord;->getDisplayId()I

    move-result v4

    if-ne v3, v4, :cond_25

    move v0, v2

    :cond_25
    return v0
.end method

.method private cascadeBounds(Landroid/graphics/Rect;Lcom/android/server/wm/TaskDisplayArea;Landroid/graphics/Rect;)V
    .registers 10
    .param p1, "srcBounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "displayArea"    # Lcom/android/server/wm/TaskDisplayArea;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "outBounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 718
    invoke-virtual {p3, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 719
    invoke-virtual {p2}, Lcom/android/server/wm/ConfigurationContainer;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->densityDpi:I

    int-to-float v0, v0

    const/high16 v1, 0x43200000    # 160.0f

    div-float/2addr v0, v1

    .line 720
    .local v0, "density":F
    const/high16 v1, 0x42960000    # 75.0f

    mul-float/2addr v1, v0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 722
    .local v1, "defaultOffset":I
    iget-object v2, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    invoke-virtual {p2, v2}, Lcom/android/server/wm/ConfigurationContainer;->getBounds(Landroid/graphics/Rect;)V

    .line 723
    iget-object v2, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    iget v3, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 724
    .local v2, "dx":I
    iget-object v4, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    iget v5, p1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 725
    .local v3, "dy":I
    invoke-virtual {p3, v2, v3}, Landroid/graphics/Rect;->offset(II)V

    .line 726
    return-void
.end method

.method private convertOrientationToScreenOrientation(I)I
    .registers 3
    .param p1, "orientation"    # I

    .line 785
    packed-switch p1, :pswitch_data_a

    .line 791
    const/4 v0, -0x1

    return v0

    .line 787
    :pswitch_5
    const/4 v0, 0x0

    return v0

    .line 789
    :pswitch_7
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_a
    .packed-switch 0x1
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private getFallbackDisplayAreaForActivity(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityStarter$Request;)Lcom/android/server/wm/TaskDisplayArea;
    .registers 7
    .param p1, "activityRecord"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "request"    # Lcom/android/server/wm/ActivityStarter$Request;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 533
    if-eqz p1, :cond_32

    .line 534
    iget-object v0, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget v1, p1, Lcom/android/server/wm/ActivityRecord;->launchedFromPid:I

    iget v2, p1, Lcom/android/server/wm/ActivityRecord;->launchedFromUid:I

    .line 535
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wm/ActivityTaskManagerService;->getProcessController(II)Lcom/android/server/wm/WindowProcessController;

    move-result-object v0

    .line 537
    .local v0, "controllerFromLaunchingRecord":Lcom/android/server/wm/WindowProcessController;
    if-eqz v0, :cond_18

    .line 538
    nop

    .line 539
    invoke-virtual {v0}, Lcom/android/server/wm/WindowProcessController;->getTopActivityDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v1

    .line 540
    .local v1, "taskDisplayAreaForLaunchingRecord":Lcom/android/server/wm/TaskDisplayArea;
    if-eqz v1, :cond_18

    .line 545
    return-object v1

    .line 549
    .end local v1    # "taskDisplayAreaForLaunchingRecord":Lcom/android/server/wm/TaskDisplayArea;
    :cond_18
    iget-object v1, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v1, v1, Lcom/android/server/wm/ActivityTaskSupervisor;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 551
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getProcessName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getUid()I

    move-result v3

    .line 550
    invoke-virtual {v1, v2, v3}, Lcom/android/server/wm/ActivityTaskManagerService;->getProcessController(Ljava/lang/String;I)Lcom/android/server/wm/WindowProcessController;

    move-result-object v1

    .line 552
    .local v1, "controllerFromProcess":Lcom/android/server/wm/WindowProcessController;
    if-eqz v1, :cond_32

    .line 553
    nop

    .line 554
    invoke-virtual {v1}, Lcom/android/server/wm/WindowProcessController;->getTopActivityDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v2

    .line 555
    .local v2, "displayAreaForRecord":Lcom/android/server/wm/TaskDisplayArea;
    if-eqz v2, :cond_32

    .line 557
    return-object v2

    .line 562
    .end local v0    # "controllerFromLaunchingRecord":Lcom/android/server/wm/WindowProcessController;
    .end local v1    # "controllerFromProcess":Lcom/android/server/wm/WindowProcessController;
    .end local v2    # "displayAreaForRecord":Lcom/android/server/wm/TaskDisplayArea;
    :cond_32
    if-eqz p2, :cond_4a

    .line 563
    iget-object v0, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget v1, p2, Lcom/android/server/wm/ActivityStarter$Request;->realCallingPid:I

    iget v2, p2, Lcom/android/server/wm/ActivityStarter$Request;->realCallingUid:I

    .line 564
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wm/ActivityTaskManagerService;->getProcessController(II)Lcom/android/server/wm/WindowProcessController;

    move-result-object v0

    .line 566
    .local v0, "controllerFromRequest":Lcom/android/server/wm/WindowProcessController;
    if-eqz v0, :cond_4a

    .line 567
    nop

    .line 568
    invoke-virtual {v0}, Lcom/android/server/wm/WindowProcessController;->getTopActivityDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v1

    .line 569
    .local v1, "displayAreaFromSourceProcess":Lcom/android/server/wm/TaskDisplayArea;
    if-eqz v1, :cond_4a

    .line 573
    return-object v1

    .line 578
    .end local v0    # "controllerFromRequest":Lcom/android/server/wm/WindowProcessController;
    .end local v1    # "displayAreaFromSourceProcess":Lcom/android/server/wm/TaskDisplayArea;
    :cond_4a
    iget-object v0, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    .line 579
    invoke-virtual {v0}, Lcom/android/server/wm/RootWindowContainer;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    .line 581
    .local v0, "defaultTaskDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    return-object v0
.end method

.method private getLayoutBounds(Lcom/android/server/wm/TaskDisplayArea;Lcom/android/server/wm/ActivityRecord;Landroid/content/pm/ActivityInfo$WindowLayout;Landroid/graphics/Rect;)V
    .registers 16
    .param p1, "displayArea"    # Lcom/android/server/wm/TaskDisplayArea;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "root"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "windowLayout"    # Landroid/content/pm/ActivityInfo$WindowLayout;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "inOutBounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 632
    iget v0, p3, Landroid/content/pm/ActivityInfo$WindowLayout;->gravity:I

    and-int/lit8 v0, v0, 0x70

    .line 633
    .local v0, "verticalGravity":I
    iget v1, p3, Landroid/content/pm/ActivityInfo$WindowLayout;->gravity:I

    and-int/lit8 v1, v1, 0x7

    .line 634
    .local v1, "horizontalGravity":I
    invoke-virtual {p3}, Landroid/content/pm/ActivityInfo$WindowLayout;->hasSpecifiedSize()Z

    move-result v2

    if-nez v2, :cond_16

    if-nez v0, :cond_16

    if-nez v1, :cond_16

    .line 635
    invoke-virtual {p4}, Landroid/graphics/Rect;->setEmpty()V

    .line 636
    return-void

    .line 641
    :cond_16
    iget-object v2, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpStableBounds:Landroid/graphics/Rect;

    .line 642
    .local v2, "stableBounds":Landroid/graphics/Rect;
    invoke-virtual {p1, v2}, Lcom/android/server/wm/DisplayArea;->getStableRect(Landroid/graphics/Rect;)V

    .line 644
    invoke-virtual {p3}, Landroid/content/pm/ActivityInfo$WindowLayout;->hasSpecifiedSize()Z

    move-result v3

    if-eqz v3, :cond_26

    .line 645
    const/4 v3, 0x0

    invoke-static {v2, p3, p4, v3}, Lcom/android/server/wm/LaunchParamsUtil;->calculateLayoutBounds(Landroid/graphics/Rect;Landroid/content/pm/ActivityInfo$WindowLayout;Landroid/graphics/Rect;Landroid/util/Size;)V

    goto :goto_36

    .line 647
    :cond_26
    invoke-virtual {p4}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_36

    .line 648
    const/4 v8, 0x5

    const/4 v9, 0x0

    move-object v4, p0

    move-object v5, p2

    move-object v6, p1

    move-object v7, p3

    move-object v10, p4

    invoke-direct/range {v4 .. v10}, Lcom/android/server/wm/TaskLaunchParamsModifier;->getTaskBounds(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/TaskDisplayArea;Landroid/content/pm/ActivityInfo$WindowLayout;IZLandroid/graphics/Rect;)V

    .line 651
    :cond_36
    :goto_36
    invoke-static {v0, v1, p4, v2}, Lcom/android/server/wm/LaunchParamsUtil;->applyLayoutGravity(IILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 653
    return-void
.end method

.method private getPreferredLaunchTaskDisplayArea(Lcom/android/server/wm/Task;Landroid/app/ActivityOptions;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/LaunchParamsController$LaunchParams;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityStarter$Request;)Lcom/android/server/wm/TaskDisplayArea;
    .registers 16
    .param p1, "task"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "options"    # Landroid/app/ActivityOptions;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "source"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "currentParams"    # Lcom/android/server/wm/LaunchParamsController$LaunchParams;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "activityRecord"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "request"    # Lcom/android/server/wm/ActivityStarter$Request;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 411
    const/4 v0, 0x0

    .line 413
    .local v0, "taskDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    const/4 v1, 0x0

    if-eqz p2, :cond_9

    .line 414
    invoke-virtual {p2}, Landroid/app/ActivityOptions;->getLaunchTaskDisplayArea()Landroid/window/WindowContainerToken;

    move-result-object v2

    goto :goto_a

    :cond_9
    move-object v2, v1

    .line 415
    .local v2, "optionLaunchTaskDisplayAreaToken":Landroid/window/WindowContainerToken;
    :goto_a
    if-eqz v2, :cond_18

    .line 416
    nop

    .line 417
    invoke-virtual {v2}, Landroid/window/WindowContainerToken;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    .line 416
    invoke-static {v3}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v3

    move-object v0, v3

    check-cast v0, Lcom/android/server/wm/TaskDisplayArea;

    .line 421
    :cond_18
    const/4 v3, 0x0

    const/4 v4, -0x1

    if-nez v0, :cond_46

    if-eqz p2, :cond_46

    .line 422
    invoke-virtual {p2}, Landroid/app/ActivityOptions;->getLaunchTaskDisplayAreaFeatureId()I

    move-result v5

    .line 423
    .local v5, "launchTaskDisplayAreaFeatureId":I
    if-eq v5, v4, :cond_46

    .line 424
    invoke-virtual {p2}, Landroid/app/ActivityOptions;->getLaunchDisplayId()I

    move-result v6

    if-ne v6, v4, :cond_2c

    .line 425
    move v6, v3

    goto :goto_30

    :cond_2c
    invoke-virtual {p2}, Landroid/app/ActivityOptions;->getLaunchDisplayId()I

    move-result v6

    .line 426
    .local v6, "launchDisplayId":I
    :goto_30
    iget-object v7, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v7, v7, Lcom/android/server/wm/ActivityTaskSupervisor;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    .line 427
    invoke-virtual {v7, v6}, Lcom/android/server/wm/RootWindowContainer;->getDisplayContent(I)Lcom/android/server/wm/DisplayContent;

    move-result-object v7

    .line 428
    .local v7, "dc":Lcom/android/server/wm/DisplayContent;
    if-eqz v7, :cond_46

    .line 429
    new-instance v8, Lcom/android/server/wm/TaskLaunchParamsModifier$$ExternalSyntheticLambda0;

    invoke-direct {v8, v5}, Lcom/android/server/wm/TaskLaunchParamsModifier$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-virtual {v7, v8}, Lcom/android/server/wm/WindowContainer;->getItemFromTaskDisplayAreas(Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v8

    move-object v0, v8

    check-cast v0, Lcom/android/server/wm/TaskDisplayArea;

    .line 437
    .end local v5    # "launchTaskDisplayAreaFeatureId":I
    .end local v6    # "launchDisplayId":I
    .end local v7    # "dc":Lcom/android/server/wm/DisplayContent;
    :cond_46
    if-nez v0, :cond_60

    .line 439
    if-eqz p2, :cond_4f

    invoke-virtual {p2}, Landroid/app/ActivityOptions;->getLaunchDisplayId()I

    move-result v5

    goto :goto_50

    :cond_4f
    move v5, v4

    .line 440
    .local v5, "optionLaunchId":I
    :goto_50
    if-eq v5, v4, :cond_60

    .line 441
    iget-object v4, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v4, v4, Lcom/android/server/wm/ActivityTaskSupervisor;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    .line 442
    invoke-virtual {v4, v5}, Lcom/android/server/wm/RootWindowContainer;->getDisplayContent(I)Lcom/android/server/wm/DisplayContent;

    move-result-object v4

    .line 443
    .local v4, "dc":Lcom/android/server/wm/DisplayContent;
    if-eqz v4, :cond_60

    .line 444
    invoke-virtual {v4}, Lcom/android/server/wm/DisplayContent;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    .line 452
    .end local v4    # "dc":Lcom/android/server/wm/DisplayContent;
    .end local v5    # "optionLaunchId":I
    :cond_60
    if-nez v0, :cond_7d

    if-eqz p3, :cond_7d

    iget-boolean v4, p3, Lcom/android/server/wm/ActivityRecord;->noDisplay:Z

    if-eqz v4, :cond_7d

    .line 453
    iget-object v0, p3, Lcom/android/server/wm/ActivityRecord;->mHandoverTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 454
    if-eqz v0, :cond_6d

    goto :goto_7d

    .line 458
    :cond_6d
    iget v4, p3, Lcom/android/server/wm/ActivityRecord;->mHandoverLaunchDisplayId:I

    .line 459
    .local v4, "displayId":I
    iget-object v5, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v5, v5, Lcom/android/server/wm/ActivityTaskSupervisor;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    .line 460
    invoke-virtual {v5, v4}, Lcom/android/server/wm/RootWindowContainer;->getDisplayContent(I)Lcom/android/server/wm/DisplayContent;

    move-result-object v5

    .line 461
    .local v5, "dc":Lcom/android/server/wm/DisplayContent;
    if-eqz v5, :cond_7d

    .line 462
    invoke-virtual {v5}, Lcom/android/server/wm/DisplayContent;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    .line 468
    .end local v4    # "displayId":I
    .end local v5    # "dc":Lcom/android/server/wm/DisplayContent;
    :cond_7d
    :goto_7d
    if-nez v0, :cond_86

    if-eqz p3, :cond_86

    .line 469
    invoke-virtual {p3}, Lcom/android/server/wm/ActivityRecord;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v4

    .line 471
    .local v4, "sourceDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    move-object v0, v4

    .line 474
    .end local v4    # "sourceDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    :cond_86
    if-nez v0, :cond_8f

    if-eqz p1, :cond_8f

    .line 475
    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v1

    goto :goto_90

    :cond_8f
    nop

    :goto_90
    nop

    .line 476
    .local v1, "rootTask":Lcom/android/server/wm/Task;
    if-eqz v1, :cond_97

    .line 478
    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    .line 481
    :cond_97
    if-nez v0, :cond_ad

    if-eqz p2, :cond_ad

    .line 482
    invoke-virtual {p2}, Landroid/app/ActivityOptions;->getCallerDisplayId()I

    move-result v4

    .line 483
    .local v4, "callerDisplayId":I
    iget-object v5, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v5, v5, Lcom/android/server/wm/ActivityTaskSupervisor;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    .line 484
    invoke-virtual {v5, v4}, Lcom/android/server/wm/RootWindowContainer;->getDisplayContent(I)Lcom/android/server/wm/DisplayContent;

    move-result-object v5

    .line 485
    .restart local v5    # "dc":Lcom/android/server/wm/DisplayContent;
    if-eqz v5, :cond_ad

    .line 486
    invoke-virtual {v5}, Lcom/android/server/wm/DisplayContent;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    .line 491
    .end local v4    # "callerDisplayId":I
    .end local v5    # "dc":Lcom/android/server/wm/DisplayContent;
    :cond_ad
    if-nez v0, :cond_b3

    if-eqz p4, :cond_b3

    .line 492
    iget-object v0, p4, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 497
    :cond_b3
    if-eqz v0, :cond_cb

    iget-object v4, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v4, v4, Lcom/android/server/wm/ActivityTaskSupervisor;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-boolean v4, v4, Lcom/android/server/wm/ActivityTaskManagerService;->mSupportsMultiDisplay:Z

    if-nez v4, :cond_cb

    .line 498
    invoke-virtual {v0}, Lcom/android/server/wm/TaskDisplayArea;->getDisplayId()I

    move-result v4

    if-eqz v4, :cond_cb

    .line 499
    iget-object v4, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v4, v4, Lcom/android/server/wm/ActivityTaskSupervisor;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v4}, Lcom/android/server/wm/RootWindowContainer;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    .line 504
    :cond_cb
    if-eqz v0, :cond_e9

    if-eqz p5, :cond_e9

    invoke-virtual {p5}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeHome()Z

    move-result v4

    if-eqz v4, :cond_e9

    iget-object v4, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v4, v4, Lcom/android/server/wm/ActivityTaskSupervisor;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v5, p5, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    .line 505
    invoke-virtual {v4, v5, v0, v3}, Lcom/android/server/wm/RootWindowContainer;->canStartHomeOnDisplayArea(Landroid/content/pm/ActivityInfo;Lcom/android/server/wm/TaskDisplayArea;Z)Z

    move-result v3

    if-nez v3, :cond_e9

    .line 507
    iget-object v3, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v3, v3, Lcom/android/server/wm/ActivityTaskSupervisor;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v3}, Lcom/android/server/wm/RootWindowContainer;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    .line 511
    :cond_e9
    if-eqz v0, :cond_ed

    .line 512
    move-object v3, v0

    goto :goto_f1

    .line 513
    :cond_ed
    invoke-direct {p0, p5, p6}, Lcom/android/server/wm/TaskLaunchParamsModifier;->getFallbackDisplayAreaForActivity(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityStarter$Request;)Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v3

    .line 511
    :goto_f1
    return-object v3
.end method

.method private getTaskBounds(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/TaskDisplayArea;Landroid/content/pm/ActivityInfo$WindowLayout;IZLandroid/graphics/Rect;)V
    .registers 13
    .param p1, "root"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "displayArea"    # Lcom/android/server/wm/TaskDisplayArea;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "layout"    # Landroid/content/pm/ActivityInfo$WindowLayout;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "resolvedMode"    # I
    .param p5, "hasInitialBounds"    # Z
    .param p6, "inOutBounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 731
    const/4 v0, 0x5

    const/4 v1, 0x1

    if-eq p4, v0, :cond_7

    if-eq p4, v1, :cond_7

    .line 738
    return-void

    .line 741
    :cond_7
    invoke-direct {p0, p1, p2, p6}, Lcom/android/server/wm/TaskLaunchParamsModifier;->resolveOrientation(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/TaskDisplayArea;Landroid/graphics/Rect;)I

    move-result v0

    .line 742
    .local v0, "orientation":I
    if-eq v0, v1, :cond_f

    if-nez v0, :cond_10

    :cond_f
    goto :goto_2b

    .line 744
    :cond_10
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Orientation must be one of portrait or landscape, but it\'s "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 746
    invoke-static {v0}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 750
    :goto_2b
    iget-object v1, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpStableBounds:Landroid/graphics/Rect;

    invoke-virtual {p2, v1}, Lcom/android/server/wm/DisplayArea;->getStableRect(Landroid/graphics/Rect;)V

    .line 751
    iget-object v1, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpStableBounds:Landroid/graphics/Rect;

    invoke-static {p1, p2, p3, v0, v1}, Lcom/android/server/wm/LaunchParamsUtil;->getDefaultFreeformSize(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/TaskDisplayArea;Landroid/content/pm/ActivityInfo$WindowLayout;ILandroid/graphics/Rect;)Landroid/util/Size;

    move-result-object v1

    .line 753
    .local v1, "defaultSize":Landroid/util/Size;
    iget-object v2, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 754
    if-nez p5, :cond_4e

    iget-object v2, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    invoke-static {p6, v2}, Lcom/android/server/wm/TaskLaunchParamsModifier;->sizeMatches(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v2

    if-eqz v2, :cond_4f

    :cond_4e
    goto :goto_67

    .line 773
    :cond_4f
    iget-object v2, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    invoke-direct {p0, p2, p3, v2}, Lcom/android/server/wm/TaskLaunchParamsModifier;->adjustBoundsToFitInDisplayArea(Lcom/android/server/wm/TaskDisplayArea;Landroid/content/pm/ActivityInfo$WindowLayout;Landroid/graphics/Rect;)V

    .line 774
    invoke-virtual {p6}, Landroid/graphics/Rect;->setEmpty()V

    .line 775
    iget-object v2, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget-object v3, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-static {p2, v2, v3, p6}, Lcom/android/server/wm/LaunchParamsUtil;->centerBounds(Lcom/android/server/wm/TaskDisplayArea;IILandroid/graphics/Rect;)V

    goto :goto_79

    .line 759
    :goto_67
    invoke-static {p6}, Lcom/android/server/wm/TaskLaunchParamsModifier;->orientationFromBounds(Landroid/graphics/Rect;)I

    move-result v2

    if-ne v0, v2, :cond_6e

    goto :goto_79

    .line 763
    :cond_6e
    invoke-virtual {p6}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 764
    invoke-virtual {p6}, Landroid/graphics/Rect;->width()I

    move-result v3

    .line 763
    invoke-static {p2, v2, v3, p6}, Lcom/android/server/wm/LaunchParamsUtil;->centerBounds(Lcom/android/server/wm/TaskDisplayArea;IILandroid/graphics/Rect;)V

    .line 781
    :goto_79
    invoke-direct {p0, p2, p6}, Lcom/android/server/wm/TaskLaunchParamsModifier;->adjustBoundsToAvoidConflictInDisplayArea(Lcom/android/server/wm/TaskDisplayArea;Landroid/graphics/Rect;)V

    .line 782
    return-void
.end method

.method private initLogBuilder(Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;)V
    .registers 3
    .param p1, "task"    # Lcom/android/server/wm/Task;
    .param p2, "activity"    # Lcom/android/server/wm/ActivityRecord;

    .line 1011
    return-void
.end method

.method private static synthetic lambda$adjustBoundsToAvoidConflictInDisplayArea$2(Ljava/util/List;Lcom/android/server/wm/Task;)V
    .registers 4
    .param p0, "taskBoundsToCheck"    # Ljava/util/List;
    .param p1, "task"    # Lcom/android/server/wm/Task;

    .line 847
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->inFreeformWindowingMode()Z

    move-result v0

    if-nez v0, :cond_7

    .line 848
    return-void

    .line 851
    :cond_7
    const/4 v0, 0x0

    .local v0, "j":I
    :goto_8
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1c

    .line 852
    invoke-virtual {p1, v0}, Lcom/android/server/wm/WindowContainer;->getChildAt(I)Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 851
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_1c
    nop

    .line 854
    .end local v0    # "j":I
    return-void
.end method

.method private synthetic lambda$calculate$0(IILcom/android/server/wm/TaskDisplayArea;)Z
    .registers 10
    .param p1, "resolvedMode"    # I
    .param p2, "activityType"    # I
    .param p3, "displayArea"    # Lcom/android/server/wm/TaskDisplayArea;

    .line 327
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p3

    move v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wm/TaskDisplayArea;->getLaunchRootTask(IILandroid/app/ActivityOptions;Lcom/android/server/wm/Task;I)Lcom/android/server/wm/Task;

    move-result-object v0

    .line 330
    .local v0, "launchRoot":Lcom/android/server/wm/Task;
    if-nez v0, :cond_e

    .line 331
    const/4 v1, 0x0

    return v1

    .line 333
    :cond_e
    iput-object p3, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 334
    const/4 v1, 0x1

    return v1
.end method

.method private static synthetic lambda$getPreferredLaunchTaskDisplayArea$1(ILcom/android/server/wm/TaskDisplayArea;)Lcom/android/server/wm/TaskDisplayArea;
    .registers 3
    .param p0, "launchTaskDisplayAreaFeatureId"    # I
    .param p1, "tda"    # Lcom/android/server/wm/TaskDisplayArea;

    .line 430
    iget v0, p1, Lcom/android/server/wm/DisplayArea;->mFeatureId:I

    if-ne v0, p0, :cond_6

    move-object v0, p1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return-object v0
.end method

.method private static orientationFromBounds(Landroid/graphics/Rect;)I
    .registers 3
    .param p0, "bounds"    # Landroid/graphics/Rect;

    .line 1022
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-le v0, v1, :cond_c

    const/4 v0, 0x0

    goto :goto_d

    .line 1023
    :cond_c
    const/4 v0, 0x1

    .line 1022
    :goto_d
    return v0
.end method

.method private outputLog()V
    .registers 1

    .line 1019
    return-void
.end method

.method private resolveOrientation(Lcom/android/server/wm/ActivityRecord;)I
    .registers 3
    .param p1, "activity"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 689
    iget-object v0, p1, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget v0, v0, Landroid/content/pm/ActivityInfo;->screenOrientation:I

    .line 690
    .local v0, "orientation":I
    packed-switch v0, :pswitch_data_12

    .line 710
    :pswitch_7
    const/4 v0, -0x1

    goto :goto_10

    .line 693
    :pswitch_9
    const/16 v0, 0xe

    .line 694
    goto :goto_10

    .line 707
    :pswitch_c
    const/4 v0, 0x1

    .line 708
    goto :goto_10

    .line 700
    :pswitch_e
    const/4 v0, 0x0

    .line 701
    nop

    .line 713
    :goto_10
    return v0

    nop

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_e
        :pswitch_c
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_9
        :pswitch_e
        :pswitch_c
        :pswitch_e
        :pswitch_c
        :pswitch_7
        :pswitch_e
        :pswitch_c
        :pswitch_7
        :pswitch_9
    .end packed-switch
.end method

.method private resolveOrientation(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/TaskDisplayArea;Landroid/graphics/Rect;)I
    .registers 6
    .param p1, "root"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "displayArea"    # Lcom/android/server/wm/TaskDisplayArea;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "bounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 797
    invoke-direct {p0, p1}, Lcom/android/server/wm/TaskLaunchParamsModifier;->resolveOrientation(Lcom/android/server/wm/ActivityRecord;)I

    move-result v0

    .line 799
    .local v0, "orientation":I
    const/16 v1, 0xe

    if-ne v0, v1, :cond_1f

    .line 800
    invoke-virtual {p3}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 801
    nop

    .line 802
    invoke-virtual {p2}, Lcom/android/server/wm/ConfigurationContainer;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    .line 801
    invoke-direct {p0, v1}, Lcom/android/server/wm/TaskLaunchParamsModifier;->convertOrientationToScreenOrientation(I)I

    move-result v1

    goto :goto_1e

    .line 803
    :cond_1a
    invoke-static {p3}, Lcom/android/server/wm/TaskLaunchParamsModifier;->orientationFromBounds(Landroid/graphics/Rect;)I

    move-result v1

    :goto_1e
    move v0, v1

    .line 810
    :cond_1f
    const/4 v1, -0x1

    if-ne v0, v1, :cond_2f

    .line 811
    invoke-virtual {p3}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2a

    const/4 v1, 0x1

    goto :goto_2e

    .line 812
    :cond_2a
    invoke-static {p3}, Lcom/android/server/wm/TaskLaunchParamsModifier;->orientationFromBounds(Landroid/graphics/Rect;)I

    move-result v1

    :goto_2e
    move v0, v1

    .line 819
    :cond_2f
    return v0
.end method

.method private shiftBounds(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V
    .registers 7
    .param p1, "direction"    # I
    .param p2, "availableRect"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "inOutBounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 979
    and-int/lit8 v0, p1, 0x7

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_42

    .line 988
    :pswitch_6
    const/4 v0, 0x0

    .local v0, "horizontalOffset":I
    goto :goto_20

    .line 985
    .end local v0    # "horizontalOffset":I
    :pswitch_8
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    div-int/lit8 v0, v0, 0x10

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 986
    .restart local v0    # "horizontalOffset":I
    goto :goto_20

    .line 981
    .end local v0    # "horizontalOffset":I
    :pswitch_13
    nop

    .line 982
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    div-int/lit8 v0, v0, 0x10

    .line 981
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    neg-int v0, v0

    .line 983
    .restart local v0    # "horizontalOffset":I
    nop

    .line 992
    :goto_20
    and-int/lit8 v2, p1, 0x70

    sparse-switch v2, :sswitch_data_4c

    .line 1000
    const/4 v1, 0x0

    .local v1, "verticalOffset":I
    goto :goto_3e

    .line 997
    .end local v1    # "verticalOffset":I
    :sswitch_27
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v2

    div-int/lit8 v2, v2, 0x10

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 998
    .restart local v1    # "verticalOffset":I
    goto :goto_3e

    .line 994
    .end local v1    # "verticalOffset":I
    :sswitch_32
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v2

    div-int/lit8 v2, v2, 0x10

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    neg-int v1, v1

    .line 995
    .restart local v1    # "verticalOffset":I
    nop

    .line 1003
    :goto_3e
    invoke-virtual {p3, v0, v1}, Landroid/graphics/Rect;->offset(II)V

    .line 1004
    return-void

    :pswitch_data_42
    .packed-switch 0x3
        :pswitch_13
        :pswitch_6
        :pswitch_8
    .end packed-switch

    :sswitch_data_4c
    .sparse-switch
        0x30 -> :sswitch_32
        0x50 -> :sswitch_27
    .end sparse-switch
.end method

.method private shouldLaunchUnresizableAppInFreeform(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/TaskDisplayArea;Landroid/app/ActivityOptions;)Z
    .registers 10
    .param p1, "activity"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "displayArea"    # Lcom/android/server/wm/TaskDisplayArea;
    .param p3, "options"    # Landroid/app/ActivityOptions;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 657
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p3, :cond_b

    invoke-virtual {p3}, Landroid/app/ActivityOptions;->getLaunchWindowingMode()I

    move-result v2

    if-ne v2, v0, :cond_b

    .line 659
    return v1

    .line 661
    :cond_b
    invoke-virtual {p1, p2}, Lcom/android/server/wm/ActivityRecord;->supportsFreeformInDisplayArea(Lcom/android/server/wm/TaskDisplayArea;)Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->isResizeable()Z

    move-result v2

    if-eqz v2, :cond_18

    :cond_17
    goto :goto_34

    .line 665
    :cond_18
    invoke-virtual {p2}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/wm/TaskLaunchParamsModifier;->orientationFromBounds(Landroid/graphics/Rect;)I

    move-result v2

    .line 666
    .local v2, "displayOrientation":I
    nop

    .line 667
    invoke-virtual {p2}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    .line 666
    invoke-direct {p0, p1, p2, v3}, Lcom/android/server/wm/TaskLaunchParamsModifier;->resolveOrientation(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/TaskDisplayArea;Landroid/graphics/Rect;)I

    move-result v3

    .line 668
    .local v3, "activityOrientation":I
    invoke-virtual {p2}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v4

    const/4 v5, 0x5

    if-ne v4, v5, :cond_33

    if-eq v2, v3, :cond_33

    .line 670
    return v0

    .line 673
    :cond_33
    return v1

    .line 662
    .end local v2    # "displayOrientation":I
    .end local v3    # "activityOrientation":I
    :goto_34
    return v1
.end method

.method private shouldUpdateExistingTaskWindowingMode(Lcom/android/server/wm/Task;I)Z
    .registers 5
    .param p1, "task"    # Lcom/android/server/wm/Task;
    .param p2, "launchMode"    # I

    .line 401
    if-eqz p1, :cond_17

    .line 402
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getRequestedOverrideWindowingMode()I

    move-result v0

    if-eqz v0, :cond_17

    .line 403
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getRequestedOverrideWindowingMode()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_17

    .line 404
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getRequestedOverrideWindowingMode()I

    move-result v0

    if-eq p2, v0, :cond_17

    const/4 v0, 0x1

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    .line 401
    :goto_18
    return v0
.end method

.method private static sizeMatches(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z
    .registers 5
    .param p0, "left"    # Landroid/graphics/Rect;
    .param p1, "right"    # Landroid/graphics/Rect;

    .line 1027
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_21

    .line 1028
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-ge v0, v1, :cond_21

    const/4 v0, 0x1

    goto :goto_22

    :cond_21
    const/4 v0, 0x0

    .line 1027
    :goto_22
    return v0
.end method


# virtual methods
.method adjustBoundsToAvoidConflict(Landroid/graphics/Rect;Ljava/util/List;Landroid/graphics/Rect;)V
    .registers 9
    .param p1, "displayAreaBounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "inOutBounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Rect;",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;",
            "Landroid/graphics/Rect;",
            ")V"
        }
    .end annotation

    .line 874
    .local p2, "taskBoundsToCheck":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    invoke-virtual {p1, p3}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 877
    return-void

    .line 880
    :cond_7
    invoke-direct {p0, p2, p3}, Lcom/android/server/wm/TaskLaunchParamsModifier;->boundsConflict(Ljava/util/List;Landroid/graphics/Rect;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 883
    return-void

    .line 886
    :cond_e
    invoke-direct {p0, p1, p3}, Lcom/android/server/wm/TaskLaunchParamsModifier;->calculateCandidateShiftDirections(Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 887
    iget-object v0, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpDirections:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_15
    nop

    if-ge v2, v1, :cond_53

    aget v3, v0, v2

    .line 888
    .local v3, "direction":I
    if-nez v3, :cond_1d

    .line 890
    goto :goto_53

    .line 893
    :cond_1d
    iget-object v4, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    invoke-virtual {v4, p3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 894
    :goto_22
    iget-object v4, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    invoke-direct {p0, p2, v4}, Lcom/android/server/wm/TaskLaunchParamsModifier;->boundsConflict(Ljava/util/List;Landroid/graphics/Rect;)Z

    move-result v4

    nop

    if-eqz v4, :cond_39

    iget-object v4, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    .line 895
    invoke-virtual {p1, v4}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v4

    if-eqz v4, :cond_39

    .line 896
    iget-object v4, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    invoke-direct {p0, v3, p1, v4}, Lcom/android/server/wm/TaskLaunchParamsModifier;->shiftBounds(ILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto :goto_22

    .line 899
    :cond_39
    iget-object v4, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    invoke-direct {p0, p2, v4}, Lcom/android/server/wm/TaskLaunchParamsModifier;->boundsConflict(Ljava/util/List;Landroid/graphics/Rect;)Z

    move-result v4

    nop

    if-nez v4, :cond_50

    iget-object v4, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    .line 900
    invoke-virtual {p1, v4}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v4

    if-eqz v4, :cond_50

    .line 902
    iget-object v0, p0, Lcom/android/server/wm/TaskLaunchParamsModifier;->mTmpBounds:Landroid/graphics/Rect;

    invoke-virtual {p3, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 904
    return-void

    .line 887
    .end local v3    # "direction":I
    :cond_50
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 911
    :cond_53
    :goto_53
    return-void
.end method

.method public onCalculate(Lcom/android/server/wm/Task;Landroid/content/pm/ActivityInfo$WindowLayout;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;Lcom/android/server/wm/ActivityStarter$Request;ILcom/android/server/wm/LaunchParamsController$LaunchParams;Lcom/android/server/wm/LaunchParamsController$LaunchParams;)I
    .registers 11
    .param p1, "task"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "layout"    # Landroid/content/pm/ActivityInfo$WindowLayout;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "activity"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "source"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "options"    # Landroid/app/ActivityOptions;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "request"    # Lcom/android/server/wm/ActivityStarter$Request;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "phase"    # I
    .param p8, "currentParams"    # Lcom/android/server/wm/LaunchParamsController$LaunchParams;
    .param p9, "outParams"    # Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    .line 103
    invoke-direct {p0, p1, p3}, Lcom/android/server/wm/TaskLaunchParamsModifier;->initLogBuilder(Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;)V

    .line 104
    invoke-direct/range {p0 .. p9}, Lcom/android/server/wm/TaskLaunchParamsModifier;->calculate(Lcom/android/server/wm/Task;Landroid/content/pm/ActivityInfo$WindowLayout;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;Lcom/android/server/wm/ActivityStarter$Request;ILcom/android/server/wm/LaunchParamsController$LaunchParams;Lcom/android/server/wm/LaunchParamsController$LaunchParams;)I

    move-result v0

    .line 106
    .local v0, "result":I
    invoke-direct {p0}, Lcom/android/server/wm/TaskLaunchParamsModifier;->outputLog()V

    .line 107
    return v0
.end method
