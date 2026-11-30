.class Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;
.super Ljava/lang/Object;
.source "ActivityRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/wm/ActivityRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CompatDisplayInsets"
.end annotation


# instance fields
.field private final mHeight:I

.field final mIsFloating:Z

.field final mIsInFixedOrientationOrAspectRatioLetterbox:Z

.field final mNonDecorInsets:[Landroid/graphics/Rect;

.field final mOriginalRequestedOrientation:I

.field final mOriginalRotation:I

.field final mStableInsets:[Landroid/graphics/Rect;

.field private final mWidth:I


# direct methods
.method constructor <init>(Lcom/android/server/wm/DisplayContent;Lcom/android/server/wm/ActivityRecord;Landroid/graphics/Rect;Z)V
    .registers 21
    .param p1, "display"    # Lcom/android/server/wm/DisplayContent;
    .param p2, "container"    # Lcom/android/server/wm/ActivityRecord;
    .param p3, "letterboxedContainerBounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "useOverrideInsets"    # Z

    .line 10904
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 10894
    const/4 v2, 0x4

    new-array v3, v2, [Landroid/graphics/Rect;

    iput-object v3, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mNonDecorInsets:[Landroid/graphics/Rect;

    .line 10900
    new-array v3, v2, [Landroid/graphics/Rect;

    iput-object v3, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mStableInsets:[Landroid/graphics/Rect;

    .line 10905
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/DisplayContent;->getRotation()I

    move-result v3

    iput v3, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mOriginalRotation:I

    .line 10906
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wm/ConfigurationContainer;->getWindowConfiguration()Landroid/app/WindowConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/WindowConfiguration;->tasksAreFloating()Z

    move-result v3

    iput-boolean v3, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mIsFloating:Z

    .line 10907
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wm/WindowContainer;->getRequestedConfigurationOrientation()I

    move-result v3

    iput v3, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mOriginalRequestedOrientation:I

    .line 10908
    iget-boolean v3, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mIsFloating:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_56

    .line 10909
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wm/ConfigurationContainer;->getWindowConfiguration()Landroid/app/WindowConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    .line 10910
    .local v3, "containerBounds":Landroid/graphics/Rect;
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v5

    iput v5, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mWidth:I

    .line 10911
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v5

    iput v5, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mHeight:I

    .line 10914
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    .line 10915
    .local v5, "emptyRect":Landroid/graphics/Rect;
    const/4 v6, 0x0

    .local v6, "rotation":I
    :goto_45
    if-ge v6, v2, :cond_52

    .line 10916
    iget-object v7, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mNonDecorInsets:[Landroid/graphics/Rect;

    aput-object v5, v7, v6

    .line 10917
    iget-object v7, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mStableInsets:[Landroid/graphics/Rect;

    aput-object v5, v7, v6

    .line 10915
    add-int/lit8 v6, v6, 0x1

    goto :goto_45

    :cond_52
    nop

    .line 10919
    .end local v6    # "rotation":I
    iput-boolean v4, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mIsInFixedOrientationOrAspectRatioLetterbox:Z

    .line 10920
    return-void

    .line 10923
    .end local v3    # "containerBounds":Landroid/graphics/Rect;
    .end local v5    # "emptyRect":Landroid/graphics/Rect;
    :cond_56
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v3

    .line 10925
    .local v3, "task":Lcom/android/server/wm/Task;
    const/4 v5, 0x1

    if-eqz p3, :cond_5f

    move v6, v5

    goto :goto_60

    :cond_5f
    move v6, v4

    :goto_60
    iput-boolean v6, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mIsInFixedOrientationOrAspectRatioLetterbox:Z

    .line 10933
    iget-boolean v6, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mIsInFixedOrientationOrAspectRatioLetterbox:Z

    if-eqz v6, :cond_69

    .line 10934
    move-object/from16 v6, p3

    goto :goto_74

    .line 10935
    :cond_69
    if-eqz v3, :cond_70

    invoke-virtual {v3}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v6

    goto :goto_74

    :cond_70
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v6

    :goto_74
    nop

    .line 10936
    .local v6, "filledContainerBounds":Landroid/graphics/Rect;
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wm/WindowToken;->hasFixedRotationTransform()Z

    move-result v7

    if-eqz v7, :cond_81

    iget-boolean v7, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mIsInFixedOrientationOrAspectRatioLetterbox:Z

    if-eqz v7, :cond_81

    move v7, v5

    goto :goto_82

    :cond_81
    move v7, v4

    .line 10938
    .local v7, "useActivityRotation":Z
    :goto_82
    if-eqz v7, :cond_8d

    .line 10939
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wm/ConfigurationContainer;->getWindowConfiguration()Landroid/app/WindowConfiguration;

    move-result-object v8

    invoke-virtual {v8}, Landroid/app/WindowConfiguration;->getRotation()I

    move-result v8

    goto :goto_97

    .line 10940
    :cond_8d
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ConfigurationContainer;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v8

    iget-object v8, v8, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v8}, Landroid/app/WindowConfiguration;->getRotation()I

    move-result v8

    :goto_97
    nop

    .line 10941
    .local v8, "filledContainerRotation":I
    invoke-static {v6, v8}, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->getRotationZeroDimensions(Landroid/graphics/Rect;I)Landroid/graphics/Point;

    move-result-object v9

    .line 10943
    .local v9, "dimensions":Landroid/graphics/Point;
    iget v10, v9, Landroid/graphics/Point;->x:I

    iput v10, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mWidth:I

    .line 10944
    iget v10, v9, Landroid/graphics/Point;->y:I

    iput v10, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mHeight:I

    .line 10948
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b0

    const/4 v10, 0x0

    goto :goto_b5

    :cond_b0
    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10}, Landroid/graphics/Rect;-><init>()V

    .line 10949
    .local v10, "unfilledContainerBounds":Landroid/graphics/Rect;
    :goto_b5
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/DisplayContent;->getDisplayPolicy()Lcom/android/server/wm/DisplayPolicy;

    move-result-object v11

    .line 10950
    .local v11, "policy":Lcom/android/server/wm/DisplayPolicy;
    const/4 v12, 0x0

    .local v12, "rotation":I
    :goto_ba
    if-ge v12, v2, :cond_12e

    .line 10951
    iget-object v13, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mNonDecorInsets:[Landroid/graphics/Rect;

    new-instance v14, Landroid/graphics/Rect;

    invoke-direct {v14}, Landroid/graphics/Rect;-><init>()V

    aput-object v14, v13, v12

    .line 10952
    iget-object v13, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mStableInsets:[Landroid/graphics/Rect;

    new-instance v14, Landroid/graphics/Rect;

    invoke-direct {v14}, Landroid/graphics/Rect;-><init>()V

    aput-object v14, v13, v12

    .line 10953
    if-eq v12, v5, :cond_d3

    const/4 v13, 0x3

    if-ne v12, v13, :cond_d4

    :cond_d3
    goto :goto_d6

    :cond_d4
    move v13, v4

    goto :goto_d7

    :goto_d6
    move v13, v5

    .line 10954
    .local v13, "rotated":Z
    :goto_d7
    if-eqz v13, :cond_dc

    iget v14, v1, Lcom/android/server/wm/DisplayContent;->mBaseDisplayHeight:I

    goto :goto_de

    :cond_dc
    iget v14, v1, Lcom/android/server/wm/DisplayContent;->mBaseDisplayWidth:I

    .line 10955
    .local v14, "dw":I
    :goto_de
    if-eqz v13, :cond_e3

    iget v15, v1, Lcom/android/server/wm/DisplayContent;->mBaseDisplayWidth:I

    goto :goto_e5

    :cond_e3
    iget v15, v1, Lcom/android/server/wm/DisplayContent;->mBaseDisplayHeight:I

    .line 10956
    .local v15, "dh":I
    :goto_e5
    nop

    .line 10957
    invoke-virtual {v11, v12, v14, v15}, Lcom/android/server/wm/DisplayPolicy;->getDecorInsetsInfo(III)Lcom/android/server/wm/DisplayPolicy$DecorInsets$Info;

    move-result-object v2

    .line 10958
    .local v2, "decorInfo":Lcom/android/server/wm/DisplayPolicy$DecorInsets$Info;
    if-eqz p4, :cond_ff

    .line 10959
    iget-object v4, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mStableInsets:[Landroid/graphics/Rect;

    aget-object v4, v4, v12

    iget-object v5, v2, Lcom/android/server/wm/DisplayPolicy$DecorInsets$Info;->mOverrideConfigInsets:Landroid/graphics/Rect;

    invoke-virtual {v4, v5}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 10960
    iget-object v4, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mNonDecorInsets:[Landroid/graphics/Rect;

    aget-object v4, v4, v12

    iget-object v5, v2, Lcom/android/server/wm/DisplayPolicy$DecorInsets$Info;->mOverrideNonDecorInsets:Landroid/graphics/Rect;

    invoke-virtual {v4, v5}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_111

    .line 10962
    :cond_ff
    iget-object v4, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mStableInsets:[Landroid/graphics/Rect;

    aget-object v4, v4, v12

    iget-object v5, v2, Lcom/android/server/wm/DisplayPolicy$DecorInsets$Info;->mConfigInsets:Landroid/graphics/Rect;

    invoke-virtual {v4, v5}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 10963
    iget-object v4, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mNonDecorInsets:[Landroid/graphics/Rect;

    aget-object v4, v4, v12

    iget-object v5, v2, Lcom/android/server/wm/DisplayPolicy$DecorInsets$Info;->mNonDecorInsets:Landroid/graphics/Rect;

    invoke-virtual {v4, v5}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 10966
    :goto_111
    if-nez v10, :cond_114

    .line 10967
    goto :goto_128

    .line 10972
    :cond_114
    invoke-virtual {v10, v6}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 10973
    invoke-virtual {v1, v8, v12, v10}, Lcom/android/server/wm/DisplayContent;->rotateBounds(IILandroid/graphics/Rect;)V

    .line 10977
    iget-object v4, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mNonDecorInsets:[Landroid/graphics/Rect;

    aget-object v4, v4, v12

    invoke-static {v10, v14, v15, v4}, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->updateInsetsForBounds(Landroid/graphics/Rect;IILandroid/graphics/Rect;)V

    .line 10978
    iget-object v4, v0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mStableInsets:[Landroid/graphics/Rect;

    aget-object v4, v4, v12

    invoke-static {v10, v14, v15, v4}, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->updateInsetsForBounds(Landroid/graphics/Rect;IILandroid/graphics/Rect;)V

    .line 10950
    .end local v2    # "decorInfo":Lcom/android/server/wm/DisplayPolicy$DecorInsets$Info;
    .end local v13    # "rotated":Z
    .end local v14    # "dw":I
    .end local v15    # "dh":I
    :goto_128
    add-int/lit8 v12, v12, 0x1

    const/4 v2, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x1

    goto :goto_ba

    :cond_12e
    nop

    .line 10980
    .end local v12    # "rotation":I
    return-void
.end method

.method private static getRotationZeroDimensions(Landroid/graphics/Rect;I)Landroid/graphics/Point;
    .registers 6
    .param p0, "bounds"    # Landroid/graphics/Rect;
    .param p1, "rotation"    # I

    .line 10988
    const/4 v0, 0x1

    if-eq p1, v0, :cond_6

    const/4 v1, 0x3

    if-ne p1, v1, :cond_7

    :cond_6
    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    .line 10989
    .local v0, "rotated":Z
    :goto_8
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 10990
    .local v1, "width":I
    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 10991
    .local v2, "height":I
    new-instance v3, Landroid/graphics/Point;

    if-eqz v0, :cond_18

    invoke-direct {v3, v2, v1}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_1b

    :cond_18
    invoke-direct {v3, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    :goto_1b
    return-object v3
.end method

.method private static updateInsetsForBounds(Landroid/graphics/Rect;IILandroid/graphics/Rect;)V
    .registers 7
    .param p0, "bounds"    # Landroid/graphics/Rect;
    .param p1, "displayWidth"    # I
    .param p2, "displayHeight"    # I
    .param p3, "inset"    # Landroid/graphics/Rect;

    .line 11000
    iget v0, p3, Landroid/graphics/Rect;->left:I

    iget v1, p0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p3, Landroid/graphics/Rect;->left:I

    .line 11001
    iget v0, p3, Landroid/graphics/Rect;->top:I

    iget v2, p0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p3, Landroid/graphics/Rect;->top:I

    .line 11002
    iget v0, p0, Landroid/graphics/Rect;->right:I

    sub-int/2addr v0, p1

    iget v2, p3, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p3, Landroid/graphics/Rect;->right:I

    .line 11003
    iget v0, p0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, p2

    iget v2, p3, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p3, Landroid/graphics/Rect;->bottom:I

    .line 11004
    return-void
.end method


# virtual methods
.method getBoundsByRotation(Landroid/graphics/Rect;I)V
    .registers 7
    .param p1, "outBounds"    # Landroid/graphics/Rect;
    .param p2, "rotation"    # I

    .line 11007
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p2, v1, :cond_7

    const/4 v2, 0x3

    if-ne p2, v2, :cond_8

    :cond_7
    goto :goto_9

    :cond_8
    move v1, v0

    .line 11008
    .local v1, "rotated":Z
    :goto_9
    if-eqz v1, :cond_e

    iget v2, p0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mHeight:I

    goto :goto_10

    :cond_e
    iget v2, p0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mWidth:I

    .line 11009
    .local v2, "dw":I
    :goto_10
    if-eqz v1, :cond_15

    iget v3, p0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mWidth:I

    goto :goto_17

    :cond_15
    iget v3, p0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mHeight:I

    .line 11010
    .local v3, "dh":I
    :goto_17
    invoke-virtual {p1, v0, v0, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 11011
    return-void
.end method

.method getContainerBounds(Landroid/graphics/Rect;Landroid/graphics/Rect;IIZZ)V
    .registers 13
    .param p1, "outAppBounds"    # Landroid/graphics/Rect;
    .param p2, "outBounds"    # Landroid/graphics/Rect;
    .param p3, "rotation"    # I
    .param p4, "orientation"    # I
    .param p5, "orientationRequested"    # Z
    .param p6, "isFixedToUserRotation"    # Z

    .line 11025
    invoke-virtual {p0, p2, p4}, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->getFrameByOrientation(Landroid/graphics/Rect;I)V

    .line 11026
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mIsFloating:Z

    if-eqz v0, :cond_b

    .line 11027
    invoke-virtual {p1, p2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 11028
    return-void

    .line 11031
    :cond_b
    invoke-virtual {p0, p1, p3}, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->getBoundsByRotation(Landroid/graphics/Rect;I)V

    .line 11032
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 11033
    .local v0, "dW":I
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    .line 11034
    .local v1, "dH":I
    nop

    .line 11035
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-le v2, v3, :cond_25

    move v2, v4

    goto :goto_26

    :cond_25
    move v2, v5

    :goto_26
    if-le v0, v1, :cond_2a

    move v3, v4

    goto :goto_2b

    :cond_2a
    move v3, v5

    :goto_2b
    if-eq v2, v3, :cond_2e

    goto :goto_2f

    :cond_2e
    move v4, v5

    :goto_2f
    move v2, v4

    .line 11037
    .local v2, "isOrientationMismatched":Z
    if-eqz v2, :cond_5b

    if-eqz p6, :cond_5b

    if-eqz p5, :cond_5b

    .line 11040
    const/4 v3, 0x2

    if-ne p4, v3, :cond_44

    .line 11041
    int-to-float v3, v0

    int-to-float v4, v0

    mul-float/2addr v3, v4

    int-to-float v4, v1

    div-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, p2, Landroid/graphics/Rect;->bottom:I

    .line 11042
    iput v0, p2, Landroid/graphics/Rect;->right:I

    goto :goto_4e

    .line 11044
    :cond_44
    iput v1, p2, Landroid/graphics/Rect;->bottom:I

    .line 11045
    int-to-float v3, v1

    int-to-float v4, v1

    mul-float/2addr v3, v4

    int-to-float v4, v0

    div-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, p2, Landroid/graphics/Rect;->right:I

    .line 11047
    :goto_4e
    iget v3, p0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mWidth:I

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-static {v3, v4}, Lcom/android/server/wm/ActivityRecord;->-$$Nest$smgetCenterOffset(II)I

    move-result v3

    invoke-virtual {p2, v3, v5}, Landroid/graphics/Rect;->offset(II)V

    .line 11049
    :cond_5b
    invoke-virtual {p1, p2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 11051
    if-eqz v2, :cond_73

    .line 11055
    iget-object v3, p0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mNonDecorInsets:[Landroid/graphics/Rect;

    aget-object v3, v3, p3

    .line 11056
    .local v3, "insets":Landroid/graphics/Rect;
    iget v4, v3, Landroid/graphics/Rect;->left:I

    iget v5, v3, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2, v4, v5}, Landroid/graphics/Rect;->offset(II)V

    .line 11057
    iget v4, v3, Landroid/graphics/Rect;->left:I

    iget v5, v3, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Rect;->offset(II)V

    .line 11058
    .end local v3    # "insets":Landroid/graphics/Rect;
    :cond_72
    goto :goto_7d

    :cond_73
    const/4 v3, -0x1

    if-eq p3, v3, :cond_72

    .line 11060
    iget-object v3, p0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mNonDecorInsets:[Landroid/graphics/Rect;

    aget-object v3, v3, p3

    invoke-static {p1, p2, v3}, Lcom/android/server/wm/TaskFragment;->intersectWithInsetsIfFits(Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 11063
    :goto_7d
    return-void
.end method

.method getFrameByOrientation(Landroid/graphics/Rect;I)V
    .registers 9
    .param p1, "outBounds"    # Landroid/graphics/Rect;
    .param p2, "orientation"    # I

    .line 11014
    iget v0, p0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mWidth:I

    iget v1, p0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mHeight:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 11015
    .local v0, "longSide":I
    iget v1, p0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mWidth:I

    iget v2, p0, Lcom/android/server/wm/ActivityRecord$CompatDisplayInsets;->mHeight:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 11016
    .local v1, "shortSide":I
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne p2, v2, :cond_16

    const/4 v2, 0x1

    goto :goto_17

    :cond_16
    move v2, v3

    .line 11017
    .local v2, "isLandscape":Z
    :goto_17
    if-eqz v2, :cond_1b

    move v4, v0

    goto :goto_1c

    :cond_1b
    move v4, v1

    .line 11018
    :goto_1c
    if-eqz v2, :cond_20

    move v5, v1

    goto :goto_21

    :cond_20
    move v5, v0

    .line 11017
    :goto_21
    invoke-virtual {p1, v3, v3, v4, v5}, Landroid/graphics/Rect;->set(IIII)V

    .line 11019
    return-void
.end method
