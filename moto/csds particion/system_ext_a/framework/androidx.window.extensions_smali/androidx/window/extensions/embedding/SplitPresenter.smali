.class Landroidx/window/extensions/embedding/SplitPresenter;
.super Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;
.source "SplitPresenter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/SplitPresenter$ResultCode;,
        Landroidx/window/extensions/embedding/SplitPresenter$ContainerPosition;,
        Landroidx/window/extensions/embedding/SplitPresenter$Position;
    }
.end annotation


# static fields
.field static final CONTAINER_POSITION_BOTTOM:I = 0x3

.field static final CONTAINER_POSITION_LEFT:I = 0x0

.field static final CONTAINER_POSITION_RIGHT:I = 0x2

.field static final CONTAINER_POSITION_TOP:I = 0x1

.field static final EXPAND_CONTAINERS_ATTRIBUTES:Landroidx/window/extensions/embedding/SplitAttributes;

.field static final POSITION_END:I = 0x1

.field static final POSITION_FILL:I = 0x2

.field static final POSITION_START:I = 0x0

.field static final RESULT_EXPANDED:I = 0x1

.field static final RESULT_EXPAND_FAILED_NO_TF_INFO:I = 0x2

.field static final RESULT_NOT_EXPANDED:I


# instance fields
.field private final mController:Landroidx/window/extensions/embedding/SplitController;

.field private final mWindowLayoutComponent:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 139
    new-instance v0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;

    invoke-direct {v0}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;-><init>()V

    new-instance v1, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$ExpandContainersSplitType;

    invoke-direct {v1}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$ExpandContainersSplitType;-><init>()V

    .line 141
    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->setSplitType(Landroidx/window/extensions/embedding/SplitAttributes$SplitType;)Landroidx/window/extensions/embedding/SplitAttributes$Builder;

    move-result-object v0

    .line 142
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->build()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v0

    sput-object v0, Landroidx/window/extensions/embedding/SplitPresenter;->EXPAND_CONTAINERS_ATTRIBUTES:Landroidx/window/extensions/embedding/SplitAttributes;

    .line 139
    return-void
.end method

.method constructor <init>(Ljava/util/concurrent/Executor;Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroidx/window/extensions/embedding/SplitController;)V
    .registers 4
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "windowLayoutComponent"    # Landroidx/window/extensions/layout/WindowLayoutComponentImpl;
    .param p3, "controller"    # Landroidx/window/extensions/embedding/SplitController;

    .line 150
    invoke-direct {p0, p1, p3}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;-><init>(Ljava/util/concurrent/Executor;Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer$TaskFragmentCallback;)V

    .line 151
    iput-object p2, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mWindowLayoutComponent:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    .line 152
    iput-object p3, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    .line 153
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitPresenter;->registerOrganizer()V

    .line 159
    return-void
.end method

.method static boundsSmallerThanMinDimensions(Landroid/graphics/Rect;Landroid/util/Size;)Z
    .registers 5
    .param p0, "bounds"    # Landroid/graphics/Rect;
    .param p1, "minDimensions"    # Landroid/util/Size;

    .line 888
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 889
    return v0

    .line 892
    :cond_4
    invoke-virtual {p0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 893
    return v0

    .line 895
    :cond_b
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v2

    if-lt v1, v2, :cond_1f

    .line 896
    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v2

    if-ge v1, v2, :cond_20

    :cond_1f
    const/4 v0, 0x1

    .line 895
    :cond_20
    return v0
.end method

.method private computeBoundaryBetweenContainers(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;ILandroidx/window/extensions/layout/FoldingFeature;)I
    .registers 13
    .param p1, "taskConfiguration"    # Landroid/content/res/Configuration;
    .param p2, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p3, "position"    # I
    .param p4, "foldingFeature"    # Landroidx/window/extensions/layout/FoldingFeature;

    .line 1084
    iget-object v0, p1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1085
    .local v0, "parentBounds":Landroid/graphics/Rect;
    invoke-static {p2}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldSplitHorizontally(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 1086
    iget v1, v0, Landroid/graphics/Rect;->top:I

    goto :goto_11

    .line 1087
    :cond_f
    iget v1, v0, Landroid/graphics/Rect;->left:I

    :goto_11
    nop

    .line 1088
    .local v1, "startPoint":I
    invoke-static {p2}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldSplitHorizontally(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 1089
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    goto :goto_21

    .line 1090
    :cond_1d
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    :goto_21
    nop

    .line 1091
    .local v2, "dimen":I
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/SplitAttributes;->getSplitType()Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v3

    .line 1092
    .local v3, "splitType":Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    instance-of v4, v3, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    if-eqz v4, :cond_37

    .line 1093
    move-object v4, v3

    check-cast v4, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    .line 1094
    .local v4, "splitRatio":Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;
    int-to-float v5, v1

    int-to-float v6, v2

    invoke-virtual {v4}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;->getRatio()F

    move-result v7

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    float-to-int v5, v5

    return v5

    .line 1098
    .end local v4    # "splitRatio":Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;
    :cond_37
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1099
    instance-of v4, v3, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$HingeSplitType;

    if-eqz v4, :cond_6a

    .line 1102
    invoke-virtual {p4}, Landroidx/window/extensions/layout/FoldingFeature;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    .line 1103
    .local v4, "hingeArea":Landroid/graphics/Rect;
    packed-switch p3, :pswitch_data_84

    .line 1113
    new-instance v5, Ljava/lang/IllegalArgumentException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Unknown position:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 1111
    :pswitch_5e
    iget v5, v4, Landroid/graphics/Rect;->bottom:I

    return v5

    .line 1109
    :pswitch_61
    iget v5, v4, Landroid/graphics/Rect;->right:I

    return v5

    .line 1107
    :pswitch_64
    iget v5, v4, Landroid/graphics/Rect;->top:I

    return v5

    .line 1105
    :pswitch_67
    iget v5, v4, Landroid/graphics/Rect;->left:I

    return v5

    .line 1100
    .end local v4    # "hingeArea":Landroid/graphics/Rect;
    :cond_6a
    new-instance v4, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unknown splitType:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    nop

    :pswitch_data_84
    .packed-switch 0x0
        :pswitch_67
        :pswitch_64
        :pswitch_61
        :pswitch_5e
    .end packed-switch
.end method

.method private computeSplitType(Landroidx/window/extensions/embedding/SplitAttributes;Landroid/content/res/Configuration;Landroidx/window/extensions/layout/FoldingFeature;)Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    .registers 9
    .param p1, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p2, "taskConfiguration"    # Landroid/content/res/Configuration;
    .param p3, "foldingFeature"    # Landroidx/window/extensions/layout/FoldingFeature;

    .line 1180
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitAttributes;->getSplitType()Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v0

    .line 1181
    .local v0, "splitType":Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    instance-of v1, v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$ExpandContainersSplitType;

    if-eqz v1, :cond_9

    .line 1182
    return-object v0

    .line 1183
    :cond_9
    instance-of v1, v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    if-eqz v1, :cond_26

    .line 1184
    move-object v1, v0

    check-cast v1, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    .line 1187
    .local v1, "splitRatio":Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;
    new-instance v2, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;->getRatio()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-direct {v2, v3}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;-><init>(F)V

    .line 1188
    .local v2, "reversedSplitType":Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    invoke-static {p1, p2}, Landroidx/window/extensions/embedding/SplitAttributesHelper;->isReversedLayout(Landroidx/window/extensions/embedding/SplitAttributes;Landroid/content/res/Configuration;)Z

    move-result v3

    if-eqz v3, :cond_24

    .line 1189
    move-object v3, v2

    goto :goto_25

    .line 1190
    :cond_24
    move-object v3, v0

    .line 1188
    :goto_25
    return-object v3

    .line 1191
    .end local v1    # "splitRatio":Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;
    .end local v2    # "reversedSplitType":Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    :cond_26
    instance-of v1, v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$HingeSplitType;

    if-eqz v1, :cond_40

    .line 1192
    move-object v1, v0

    check-cast v1, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$HingeSplitType;

    .line 1194
    .local v1, "hinge":Landroidx/window/extensions/embedding/SplitAttributes$SplitType$HingeSplitType;
    iget-object v2, p2, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->getWindowingMode()I

    move-result v2

    .line 1195
    .local v2, "windowingMode":I
    invoke-static {p1, p3, v2}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldSplitByHinge(Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;I)Z

    move-result v3

    if-eqz v3, :cond_3b

    .line 1196
    move-object v3, v1

    goto :goto_3f

    :cond_3b
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$HingeSplitType;->getFallbackSplitType()Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v3

    .line 1195
    :goto_3f
    return-object v3

    .line 1198
    .end local v1    # "hinge":Landroidx/window/extensions/embedding/SplitAttributes$SplitType$HingeSplitType;
    .end local v2    # "windowingMode":I
    :cond_40
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown SplitType:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static getActivitiesMinDimensionsPair(Landroid/app/Activity;Landroid/app/Activity;)Landroid/util/Pair;
    .registers 5
    .param p0, "primaryActivity"    # Landroid/app/Activity;
    .param p1, "secondaryActivity"    # Landroid/app/Activity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/app/Activity;",
            ")",
            "Landroid/util/Pair<",
            "Landroid/util/Size;",
            "Landroid/util/Size;",
            ">;"
        }
    .end annotation

    .line 841
    new-instance v0, Landroid/util/Pair;

    invoke-static {p0}, Landroidx/window/extensions/embedding/SplitPresenter;->getMinDimensions(Landroid/app/Activity;)Landroid/util/Size;

    move-result-object v1

    invoke-static {p1}, Landroidx/window/extensions/embedding/SplitPresenter;->getMinDimensions(Landroid/app/Activity;)Landroid/util/Size;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method static getActivityIntentMinDimensionsPair(Landroid/app/Activity;Landroid/content/Intent;)Landroid/util/Pair;
    .registers 5
    .param p0, "primaryActivity"    # Landroid/app/Activity;
    .param p1, "secondaryIntent"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/content/Intent;",
            ")",
            "Landroid/util/Pair<",
            "Landroid/util/Size;",
            "Landroid/util/Size;",
            ">;"
        }
    .end annotation

    .line 847
    new-instance v0, Landroid/util/Pair;

    invoke-static {p0}, Landroidx/window/extensions/embedding/SplitPresenter;->getMinDimensions(Landroid/app/Activity;)Landroid/util/Size;

    move-result-object v1

    invoke-static {p1}, Landroidx/window/extensions/embedding/SplitPresenter;->getMinDimensions(Landroid/content/Intent;)Landroid/util/Size;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method private getBottomContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;
    .registers 11
    .param p1, "taskConfiguration"    # Landroid/content/res/Configuration;
    .param p2, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p3, "foldingFeature"    # Landroidx/window/extensions/layout/FoldingFeature;

    .line 1054
    const/4 v0, 0x3

    invoke-static {p2, v0}, Landroidx/window/extensions/embedding/DividerPresenter;->getBoundsOffsetForDivider(Landroidx/window/extensions/embedding/SplitAttributes;I)I

    move-result v1

    .line 1056
    .local v1, "dividerOffset":I
    invoke-direct {p0, p1, p2, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->computeBoundaryBetweenContainers(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;ILandroidx/window/extensions/layout/FoldingFeature;)I

    move-result v0

    add-int/2addr v0, v1

    .line 1058
    .local v0, "top":I
    iget-object v2, p1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 1059
    .local v2, "parentBounds":Landroid/graphics/Rect;
    new-instance v3, Landroid/graphics/Rect;

    iget v4, v2, Landroid/graphics/Rect;->left:I

    iget v5, v2, Landroid/graphics/Rect;->right:I

    iget v6, v2, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v3, v4, v0, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v3
.end method

.method private getFoldingFeatureForHingeType(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/layout/FoldingFeature;
    .registers 5
    .param p1, "taskProperties"    # Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    .param p2, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 1121
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/SplitAttributes;->getSplitType()Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v0

    .line 1122
    .local v0, "splitType":Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    instance-of v1, v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$HingeSplitType;

    if-nez v1, :cond_a

    .line 1123
    const/4 v1, 0x0

    return-object v1

    .line 1125
    :cond_a
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitPresenter;->getFoldingFeature(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;)Landroidx/window/extensions/layout/FoldingFeature;

    move-result-object v1

    return-object v1
.end method

.method private getLeftContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;
    .registers 11
    .param p1, "taskConfiguration"    # Landroid/content/res/Configuration;
    .param p2, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p3, "foldingFeature"    # Landroidx/window/extensions/layout/FoldingFeature;

    .line 1021
    const/4 v0, 0x0

    invoke-static {p2, v0}, Landroidx/window/extensions/embedding/DividerPresenter;->getBoundsOffsetForDivider(Landroidx/window/extensions/embedding/SplitAttributes;I)I

    move-result v1

    .line 1023
    .local v1, "dividerOffset":I
    invoke-direct {p0, p1, p2, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->computeBoundaryBetweenContainers(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;ILandroidx/window/extensions/layout/FoldingFeature;)I

    move-result v0

    add-int/2addr v0, v1

    .line 1025
    .local v0, "right":I
    iget-object v2, p1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 1026
    .local v2, "taskBounds":Landroid/graphics/Rect;
    new-instance v3, Landroid/graphics/Rect;

    iget v4, v2, Landroid/graphics/Rect;->left:I

    iget v5, v2, Landroid/graphics/Rect;->top:I

    iget v6, v2, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v3, v4, v5, v0, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v3
.end method

.method static getMinDimensions(Landroid/app/Activity;)Landroid/util/Size;
    .registers 5
    .param p0, "activity"    # Landroid/app/Activity;

    .line 852
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 853
    return-object v0

    .line 855
    :cond_4
    invoke-virtual {p0}, Landroid/app/Activity;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->windowLayout:Landroid/content/pm/ActivityInfo$WindowLayout;

    .line 856
    .local v1, "windowLayout":Landroid/content/pm/ActivityInfo$WindowLayout;
    if-nez v1, :cond_d

    .line 857
    return-object v0

    .line 859
    :cond_d
    new-instance v0, Landroid/util/Size;

    iget v2, v1, Landroid/content/pm/ActivityInfo$WindowLayout;->minWidth:I

    iget v3, v1, Landroid/content/pm/ActivityInfo$WindowLayout;->minHeight:I

    invoke-direct {v0, v2, v3}, Landroid/util/Size;-><init>(II)V

    return-object v0
.end method

.method static getMinDimensions(Landroid/content/Intent;)Landroid/util/Size;
    .registers 8
    .param p0, "intent"    # Landroid/content/Intent;

    .line 865
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 866
    return-object v0

    .line 868
    :cond_4
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v1

    .line 869
    invoke-virtual {v1}, Landroid/app/ActivityThread;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 870
    .local v1, "packageManager":Landroid/content/pm/PackageManager;
    nop

    .line 871
    const-wide/32 v2, 0x20000

    invoke-static {v2, v3}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    move-result-object v2

    .line 870
    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Landroid/content/pm/ResolveInfo;

    move-result-object v2

    .line 872
    .local v2, "resolveInfo":Landroid/content/pm/ResolveInfo;
    if-nez v2, :cond_1f

    .line 873
    return-object v0

    .line 875
    :cond_1f
    iget-object v3, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 876
    .local v3, "activityInfo":Landroid/content/pm/ActivityInfo;
    if-nez v3, :cond_24

    .line 877
    return-object v0

    .line 879
    :cond_24
    iget-object v4, v3, Landroid/content/pm/ActivityInfo;->windowLayout:Landroid/content/pm/ActivityInfo$WindowLayout;

    .line 880
    .local v4, "windowLayout":Landroid/content/pm/ActivityInfo$WindowLayout;
    if-nez v4, :cond_29

    .line 881
    return-object v0

    .line 883
    :cond_29
    new-instance v0, Landroid/util/Size;

    iget v5, v4, Landroid/content/pm/ActivityInfo$WindowLayout;->minWidth:I

    iget v6, v4, Landroid/content/pm/ActivityInfo$WindowLayout;->minHeight:I

    invoke-direct {v0, v5, v6}, Landroid/util/Size;-><init>(II)V

    return-object v0
.end method

.method private getPrimaryBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;
    .registers 8
    .param p1, "taskConfiguration"    # Landroid/content/res/Configuration;
    .param p2, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p3, "foldingFeature"    # Landroidx/window/extensions/layout/FoldingFeature;

    .line 930
    nop

    .line 931
    invoke-direct {p0, p2, p1, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->computeSplitType(Landroidx/window/extensions/embedding/SplitAttributes;Landroid/content/res/Configuration;Landroidx/window/extensions/layout/FoldingFeature;)Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v0

    .line 930
    invoke-static {p2, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->updateSplitAttributesType(Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/embedding/SplitAttributes$SplitType;)Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v0

    .line 932
    .local v0, "computedSplitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    invoke-static {v0}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldShowSplit(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 933
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    return-object v1

    .line 935
    :cond_15
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes;->getLayoutDirection()I

    move-result v1

    packed-switch v1, :pswitch_data_62

    .line 962
    :pswitch_1c
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown layout direction:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 963
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes;->getLayoutDirection()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 958
    :pswitch_39
    invoke-direct {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getBottomContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v1

    return-object v1

    .line 954
    :pswitch_3e
    invoke-direct {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getTopContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v1

    return-object v1

    .line 945
    :pswitch_43
    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v1

    if-nez v1, :cond_4b

    const/4 v1, 0x1

    goto :goto_4c

    :cond_4b
    const/4 v1, 0x0

    .line 947
    .local v1, "isLtr":Z
    :goto_4c
    if-eqz v1, :cond_53

    .line 948
    invoke-direct {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getLeftContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v2

    goto :goto_57

    .line 950
    :cond_53
    invoke-direct {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getRightContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v2

    .line 947
    :goto_57
    return-object v2

    .line 941
    .end local v1    # "isLtr":Z
    :pswitch_58
    invoke-direct {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getRightContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v1

    return-object v1

    .line 937
    :pswitch_5d
    invoke-direct {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getLeftContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v1

    return-object v1

    :pswitch_data_62
    .packed-switch 0x0
        :pswitch_5d
        :pswitch_58
        :pswitch_1c
        :pswitch_43
        :pswitch_3e
        :pswitch_39
    .end packed-switch
.end method

.method private getRightContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;
    .registers 11
    .param p1, "taskConfiguration"    # Landroid/content/res/Configuration;
    .param p2, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p3, "foldingFeature"    # Landroidx/window/extensions/layout/FoldingFeature;

    .line 1032
    const/4 v0, 0x2

    invoke-static {p2, v0}, Landroidx/window/extensions/embedding/DividerPresenter;->getBoundsOffsetForDivider(Landroidx/window/extensions/embedding/SplitAttributes;I)I

    move-result v1

    .line 1034
    .local v1, "dividerOffset":I
    invoke-direct {p0, p1, p2, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->computeBoundaryBetweenContainers(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;ILandroidx/window/extensions/layout/FoldingFeature;)I

    move-result v0

    add-int/2addr v0, v1

    .line 1036
    .local v0, "left":I
    iget-object v2, p1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 1037
    .local v2, "parentBounds":Landroid/graphics/Rect;
    new-instance v3, Landroid/graphics/Rect;

    iget v4, v2, Landroid/graphics/Rect;->top:I

    iget v5, v2, Landroid/graphics/Rect;->right:I

    iget v6, v2, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v3, v0, v4, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v3
.end method

.method private getSecondaryBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;
    .registers 8
    .param p1, "taskConfiguration"    # Landroid/content/res/Configuration;
    .param p2, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p3, "foldingFeature"    # Landroidx/window/extensions/layout/FoldingFeature;

    .line 970
    nop

    .line 971
    invoke-direct {p0, p2, p1, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->computeSplitType(Landroidx/window/extensions/embedding/SplitAttributes;Landroid/content/res/Configuration;Landroidx/window/extensions/layout/FoldingFeature;)Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v0

    .line 970
    invoke-static {p2, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->updateSplitAttributesType(Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/embedding/SplitAttributes$SplitType;)Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v0

    .line 972
    .local v0, "computedSplitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    invoke-static {v0}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldShowSplit(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 973
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    return-object v1

    .line 975
    :cond_15
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes;->getLayoutDirection()I

    move-result v1

    packed-switch v1, :pswitch_data_62

    .line 1002
    :pswitch_1c
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown layout direction:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1003
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/SplitAttributes;->getLayoutDirection()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 998
    :pswitch_39
    invoke-direct {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getTopContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v1

    return-object v1

    .line 994
    :pswitch_3e
    invoke-direct {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getBottomContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v1

    return-object v1

    .line 985
    :pswitch_43
    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v1

    if-nez v1, :cond_4b

    const/4 v1, 0x1

    goto :goto_4c

    :cond_4b
    const/4 v1, 0x0

    .line 987
    .local v1, "isLtr":Z
    :goto_4c
    if-eqz v1, :cond_53

    .line 988
    invoke-direct {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getRightContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v2

    goto :goto_57

    .line 990
    :cond_53
    invoke-direct {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getLeftContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v2

    .line 987
    :goto_57
    return-object v2

    .line 981
    .end local v1    # "isLtr":Z
    :pswitch_58
    invoke-direct {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getLeftContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v1

    return-object v1

    .line 977
    :pswitch_5d
    invoke-direct {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getRightContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v1

    return-object v1

    :pswitch_data_62
    .packed-switch 0x0
        :pswitch_5d
        :pswitch_58
        :pswitch_1c
        :pswitch_43
        :pswitch_3e
        :pswitch_39
    .end packed-switch
.end method

.method private getTopContainerBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;
    .registers 11
    .param p1, "taskConfiguration"    # Landroid/content/res/Configuration;
    .param p2, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p3, "foldingFeature"    # Landroidx/window/extensions/layout/FoldingFeature;

    .line 1043
    const/4 v0, 0x1

    invoke-static {p2, v0}, Landroidx/window/extensions/embedding/DividerPresenter;->getBoundsOffsetForDivider(Landroidx/window/extensions/embedding/SplitAttributes;I)I

    move-result v1

    .line 1045
    .local v1, "dividerOffset":I
    invoke-direct {p0, p1, p2, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->computeBoundaryBetweenContainers(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;ILandroidx/window/extensions/layout/FoldingFeature;)I

    move-result v0

    add-int/2addr v0, v1

    .line 1047
    .local v0, "bottom":I
    iget-object v2, p1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 1048
    .local v2, "parentBounds":Landroid/graphics/Rect;
    new-instance v3, Landroid/graphics/Rect;

    iget v4, v2, Landroid/graphics/Rect;->left:I

    iget v5, v2, Landroid/graphics/Rect;->top:I

    iget v6, v2, Landroid/graphics/Rect;->right:I

    invoke-direct {v3, v4, v5, v6, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v3
.end method

.method private static isFoldingAreaHorizontal(Landroidx/window/extensions/layout/FoldingFeature;)Z
    .registers 4
    .param p0, "foldingFeature"    # Landroidx/window/extensions/layout/FoldingFeature;

    .line 1222
    invoke-virtual {p0}, Landroidx/window/extensions/layout/FoldingFeature;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1223
    .local v0, "bounds":Landroid/graphics/Rect;
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-le v1, v2, :cond_10

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    return v1
.end method

.method private prepareContainerForActivity(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/graphics/Rect;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 22
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "activity"    # Landroid/app/Activity;
    .param p3, "relBounds"    # Landroid/graphics/Rect;
    .param p4, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p5, "containerToAvoid"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 262
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    iget-object v0, v7, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0, v9}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 263
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskId()I

    move-result v1

    goto :goto_19

    :cond_15
    invoke-virtual/range {p2 .. p2}, Landroid/app/Activity;->getTaskId()I

    move-result v1

    :goto_19
    move v11, v1

    .line 264
    .local v11, "taskId":I
    if-eqz v0, :cond_32

    move-object/from16 v12, p5

    if-ne v0, v12, :cond_21

    goto :goto_34

    .line 275
    :cond_21
    invoke-virtual {v7, v8, v0, v10}, Landroidx/window/extensions/embedding/SplitPresenter;->resizeTaskFragmentIfRegistered(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/graphics/Rect;)V

    .line 276
    iget-object v1, v7, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v1, v11}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v1

    .line 277
    invoke-virtual {v1, v10}, Landroidx/window/extensions/embedding/TaskContainer;->getWindowingModeForTaskFragment(Landroid/graphics/Rect;)I

    move-result v1

    .line 278
    .local v1, "windowingMode":I
    invoke-virtual {v7, v8, v0, v1}, Landroidx/window/extensions/embedding/SplitPresenter;->updateTaskFragmentWindowingModeIfRegistered(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;I)V

    goto :goto_69

    .line 264
    .end local v1    # "windowingMode":I
    :cond_32
    move-object/from16 v12, p5

    .line 265
    :goto_34
    new-instance v1, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    iget-object v2, v7, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-direct {v1, v2, v11, v9}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;-><init>(Landroidx/window/extensions/embedding/SplitController;ILandroid/app/Activity;)V

    .line 266
    invoke-virtual {v1, v9}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->setPendingAppearedActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->build()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v13

    .line 267
    .end local v0    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .local v13, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    iget-object v0, v7, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0, v11}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    .line 268
    invoke-virtual {v0, v10}, Landroidx/window/extensions/embedding/TaskContainer;->getWindowingModeForTaskFragment(Landroid/graphics/Rect;)I

    move-result v14

    .line 269
    .local v14, "windowingMode":I
    invoke-virtual/range {p2 .. p2}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v15

    .line 270
    .local v15, "reparentActivityToken":Landroid/os/IBinder;
    invoke-virtual {v13}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v3, v15

    move-object/from16 v4, p3

    move v5, v14

    move-object v6, v15

    invoke-virtual/range {v0 .. v6}, Landroidx/window/extensions/embedding/SplitPresenter;->createTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/graphics/Rect;ILandroid/os/IBinder;)V

    .line 272
    invoke-virtual {v13}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {v8, v0, v15}, Landroid/window/WindowContainerTransaction;->reparentActivityToTaskFragment(Landroid/os/IBinder;Landroid/os/IBinder;)Landroid/window/WindowContainerTransaction;

    .line 274
    .end local v14    # "windowingMode":I
    .end local v15    # "reparentActivityToken":Landroid/os/IBinder;
    move-object v0, v13

    .line 280
    .end local v13    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .restart local v0    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :goto_69
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v1

    move-object/from16 v2, p4

    invoke-virtual {v7, v8, v1, v2}, Landroidx/window/extensions/embedding/SplitPresenter;->updateAnimationParams(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 282
    return-object v0
.end method

.method static sanitizeBounds(Landroid/graphics/Rect;Landroid/util/Size;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroid/graphics/Rect;
    .registers 6
    .param p0, "relBounds"    # Landroid/graphics/Rect;
    .param p1, "minDimension"    # Landroid/util/Size;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 667
    invoke-virtual {p0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 669
    return-object p0

    .line 671
    :cond_7
    invoke-static {p0, p1}, Landroidx/window/extensions/embedding/SplitPresenter;->boundsSmallerThanMinDimensions(Landroid/graphics/Rect;Landroid/util/Size;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 673
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    return-object v0

    .line 675
    :cond_13
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    .line 676
    .local v0, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 677
    .local v1, "relTaskBounds":Landroid/graphics/Rect;
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 678
    invoke-virtual {v1, p0}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v2

    if-nez v2, :cond_30

    .line 680
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    return-object v2

    .line 682
    :cond_30
    return-object p0
.end method

.method private sanitizeSplitAttributes(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;Landroid/util/Pair;)Landroidx/window/extensions/embedding/SplitAttributes;
    .registers 9
    .param p1, "taskProperties"    # Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    .param p2, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;",
            "Landroidx/window/extensions/embedding/SplitAttributes;",
            "Landroid/util/Pair<",
            "Landroid/util/Size;",
            "Landroid/util/Size;",
            ">;)",
            "Landroidx/window/extensions/embedding/SplitAttributes;"
        }
    .end annotation

    .line 813
    .local p3, "minDimensionsPair":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/util/Size;Landroid/util/Size;>;"
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/SplitAttributes;->getDividerAttributes()Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 814
    new-instance v0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;

    invoke-direct {v0, p2}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;-><init>(Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 817
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/SplitAttributes;->getDividerAttributes()Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v1

    .line 816
    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter;->sanitizeDividerAttributes(Landroidx/window/extensions/embedding/DividerAttributes;)Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v1

    .line 815
    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->setDividerAttributes(Landroidx/window/extensions/embedding/DividerAttributes;)Landroidx/window/extensions/embedding/SplitAttributes$Builder;

    move-result-object v0

    .line 818
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->build()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object p2

    .line 821
    :cond_1b
    if-nez p3, :cond_1e

    .line 822
    return-object p2

    .line 824
    :cond_1e
    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/SplitPresenter;->getFoldingFeatureForHingeType(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/layout/FoldingFeature;

    move-result-object v0

    .line 826
    .local v0, "foldingFeature":Landroidx/window/extensions/layout/FoldingFeature;
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    .line 827
    .local v1, "taskConfiguration":Landroid/content/res/Configuration;
    invoke-direct {p0, v1, p2, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->getPrimaryBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v2

    .line 829
    .local v2, "primaryBounds":Landroid/graphics/Rect;
    invoke-direct {p0, v1, p2, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->getSecondaryBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v3

    .line 831
    .local v3, "secondaryBounds":Landroid/graphics/Rect;
    iget-object v4, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Landroid/util/Size;

    invoke-static {v2, v4}, Landroidx/window/extensions/embedding/SplitPresenter;->boundsSmallerThanMinDimensions(Landroid/graphics/Rect;Landroid/util/Size;)Z

    move-result v4

    if-nez v4, :cond_44

    iget-object v4, p3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Landroid/util/Size;

    .line 832
    invoke-static {v3, v4}, Landroidx/window/extensions/embedding/SplitPresenter;->boundsSmallerThanMinDimensions(Landroid/graphics/Rect;Landroid/util/Size;)Z

    move-result v4

    if-eqz v4, :cond_43

    goto :goto_44

    .line 835
    :cond_43
    return-object p2

    .line 833
    :cond_44
    :goto_44
    sget-object v4, Landroidx/window/extensions/embedding/SplitPresenter;->EXPAND_CONTAINERS_ATTRIBUTES:Landroidx/window/extensions/embedding/SplitAttributes;

    return-object v4
.end method

.method private setAdjacentTaskFragments(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;)V
    .registers 14
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "primaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p3, "secondaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p4, "splitRule"    # Landroidx/window/extensions/embedding/SplitRule;
    .param p5, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 386
    invoke-static {p5}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldShowSplit(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    .line 387
    .local v0, "isStacked":Z
    if-eqz v0, :cond_10

    .line 388
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Landroidx/window/extensions/embedding/SplitPresenter;->clearAdjacentTaskFragments(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V

    goto :goto_1b

    .line 390
    :cond_10
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v2

    .line 391
    invoke-virtual {p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v3

    .line 390
    invoke-virtual {p0, p1, v2, v3, p4}, Landroidx/window/extensions/embedding/SplitPresenter;->setAdjacentTaskFragmentsWithRule(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitRule;)V

    .line 393
    :goto_1b
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v4

    .line 394
    invoke-virtual {p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v5

    .line 393
    move-object v2, p0

    move-object v3, p1

    move-object v6, p4

    move v7, v0

    invoke-virtual/range {v2 .. v7}, Landroidx/window/extensions/embedding/SplitPresenter;->setCompanionTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitRule;Z)V

    .line 397
    const/4 v2, 0x0

    if-nez v0, :cond_40

    .line 398
    invoke-virtual {p5}, Landroidx/window/extensions/embedding/SplitAttributes;->getWindowAttributes()Landroidx/window/extensions/embedding/WindowAttributes;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/window/extensions/embedding/WindowAttributes;->getDimAreaBehavior()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_40

    .line 399
    invoke-static {}, Lcom/android/window/flags/Flags;->fullscreenDimFlag()Z

    move-result v3

    if-eqz v3, :cond_40

    move v3, v1

    goto :goto_41

    :cond_40
    move v3, v2

    .line 400
    .local v3, "dimOnTask":Z
    :goto_41
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v4

    invoke-virtual {p0, p1, v4, v3}, Landroidx/window/extensions/embedding/SplitPresenter;->setTaskFragmentDimOnTask(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Z)V

    .line 401
    invoke-virtual {p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v4

    invoke-virtual {p0, p1, v4, v3}, Landroidx/window/extensions/embedding/SplitPresenter;->setTaskFragmentDimOnTask(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Z)V

    .line 405
    instance-of v4, p4, Landroidx/window/extensions/embedding/SplitPinRule;

    if-eqz v4, :cond_57

    move-object v4, p4

    check-cast v4, Landroidx/window/extensions/embedding/SplitPinRule;

    goto :goto_58

    :cond_57
    const/4 v4, 0x0

    .line 406
    .local v4, "splitPinRule":Landroidx/window/extensions/embedding/SplitPinRule;
    :goto_58
    if-nez v4, :cond_5b

    .line 407
    return-void

    .line 410
    :cond_5b
    if-nez v0, :cond_5e

    goto :goto_5f

    :cond_5e
    move v1, v2

    :goto_5f
    invoke-virtual {p0, p1, p3, v1}, Landroidx/window/extensions/embedding/SplitPresenter;->setTaskFragmentPinned(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    .line 411
    if-eqz v0, :cond_71

    invoke-virtual {v4}, Landroidx/window/extensions/embedding/SplitPinRule;->isSticky()Z

    move-result v1

    if-nez v1, :cond_71

    .line 412
    invoke-virtual {p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->removeSplitPinContainer()V

    .line 414
    :cond_71
    return-void
.end method

.method static shouldShowPlaceholderWhenExpanded(Landroidx/window/extensions/embedding/SplitAttributes;)Z
    .registers 2
    .param p0, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 774
    invoke-static {p0}, Landroidx/window/extensions/embedding/SplitAttributesHelper;->isDraggableExpandType(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v0

    return v0
.end method

.method static shouldShowSplit(Landroidx/window/extensions/embedding/SplitAttributes;)Z
    .registers 2
    .param p0, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 768
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitAttributes;->getSplitType()Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v0

    instance-of v0, v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$ExpandContainersSplitType;

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method static shouldShowSplit(Landroidx/window/extensions/embedding/SplitContainer;)Z
    .registers 2
    .param p0, "splitContainer"    # Landroidx/window/extensions/embedding/SplitContainer;

    .line 764
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitContainer;->getCurrentSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v0

    invoke-static {v0}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldShowSplit(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v0

    return v0
.end method

.method private static shouldSplitByHinge(Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;I)Z
    .registers 6
    .param p0, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p1, "foldingFeature"    # Landroidx/window/extensions/layout/FoldingFeature;
    .param p2, "taskWindowingMode"    # I

    .line 1204
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitAttributes;->getSplitType()Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v0

    instance-of v0, v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$HingeSplitType;

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 1205
    return v1

    .line 1208
    :cond_a
    if-nez p1, :cond_d

    .line 1209
    return v1

    .line 1213
    :cond_d
    invoke-static {p2}, Landroid/app/WindowConfiguration;->inMultiWindowMode(I)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1214
    return v1

    .line 1218
    :cond_14
    invoke-static {p0}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldSplitHorizontally(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v0

    invoke-static {p1}, Landroidx/window/extensions/embedding/SplitPresenter;->isFoldingAreaHorizontal(Landroidx/window/extensions/layout/FoldingFeature;)Z

    move-result v2

    if-ne v0, v2, :cond_1f

    const/4 v1, 0x1

    :cond_1f
    return v1
.end method

.method private static shouldSplitHorizontally(Landroidx/window/extensions/embedding/SplitAttributes;)Z
    .registers 2
    .param p0, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 1158
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitAttributes;->getLayoutDirection()I

    move-result v0

    packed-switch v0, :pswitch_data_c

    .line 1163
    const/4 v0, 0x0

    return v0

    .line 1161
    :pswitch_9
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_c
    .packed-switch 0x4
        :pswitch_9
        :pswitch_9
    .end packed-switch
.end method

.method private static updateSplitAttributesType(Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/embedding/SplitAttributes$SplitType;)Landroidx/window/extensions/embedding/SplitAttributes;
    .registers 3
    .param p0, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p1, "splitTypeToUpdate"    # Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    .line 1013
    new-instance v0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;

    invoke-direct {v0, p0}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;-><init>(Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 1014
    invoke-virtual {v0, p1}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->setSplitType(Landroidx/window/extensions/embedding/SplitAttributes$SplitType;)Landroidx/window/extensions/embedding/SplitAttributes$Builder;

    move-result-object v0

    .line 1015
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->build()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v0

    .line 1013
    return-object v0
.end method


# virtual methods
.method applyActivityStackAttributes(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/ActivityStackAttributes;Landroid/util/Size;)V
    .registers 11
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p3, "attributes"    # Landroidx/window/extensions/embedding/ActivityStackAttributes;
    .param p4, "minDimensions"    # Landroid/util/Size;

    .line 635
    invoke-virtual {p3}, Landroidx/window/extensions/embedding/ActivityStackAttributes;->getRelativeBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-static {v0, p4, p2}, Landroidx/window/extensions/embedding/SplitPresenter;->sanitizeBounds(Landroid/graphics/Rect;Landroid/util/Size;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroid/graphics/Rect;

    move-result-object v0

    .line 637
    .local v0, "relativeBounds":Landroid/graphics/Rect;
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    .line 638
    .local v1, "isFillParent":Z
    if-nez v1, :cond_21

    .line 639
    invoke-static {}, Lcom/android/window/flags/Flags;->fullscreenDimFlag()Z

    move-result v2

    if-eqz v2, :cond_21

    .line 640
    invoke-virtual {p3}, Landroidx/window/extensions/embedding/ActivityStackAttributes;->getWindowAttributes()Landroidx/window/extensions/embedding/WindowAttributes;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/WindowAttributes;->getDimAreaBehavior()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_21

    const/4 v2, 0x1

    goto :goto_22

    :cond_21
    const/4 v2, 0x0

    .line 641
    .local v2, "dimOnTask":Z
    :goto_22
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v3

    .line 643
    .local v3, "fragmentToken":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isAlwaysOnTopOverlay()Z

    move-result v4

    if-eqz v4, :cond_32

    .line 644
    xor-int/lit8 v4, v1, 0x1

    invoke-virtual {p0, p1, p2, v4}, Landroidx/window/extensions/embedding/SplitPresenter;->setTaskFragmentPinned(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    goto :goto_3d

    .line 645
    :cond_32
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isOverlayWithActivityAssociation()Z

    move-result v4

    if-eqz v4, :cond_3d

    .line 646
    xor-int/lit8 v4, v1, 0x1

    invoke-virtual {p0, p1, p2, v4}, Landroidx/window/extensions/embedding/SplitPresenter;->setTaskFragmentIsolatedNavigation(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    .line 651
    :cond_3d
    :goto_3d
    invoke-virtual {p0, p1, p2, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->resizeTaskFragmentIfRegistered(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/graphics/Rect;)V

    .line 652
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroidx/window/extensions/embedding/TaskContainer;->getWindowingModeForTaskFragment(Landroid/graphics/Rect;)I

    move-result v4

    .line 654
    .local v4, "windowingMode":I
    invoke-virtual {p0, p1, p2, v4}, Landroidx/window/extensions/embedding/SplitPresenter;->updateTaskFragmentWindowingModeIfRegistered(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;I)V

    .line 656
    sget-object v5, Landroid/window/TaskFragmentAnimationParams;->DEFAULT:Landroid/window/TaskFragmentAnimationParams;

    invoke-virtual {p0, p1, v3, v5}, Landroidx/window/extensions/embedding/SplitPresenter;->updateAnimationParams(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/window/TaskFragmentAnimationParams;)V

    .line 657
    invoke-virtual {p0, p1, v3, v2}, Landroidx/window/extensions/embedding/SplitPresenter;->setTaskFragmentDimOnTask(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Z)V

    .line 658
    return-void
.end method

.method cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V
    .registers 6
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p3, "shouldFinishDependent"    # Z

    .line 167
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {p2, p3, p0, p1, v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->finish(ZLandroidx/window/extensions/embedding/SplitPresenter;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitController;)V

    .line 169
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskId()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Landroidx/window/extensions/embedding/SplitController;->updateContainersInTaskIfVisible(Landroid/window/WindowContainerTransaction;I)V

    .line 170
    return-void
.end method

.method clearAdjacentTaskFragments(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V
    .registers 6
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;

    .line 592
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0, p2}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 593
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v0, :cond_17

    .line 598
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isLastAdjacentTaskFragmentEqual(Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 600
    return-void

    .line 603
    :cond_10
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->clearLastAdjacentTaskFragment()V

    .line 604
    invoke-super {p0, p1, p2}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->clearAdjacentTaskFragments(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V

    .line 605
    return-void

    .line 594
    :cond_17
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "clearAdjacentTaskFragments on TaskFragment that is not registered with controller."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method computeSplitAttributes(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;Landroid/util/Pair;)Landroidx/window/extensions/embedding/SplitAttributes;
    .registers 23
    .param p1, "taskProperties"    # Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    .param p2, "rule"    # Landroidx/window/extensions/embedding/SplitRule;
    .param p3, "defaultSplitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;",
            "Landroidx/window/extensions/embedding/SplitRule;",
            "Landroidx/window/extensions/embedding/SplitAttributes;",
            "Landroid/util/Pair<",
            "Landroid/util/Size;",
            "Landroid/util/Size;",
            ">;)",
            "Landroidx/window/extensions/embedding/SplitAttributes;"
        }
    .end annotation

    .line 781
    .local p4, "minDimensionsPair":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/util/Size;Landroid/util/Size;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    invoke-virtual/range {p1 .. p1}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v10

    .line 782
    .local v10, "taskConfiguration":Landroid/content/res/Configuration;
    invoke-virtual/range {p1 .. p1}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getTaskMetrics()Landroid/view/WindowMetrics;

    move-result-object v11

    .line 783
    .local v11, "taskWindowMetrics":Landroid/view/WindowMetrics;
    iget-object v3, v0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    .line 784
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/SplitController;->getSplitAttributesCalculator()Landroidx/window/extensions/core/util/function/Function;

    move-result-object v12

    .line 785
    .local v12, "calculator":Landroidx/window/extensions/core/util/function/Function;, "Landroidx/window/extensions/core/util/function/Function<Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;Landroidx/window/extensions/embedding/SplitAttributes;>;"
    move-object/from16 v13, p2

    invoke-virtual {v13, v11}, Landroidx/window/extensions/embedding/SplitRule;->checkParentMetrics(Landroid/view/WindowMetrics;)Z

    move-result v14

    .line 786
    .local v14, "areDefaultConstraintsSatisfied":Z
    if-nez v12, :cond_28

    .line 787
    if-nez v14, :cond_21

    .line 788
    sget-object v3, Landroidx/window/extensions/embedding/SplitPresenter;->EXPAND_CONTAINERS_ATTRIBUTES:Landroidx/window/extensions/embedding/SplitAttributes;

    return-object v3

    .line 790
    :cond_21
    move-object/from16 v15, p3

    invoke-direct {v0, v1, v15, v2}, Landroidx/window/extensions/embedding/SplitPresenter;->sanitizeSplitAttributes(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;Landroid/util/Pair;)Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v3

    return-object v3

    .line 793
    :cond_28
    move-object/from16 v15, p3

    iget-object v3, v0, Landroidx/window/extensions/embedding/SplitPresenter;->mWindowLayoutComponent:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    .line 794
    invoke-virtual/range {p1 .. p1}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getDisplayId()I

    move-result v4

    iget-object v5, v10, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v3, v4, v5}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->getCurrentWindowLayoutInfo(ILandroid/app/WindowConfiguration;)Landroidx/window/extensions/layout/WindowLayoutInfo;

    move-result-object v16

    .line 796
    .local v16, "windowLayoutInfo":Landroidx/window/extensions/layout/WindowLayoutInfo;
    new-instance v17, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;

    .line 798
    invoke-virtual/range {p2 .. p2}, Landroidx/window/extensions/embedding/SplitRule;->getTag()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v3, v17

    move-object v4, v11

    move-object v5, v10

    move-object/from16 v6, v16

    move-object/from16 v7, p3

    move v8, v14

    invoke-direct/range {v3 .. v9}, Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;-><init>(Landroid/view/WindowMetrics;Landroid/content/res/Configuration;Landroidx/window/extensions/layout/WindowLayoutInfo;Landroidx/window/extensions/embedding/SplitAttributes;ZLjava/lang/String;)V

    .line 799
    .local v3, "params":Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;
    invoke-interface {v12, v3}, Landroidx/window/extensions/core/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/window/extensions/embedding/SplitAttributes;

    .line 800
    .local v4, "splitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    invoke-direct {v0, v1, v4, v2}, Landroidx/window/extensions/embedding/SplitPresenter;->sanitizeSplitAttributes(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;Landroid/util/Pair;)Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v5

    return-object v5
.end method

.method createNewSplitContainer(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/app/Activity;Landroidx/window/extensions/embedding/SplitPairRule;Landroidx/window/extensions/embedding/SplitAttributes;)V
    .registers 26
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "primaryActivity"    # Landroid/app/Activity;
    .param p3, "secondaryActivity"    # Landroid/app/Activity;
    .param p4, "rule"    # Landroidx/window/extensions/embedding/SplitPairRule;
    .param p5, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 225
    move-object/from16 v6, p0

    move-object/from16 v14, p5

    move-object/from16 v15, p2

    invoke-virtual {v6, v15}, Landroidx/window/extensions/embedding/SplitPresenter;->getTaskProperties(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v13

    .line 226
    .local v13, "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    const/4 v0, 0x0

    invoke-virtual {v6, v0, v13, v14}, Landroidx/window/extensions/embedding/SplitPresenter;->getRelBoundsForPosition(ILandroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;)Landroid/graphics/Rect;

    move-result-object v16

    .line 228
    .local v16, "primaryRelBounds":Landroid/graphics/Rect;
    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, v16

    move-object/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Landroidx/window/extensions/embedding/SplitPresenter;->prepareContainerForActivity(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/graphics/Rect;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v12

    .line 231
    .local v12, "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    const/4 v0, 0x1

    invoke-virtual {v6, v0, v13, v14}, Landroidx/window/extensions/embedding/SplitPresenter;->getRelBoundsForPosition(ILandroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;)Landroid/graphics/Rect;

    move-result-object v17

    .line 233
    .local v17, "secondaryRelBounds":Landroid/graphics/Rect;
    iget-object v0, v6, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    move-object/from16 v11, p3

    invoke-virtual {v0, v11}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v10

    .line 235
    .local v10, "curSecondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    move-object v0, v12

    .line 236
    .local v0, "containerToAvoid":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v10, :cond_40

    if-eq v10, v12, :cond_40

    .line 237
    invoke-virtual/range {p4 .. p4}, Landroidx/window/extensions/embedding/SplitPairRule;->shouldClearTop()Z

    move-result v1

    if-nez v1, :cond_3c

    invoke-virtual {v12, v10}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isAbove(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z

    move-result v1

    if-eqz v1, :cond_40

    .line 240
    :cond_3c
    move-object v0, v10

    move-object/from16 v18, v0

    goto :goto_42

    .line 242
    :cond_40
    move-object/from16 v18, v0

    .end local v0    # "containerToAvoid":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .local v18, "containerToAvoid":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :goto_42
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, v17

    move-object/from16 v4, p5

    move-object/from16 v5, v18

    invoke-direct/range {v0 .. v5}, Landroidx/window/extensions/embedding/SplitPresenter;->prepareContainerForActivity(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/graphics/Rect;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v19

    .line 246
    .local v19, "secondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    move-object v2, v12

    move-object/from16 v3, v19

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Landroidx/window/extensions/embedding/SplitPresenter;->setAdjacentTaskFragments(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 249
    iget-object v7, v6, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    move-object/from16 v8, p1

    move-object v9, v12

    move-object v0, v10

    .end local v10    # "curSecondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .local v0, "curSecondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    move-object/from16 v10, p2

    move-object/from16 v11, v19

    move-object v1, v12

    .end local v12    # "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .local v1, "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    move-object/from16 v12, p4

    move-object v2, v13

    .end local v13    # "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    .local v2, "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    move-object/from16 v13, p5

    invoke-virtual/range {v7 .. v13}, Landroidx/window/extensions/embedding/SplitController;->registerSplit(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/app/Activity;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 251
    return-void
.end method

.method createNewSplitWithEmptySideContainer(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/content/Intent;Landroidx/window/extensions/embedding/SplitPairRule;Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 26
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "primaryActivity"    # Landroid/app/Activity;
    .param p3, "secondaryIntent"    # Landroid/content/Intent;
    .param p4, "rule"    # Landroidx/window/extensions/embedding/SplitPairRule;
    .param p5, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 181
    move-object/from16 v6, p0

    move-object/from16 v14, p2

    move-object/from16 v15, p5

    invoke-virtual {v6, v14}, Landroidx/window/extensions/embedding/SplitPresenter;->getTaskProperties(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v13

    .line 182
    .local v13, "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    const/4 v0, 0x0

    invoke-virtual {v6, v0, v13, v15}, Landroidx/window/extensions/embedding/SplitPresenter;->getRelBoundsForPosition(ILandroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;)Landroid/graphics/Rect;

    move-result-object v16

    .line 184
    .local v16, "primaryRelBounds":Landroid/graphics/Rect;
    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, v16

    move-object/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Landroidx/window/extensions/embedding/SplitPresenter;->prepareContainerForActivity(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/graphics/Rect;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v17

    .line 188
    .local v17, "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual/range {v17 .. v17}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskId()I

    move-result v12

    .line 189
    .local v12, "taskId":I
    new-instance v0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    iget-object v1, v6, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-direct {v0, v1, v12, v14}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;-><init>(Landroidx/window/extensions/embedding/SplitController;ILandroid/app/Activity;)V

    .line 191
    move-object/from16 v11, p3

    invoke-virtual {v0, v11}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->setPendingAppearedIntent(Landroid/content/Intent;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->build()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v18

    .line 192
    .local v18, "secondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    const/4 v0, 0x1

    invoke-virtual {v6, v0, v13, v15}, Landroidx/window/extensions/embedding/SplitPresenter;->getRelBoundsForPosition(ILandroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;)Landroid/graphics/Rect;

    move-result-object v10

    .line 194
    .local v10, "secondaryRelBounds":Landroid/graphics/Rect;
    iget-object v0, v6, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0, v12}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    .line 195
    invoke-virtual {v0, v10}, Landroidx/window/extensions/embedding/TaskContainer;->getWindowingModeForTaskFragment(Landroid/graphics/Rect;)I

    move-result v19

    .line 196
    .local v19, "windowingMode":I
    invoke-virtual/range {v18 .. v18}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v2

    .line 197
    invoke-virtual/range {p2 .. p2}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v3

    .line 196
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v4, v10

    move/from16 v5, v19

    invoke-virtual/range {v0 .. v5}, Landroidx/window/extensions/embedding/SplitPresenter;->createTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/graphics/Rect;I)V

    .line 198
    invoke-virtual/range {v18 .. v18}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    move-object/from16 v9, p1

    invoke-virtual {v6, v9, v0, v15}, Landroidx/window/extensions/embedding/SplitPresenter;->updateAnimationParams(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 201
    move-object/from16 v0, p0

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Landroidx/window/extensions/embedding/SplitPresenter;->setAdjacentTaskFragments(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 204
    iget-object v7, v6, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    move-object/from16 v8, p1

    move-object/from16 v9, v17

    move-object v0, v10

    .end local v10    # "secondaryRelBounds":Landroid/graphics/Rect;
    .local v0, "secondaryRelBounds":Landroid/graphics/Rect;
    move-object/from16 v10, p2

    move-object/from16 v11, v18

    move v1, v12

    .end local v12    # "taskId":I
    .local v1, "taskId":I
    move-object/from16 v12, p4

    move-object v2, v13

    .end local v13    # "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    .local v2, "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    move-object/from16 v13, p5

    invoke-virtual/range {v7 .. v13}, Landroidx/window/extensions/embedding/SplitController;->registerSplit(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/app/Activity;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 207
    return-object v18
.end method

.method createParentContainerInfoFromTaskProperties(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;)Landroidx/window/extensions/embedding/ParentContainerInfo;
    .registers 6
    .param p1, "taskProperties"    # Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    .line 1244
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 1245
    .local v0, "configuration":Landroid/content/res/Configuration;
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mWindowLayoutComponent:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    .line 1246
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getDisplayId()I

    move-result v2

    iget-object v3, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v1, v2, v3}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->getCurrentWindowLayoutInfo(ILandroid/app/WindowConfiguration;)Landroidx/window/extensions/layout/WindowLayoutInfo;

    move-result-object v1

    .line 1248
    .local v1, "windowLayoutInfo":Landroidx/window/extensions/layout/WindowLayoutInfo;
    new-instance v2, Landroidx/window/extensions/embedding/ParentContainerInfo;

    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getTaskMetrics()Landroid/view/WindowMetrics;

    move-result-object v3

    invoke-direct {v2, v3, v0, v1}, Landroidx/window/extensions/embedding/ParentContainerInfo;-><init>(Landroid/view/WindowMetrics;Landroid/content/res/Configuration;Landroidx/window/extensions/layout/WindowLayoutInfo;)V

    return-object v2
.end method

.method createTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentCreationParams;)V
    .registers 7
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentOptions"    # Landroid/window/TaskFragmentCreationParams;

    .line 488
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    .line 489
    invoke-virtual {p2}, Landroid/window/TaskFragmentCreationParams;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v1

    .line 488
    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 490
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v0, :cond_46

    .line 495
    invoke-virtual {p2}, Landroid/window/TaskFragmentCreationParams;->getInitialRelativeBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setLastRequestedBounds(Landroid/graphics/Rect;)V

    .line 496
    invoke-virtual {p2}, Landroid/window/TaskFragmentCreationParams;->getWindowingMode()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setLastRequestedWindowingMode(I)V

    .line 497
    invoke-super {p0, p1, p2}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->createTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentCreationParams;)V

    .line 500
    nop

    .line 501
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->getSplitPinContainer()Landroidx/window/extensions/embedding/SplitPinContainer;

    move-result-object v1

    .line 502
    .local v1, "pinnedContainer":Landroidx/window/extensions/embedding/SplitPinContainer;
    if-eqz v1, :cond_34

    .line 503
    nop

    .line 504
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitPinContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v2

    .line 503
    invoke-virtual {p0, p1, v2}, Landroidx/window/extensions/embedding/SplitPresenter;->reorderTaskFragmentToFront(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V

    .line 506
    :cond_34
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v2

    .line 507
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskContainer;->getAlwaysOnTopOverlayContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    .line 508
    .local v2, "alwaysOnTopOverlayContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v2, :cond_45

    .line 509
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {p0, p1, v3}, Landroidx/window/extensions/embedding/SplitPresenter;->reorderTaskFragmentToFront(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V

    .line 511
    :cond_45
    return-void

    .line 491
    .end local v1    # "pinnedContainer":Landroidx/window/extensions/embedding/SplitPinContainer;
    .end local v2    # "alwaysOnTopOverlayContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_46
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Creating a TaskFragment that is not registered with controller."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method expandSplitContainerIfNeeded(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitContainer;Landroid/app/Activity;Landroid/app/Activity;Landroid/content/Intent;)I
    .registers 22
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "splitContainer"    # Landroidx/window/extensions/embedding/SplitContainer;
    .param p3, "primaryActivity"    # Landroid/app/Activity;
    .param p4, "secondaryActivity"    # Landroid/app/Activity;
    .param p5, "secondaryIntent"    # Landroid/content/Intent;

    .line 714
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p5

    if-nez p4, :cond_13

    if-eqz v8, :cond_b

    goto :goto_13

    .line 715
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Either secondaryActivity or secondaryIntent must be non-null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 719
    :cond_13
    :goto_13
    if-eqz p4, :cond_1d

    .line 720
    invoke-static/range {p3 .. p4}, Landroidx/window/extensions/embedding/SplitPresenter;->getActivitiesMinDimensionsPair(Landroid/app/Activity;Landroid/app/Activity;)Landroid/util/Pair;

    move-result-object v0

    move-object/from16 v9, p3

    move-object v10, v0

    .local v0, "minDimensionsPair":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/util/Size;Landroid/util/Size;>;"
    goto :goto_24

    .line 722
    .end local v0    # "minDimensionsPair":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/util/Size;Landroid/util/Size;>;"
    :cond_1d
    move-object/from16 v9, p3

    invoke-static {v9, v8}, Landroidx/window/extensions/embedding/SplitPresenter;->getActivityIntentMinDimensionsPair(Landroid/app/Activity;Landroid/content/Intent;)Landroid/util/Pair;

    move-result-object v0

    move-object v10, v0

    .line 726
    .local v10, "minDimensionsPair":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/util/Size;Landroid/util/Size;>;"
    :goto_24
    invoke-virtual/range {p2 .. p2}, Landroidx/window/extensions/embedding/SplitContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v11

    .line 727
    .local v11, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    nop

    .line 728
    invoke-virtual {v11}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskProperties()Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v0

    invoke-virtual/range {p2 .. p2}, Landroidx/window/extensions/embedding/SplitContainer;->getCurrentSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v1

    .line 727
    invoke-direct {v6, v0, v1, v10}, Landroidx/window/extensions/embedding/SplitPresenter;->sanitizeSplitAttributes(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;Landroid/util/Pair;)Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v12

    .line 730
    .local v12, "splitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    move-object/from16 v13, p2

    invoke-virtual {v13, v12}, Landroidx/window/extensions/embedding/SplitContainer;->updateCurrentSplitAttributes(Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 731
    invoke-static {v12}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldShowSplit(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v0

    if-nez v0, :cond_88

    .line 734
    invoke-virtual/range {p2 .. p2}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getInfo()Landroid/window/TaskFragmentInfo;

    move-result-object v0

    if-eqz v0, :cond_86

    .line 735
    invoke-virtual/range {p2 .. p2}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getInfo()Landroid/window/TaskFragmentInfo;

    move-result-object v0

    if-nez v0, :cond_55

    goto :goto_86

    .line 738
    :cond_55
    nop

    .line 739
    invoke-virtual/range {p2 .. p2}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v14

    .line 740
    .local v14, "primaryToken":Landroid/os/IBinder;
    nop

    .line 741
    invoke-virtual/range {p2 .. p2}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v15

    .line 742
    .local v15, "secondaryToken":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    invoke-virtual {v6, v7, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->expandTaskFragment(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 743
    invoke-virtual/range {p2 .. p2}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    invoke-virtual {v6, v7, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->expandTaskFragment(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 745
    nop

    .line 746
    invoke-virtual/range {p2 .. p2}, Landroidx/window/extensions/embedding/SplitContainer;->getSplitRule()Landroidx/window/extensions/embedding/SplitRule;

    move-result-object v4

    .line 745
    const/4 v5, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v14

    move-object v3, v15

    invoke-virtual/range {v0 .. v5}, Landroidx/window/extensions/embedding/SplitPresenter;->setCompanionTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitRule;Z)V

    .line 747
    const/4 v0, 0x1

    return v0

    .line 736
    .end local v14    # "primaryToken":Landroid/os/IBinder;
    .end local v15    # "secondaryToken":Landroid/os/IBinder;
    :cond_86
    :goto_86
    const/4 v0, 0x2

    return v0

    .line 749
    :cond_88
    const/4 v0, 0x0

    return v0
.end method

.method expandTaskFragment(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 759
    invoke-super {p0, p1, p2}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->expandTaskFragment(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 760
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroidx/window/extensions/embedding/SplitController;->updateDivider(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V

    .line 761
    return-void
.end method

.method getFoldingFeature(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;)Landroidx/window/extensions/layout/FoldingFeature;
    .registers 11
    .param p1, "taskProperties"    # Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    .line 1131
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getDisplayId()I

    move-result v0

    .line 1132
    .local v0, "displayId":I
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget-object v1, v1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    .line 1134
    .local v1, "windowConfiguration":Landroid/app/WindowConfiguration;
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mWindowLayoutComponent:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    .line 1135
    invoke-virtual {v2, v0, v1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->getCurrentWindowLayoutInfo(ILandroid/app/WindowConfiguration;)Landroidx/window/extensions/layout/WindowLayoutInfo;

    move-result-object v2

    .line 1136
    .local v2, "info":Landroidx/window/extensions/layout/WindowLayoutInfo;
    invoke-virtual {v2}, Landroidx/window/extensions/layout/WindowLayoutInfo;->getDisplayFeatures()Ljava/util/List;

    move-result-object v3

    .line 1137
    .local v3, "displayFeatures":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/layout/DisplayFeature;>;"
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_1c

    .line 1138
    return-object v5

    .line 1140
    :cond_1c
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1141
    .local v4, "foldingFeatures":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/layout/FoldingFeature;>;"
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_25
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/window/extensions/layout/DisplayFeature;

    .line 1142
    .local v7, "displayFeature":Landroidx/window/extensions/layout/DisplayFeature;
    instance-of v8, v7, Landroidx/window/extensions/layout/FoldingFeature;

    if-eqz v8, :cond_3b

    .line 1143
    move-object v8, v7

    check-cast v8, Landroidx/window/extensions/layout/FoldingFeature;

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1145
    .end local v7    # "displayFeature":Landroidx/window/extensions/layout/DisplayFeature;
    :cond_3b
    goto :goto_25

    .line 1147
    :cond_3c
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x1

    if-eq v6, v7, :cond_44

    .line 1148
    return-object v5

    .line 1150
    :cond_44
    const/4 v5, 0x0

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/window/extensions/layout/FoldingFeature;

    return-object v5
.end method

.method getRelBoundsForPosition(ILandroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;)Landroid/graphics/Rect;
    .registers 7
    .param p1, "position"    # I
    .param p2, "taskProperties"    # Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    .param p3, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 903
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 904
    .local v0, "taskConfiguration":Landroid/content/res/Configuration;
    invoke-direct {p0, p2, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getFoldingFeatureForHingeType(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/layout/FoldingFeature;

    move-result-object v1

    .line 906
    .local v1, "foldingFeature":Landroidx/window/extensions/layout/FoldingFeature;
    invoke-static {p3}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldShowSplit(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v2

    if-nez v2, :cond_14

    .line 907
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    return-object v2

    .line 910
    :cond_14
    packed-switch p1, :pswitch_data_2c

    .line 919
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .local v2, "bounds":Landroid/graphics/Rect;
    goto :goto_27

    .line 915
    .end local v2    # "bounds":Landroid/graphics/Rect;
    :pswitch_1d
    invoke-direct {p0, v0, p3, v1}, Landroidx/window/extensions/embedding/SplitPresenter;->getSecondaryBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v2

    .line 916
    .restart local v2    # "bounds":Landroid/graphics/Rect;
    goto :goto_27

    .line 912
    .end local v2    # "bounds":Landroid/graphics/Rect;
    :pswitch_22
    invoke-direct {p0, v0, p3, v1}, Landroidx/window/extensions/embedding/SplitPresenter;->getPrimaryBounds(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/layout/FoldingFeature;)Landroid/graphics/Rect;

    move-result-object v2

    .line 913
    .restart local v2    # "bounds":Landroid/graphics/Rect;
    nop

    .line 923
    :goto_27
    invoke-virtual {p2, v2}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->translateAbsoluteBoundsToRelativeBounds(Landroid/graphics/Rect;)V

    .line 924
    return-object v2

    nop

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_22
        :pswitch_1d
    .end packed-switch
.end method

.method getTaskProperties(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    .registers 4
    .param p1, "activity"    # Landroid/app/Activity;

    .line 1228
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    .line 1229
    invoke-virtual {v1, p1}, Landroidx/window/extensions/embedding/SplitController;->getTaskId(Landroid/app/Activity;)I

    move-result v1

    .line 1228
    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    .line 1230
    .local v0, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    if-eqz v0, :cond_13

    .line 1231
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskProperties()Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v1

    return-object v1

    .line 1233
    :cond_13
    invoke-static {p1}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getTaskPropertiesFromActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v1

    return-object v1
.end method

.method getTaskWindowMetrics(Landroid/app/Activity;)Landroid/view/WindowMetrics;
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;

    .line 1238
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitPresenter;->getTaskProperties(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getTaskMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    return-object v0
.end method

.method resizeTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/graphics/Rect;)V
    .registers 7
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "relBounds"    # Landroid/graphics/Rect;

    .line 516
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0, p2}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 517
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v0, :cond_16

    .line 522
    invoke-virtual {v0, p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->areLastRequestedBoundsEqual(Landroid/graphics/Rect;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 524
    return-void

    .line 527
    :cond_f
    invoke-virtual {v0, p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setLastRequestedBounds(Landroid/graphics/Rect;)V

    .line 528
    invoke-super {p0, p1, p2, p3}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->resizeTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/graphics/Rect;)V

    .line 529
    return-void

    .line 518
    :cond_16
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Resizing a TaskFragment that is not registered with controller."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method resizeTaskFragmentIfRegistered(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/graphics/Rect;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p3, "relBounds"    # Landroid/graphics/Rect;

    .line 469
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getInfo()Landroid/window/TaskFragmentInfo;

    move-result-object v0

    if-nez v0, :cond_7

    .line 470
    return-void

    .line 472
    :cond_7
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->resizeTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/graphics/Rect;)V

    .line 473
    return-void
.end method

.method setAdjacentTaskFragments(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;)V
    .registers 9
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "primary"    # Landroid/os/IBinder;
    .param p3, "secondary"    # Landroid/os/IBinder;
    .param p4, "adjacentParams"    # Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;

    .line 571
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0, p2}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 572
    .local v0, "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v1, p3}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    .line 573
    .local v1, "secondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v0, :cond_27

    if-eqz v1, :cond_27

    .line 578
    invoke-virtual {v0, p3, p4}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isLastAdjacentTaskFragmentEqual(Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 579
    invoke-virtual {v1, p2, p4}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isLastAdjacentTaskFragmentEqual(Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 581
    return-void

    .line 584
    :cond_1d
    invoke-virtual {v0, p3, p4}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setLastAdjacentTaskFragment(Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;)V

    .line 585
    invoke-virtual {v1, p2, p4}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setLastAdjacentTaskFragment(Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;)V

    .line 586
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->setAdjacentTaskFragments(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;)V

    .line 587
    return-void

    .line 574
    :cond_27
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "setAdjacentTaskFragments on TaskFragment that is not registered with controller."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method setCompanionTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;)V
    .registers 7
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "primary"    # Landroid/os/IBinder;
    .param p3, "secondary"    # Landroid/os/IBinder;

    .line 610
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0, p2}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 611
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v0, :cond_16

    .line 616
    invoke-virtual {v0, p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isLastCompanionTaskFragmentEqual(Landroid/os/IBinder;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 618
    return-void

    .line 621
    :cond_f
    invoke-virtual {v0, p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setLastCompanionTaskFragment(Landroid/os/IBinder;)V

    .line 622
    invoke-super {p0, p1, p2, p3}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->setCompanionTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;)V

    .line 623
    return-void

    .line 612
    :cond_16
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "setCompanionTaskFragment on TaskFragment that is not registered with controller."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method setTaskFragmentDimOnTask(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Z)V
    .registers 7
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "dimOnTask"    # Z

    .line 688
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0, p2}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 689
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v0, :cond_16

    .line 694
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isLastDimOnTask()Z

    move-result v1

    if-ne v1, p3, :cond_f

    .line 695
    return-void

    .line 698
    :cond_f
    invoke-virtual {v0, p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setLastDimOnTask(Z)V

    .line 699
    invoke-super {p0, p1, p2, p3}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->setTaskFragmentDimOnTask(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Z)V

    .line 700
    return-void

    .line 690
    :cond_16
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "setTaskFragmentDimOnTask on TaskFragment that is not registered with controller."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method setTaskFragmentIsolatedNavigation(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p3, "isolatedNavigationEnabled"    # Z

    .line 427
    invoke-static {}, Lcom/android/window/flags/Flags;->activityEmbeddingOverlayPresentationFlag()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isOverlay()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 428
    return-void

    .line 430
    :cond_d
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isIsolatedNavigationEnabled()Z

    move-result v0

    if-ne v0, p3, :cond_14

    .line 431
    return-void

    .line 433
    :cond_14
    invoke-virtual {p2, p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setIsolatedNavigationEnabled(Z)V

    .line 434
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->setTaskFragmentIsolatedNavigation(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Z)V

    .line 436
    return-void
.end method

.method setTaskFragmentPinned(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p3, "pinned"    # Z

    .line 450
    invoke-static {}, Lcom/android/window/flags/Flags;->activityEmbeddingOverlayPresentationFlag()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isOverlay()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 451
    return-void

    .line 453
    :cond_d
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isPinned()Z

    move-result v0

    if-ne v0, p3, :cond_14

    .line 454
    return-void

    .line 456
    :cond_14
    invoke-virtual {p2, p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setPinned(Z)V

    .line 457
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->setTaskFragmentPinned(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Z)V

    .line 458
    return-void
.end method

.method startActivityToSide(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/content/Intent;Landroid/os/Bundle;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;Z)V
    .registers 31
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "launchingActivity"    # Landroid/app/Activity;
    .param p3, "activityIntent"    # Landroid/content/Intent;
    .param p4, "activityOptions"    # Landroid/os/Bundle;
    .param p5, "rule"    # Landroidx/window/extensions/embedding/SplitRule;
    .param p6, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p7, "isPlaceholder"    # Z

    .line 300
    move-object/from16 v12, p0

    move-object/from16 v13, p2

    move-object/from16 v14, p6

    invoke-virtual {v12, v13}, Landroidx/window/extensions/embedding/SplitPresenter;->getTaskProperties(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v15

    .line 301
    .local v15, "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    const/4 v0, 0x0

    invoke-virtual {v12, v0, v15, v14}, Landroidx/window/extensions/embedding/SplitPresenter;->getRelBoundsForPosition(ILandroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;)Landroid/graphics/Rect;

    move-result-object v11

    .line 303
    .local v11, "primaryRelBounds":Landroid/graphics/Rect;
    const/4 v0, 0x1

    invoke-virtual {v12, v0, v15, v14}, Landroidx/window/extensions/embedding/SplitPresenter;->getRelBoundsForPosition(ILandroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;)Landroid/graphics/Rect;

    move-result-object v16

    .line 306
    .local v16, "secondaryRelBounds":Landroid/graphics/Rect;
    iget-object v0, v12, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0, v13}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 308
    .local v0, "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-nez v0, :cond_31

    .line 309
    new-instance v1, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    iget-object v2, v12, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    .line 310
    invoke-virtual/range {p2 .. p2}, Landroid/app/Activity;->getTaskId()I

    move-result v3

    invoke-direct {v1, v2, v3, v13}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;-><init>(Landroidx/window/extensions/embedding/SplitController;ILandroid/app/Activity;)V

    .line 311
    invoke-virtual {v1, v13}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->setPendingAppearedActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->build()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    move-object v10, v0

    goto :goto_32

    .line 308
    :cond_31
    move-object v10, v0

    .line 314
    .end local v0    # "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .local v10, "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :goto_32
    invoke-virtual {v10}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskId()I

    move-result v9

    .line 315
    .local v9, "taskId":I
    new-instance v0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    iget-object v1, v12, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-direct {v0, v1, v9, v13}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;-><init>(Landroidx/window/extensions/embedding/SplitController;ILandroid/app/Activity;)V

    .line 317
    move-object/from16 v8, p3

    invoke-virtual {v0, v8}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->setPendingAppearedIntent(Landroid/content/Intent;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    move-result-object v0

    .line 320
    invoke-virtual {v0, v10}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->setPairedPrimaryContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    move-result-object v0

    .line 321
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->build()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v17

    .line 322
    .local v17, "secondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    iget-object v0, v12, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0, v9}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v7

    .line 323
    .local v7, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    invoke-virtual {v7, v11}, Landroidx/window/extensions/embedding/TaskContainer;->getWindowingModeForTaskFragment(Landroid/graphics/Rect;)I

    move-result v18

    .line 325
    .local v18, "windowingMode":I
    iget-object v0, v12, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    move-object/from16 v1, p1

    move-object v2, v10

    move-object/from16 v3, p2

    move-object/from16 v4, v17

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    invoke-virtual/range {v0 .. v6}, Landroidx/window/extensions/embedding/SplitController;->registerSplit(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/app/Activity;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 327
    invoke-virtual {v10}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v2

    .line 328
    invoke-virtual/range {v17 .. v17}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v5

    .line 327
    move-object/from16 v0, p0

    move-object v3, v11

    move-object/from16 v4, p2

    move-object/from16 v6, v16

    move-object/from16 v19, v7

    .end local v7    # "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    .local v19, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move/from16 v20, v9

    .end local v9    # "taskId":I
    .local v20, "taskId":I
    move-object/from16 v9, p5

    move-object/from16 v21, v10

    .end local v10    # "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .local v21, "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    move/from16 v10, v18

    move-object/from16 v22, v11

    .end local v11    # "primaryRelBounds":Landroid/graphics/Rect;
    .local v22, "primaryRelBounds":Landroid/graphics/Rect;
    move-object/from16 v11, p6

    invoke-virtual/range {v0 .. v11}, Landroidx/window/extensions/embedding/SplitPresenter;->startActivityToSide(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/graphics/Rect;Landroid/app/Activity;Landroid/os/IBinder;Landroid/graphics/Rect;Landroid/content/Intent;Landroid/os/Bundle;Landroidx/window/extensions/embedding/SplitRule;ILandroidx/window/extensions/embedding/SplitAttributes;)V

    .line 330
    if-eqz p7, :cond_95

    .line 332
    invoke-virtual/range {v21 .. v21}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    move-object/from16 v1, p1

    invoke-virtual {v1, v0}, Landroid/window/WindowContainerTransaction;->requestFocusOnTaskFragment(Landroid/os/IBinder;)Landroid/window/WindowContainerTransaction;

    goto :goto_97

    .line 330
    :cond_95
    move-object/from16 v1, p1

    .line 334
    :goto_97
    return-void
.end method

.method updateAnimationParams(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/window/TaskFragmentAnimationParams;)V
    .registers 7
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "animationParams"    # Landroid/window/TaskFragmentAnimationParams;

    .line 552
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0, p2}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 553
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v0, :cond_16

    .line 558
    invoke-virtual {v0, p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->areLastRequestedAnimationParamsEqual(Landroid/window/TaskFragmentAnimationParams;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 560
    return-void

    .line 563
    :cond_f
    invoke-virtual {v0, p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setLastRequestAnimationParams(Landroid/window/TaskFragmentAnimationParams;)V

    .line 564
    invoke-super {p0, p1, p2, p3}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->updateAnimationParams(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/window/TaskFragmentAnimationParams;)V

    .line 565
    return-void

    .line 554
    :cond_16
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Setting animation params for a TaskFragment that is not registered with controller."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method updateSplitContainer(Landroidx/window/extensions/embedding/SplitContainer;Landroid/window/WindowContainerTransaction;)V
    .registers 20
    .param p1, "splitContainer"    # Landroidx/window/extensions/embedding/SplitContainer;
    .param p2, "wct"    # Landroid/window/WindowContainerTransaction;

    .line 345
    move-object/from16 v6, p0

    move-object/from16 v7, p2

    invoke-virtual/range {p1 .. p1}, Landroidx/window/extensions/embedding/SplitContainer;->getSplitRule()Landroidx/window/extensions/embedding/SplitRule;

    move-result-object v8

    .line 346
    .local v8, "rule":Landroidx/window/extensions/embedding/SplitRule;
    invoke-virtual/range {p1 .. p1}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v9

    .line 347
    .local v9, "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual/range {p1 .. p1}, Landroidx/window/extensions/embedding/SplitContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v10

    .line 348
    .local v10, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    invoke-virtual {v10}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskProperties()Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v11

    .line 349
    .local v11, "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    invoke-virtual/range {p1 .. p1}, Landroidx/window/extensions/embedding/SplitContainer;->getCurrentSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v12

    .line 350
    .local v12, "splitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    const/4 v0, 0x0

    invoke-virtual {v6, v0, v11, v12}, Landroidx/window/extensions/embedding/SplitPresenter;->getRelBoundsForPosition(ILandroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;)Landroid/graphics/Rect;

    move-result-object v13

    .line 352
    .local v13, "primaryRelBounds":Landroid/graphics/Rect;
    const/4 v1, 0x1

    invoke-virtual {v6, v1, v11, v12}, Landroidx/window/extensions/embedding/SplitPresenter;->getRelBoundsForPosition(ILandroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitAttributes;)Landroid/graphics/Rect;

    move-result-object v14

    .line 354
    .local v14, "secondaryRelBounds":Landroid/graphics/Rect;
    invoke-virtual/range {p1 .. p1}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v15

    .line 356
    .local v15, "secondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual/range {p1 .. p1}, Landroidx/window/extensions/embedding/SplitContainer;->isPlaceholderContainer()Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 357
    const/4 v2, 0x0

    invoke-virtual {v15, v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->areLastRequestedBoundsEqual(Landroid/graphics/Rect;)Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 358
    invoke-virtual {v14}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3b

    move v0, v1

    goto :goto_3c

    :cond_3b
    nop

    :goto_3c
    move/from16 v16, v0

    .line 363
    .local v16, "isPlaceholderBecomingSplit":Z
    invoke-virtual {v6, v7, v9, v13}, Landroidx/window/extensions/embedding/SplitPresenter;->resizeTaskFragmentIfRegistered(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/graphics/Rect;)V

    .line 364
    invoke-virtual {v6, v7, v15, v14}, Landroidx/window/extensions/embedding/SplitPresenter;->resizeTaskFragmentIfRegistered(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/graphics/Rect;)V

    .line 365
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object v2, v9

    move-object v3, v15

    move-object v4, v8

    move-object v5, v12

    invoke-direct/range {v0 .. v5}, Landroidx/window/extensions/embedding/SplitPresenter;->setAdjacentTaskFragments(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 367
    if-eqz v16, :cond_58

    .line 369
    invoke-virtual {v9}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/window/WindowContainerTransaction;->requestFocusOnTaskFragment(Landroid/os/IBinder;)Landroid/window/WindowContainerTransaction;

    .line 371
    :cond_58
    invoke-virtual {v10, v13}, Landroidx/window/extensions/embedding/TaskContainer;->getWindowingModeForTaskFragment(Landroid/graphics/Rect;)I

    move-result v0

    .line 373
    .local v0, "windowingMode":I
    invoke-virtual {v6, v7, v9, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->updateTaskFragmentWindowingModeIfRegistered(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;I)V

    .line 374
    invoke-virtual {v6, v7, v15, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->updateTaskFragmentWindowingModeIfRegistered(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;I)V

    .line 375
    invoke-virtual {v9}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v6, v7, v1, v12}, Landroidx/window/extensions/embedding/SplitPresenter;->updateAnimationParams(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 376
    invoke-virtual {v15}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v6, v7, v1, v12}, Landroidx/window/extensions/embedding/SplitPresenter;->updateAnimationParams(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 377
    iget-object v1, v6, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v1, v7, v10}, Landroidx/window/extensions/embedding/SplitController;->updateDivider(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V

    .line 378
    return-void
.end method

.method updateTaskFragmentWindowingModeIfRegistered(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;I)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p3, "windowingMode"    # I

    .line 480
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getInfo()Landroid/window/TaskFragmentInfo;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 481
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p3}, Landroidx/window/extensions/embedding/SplitPresenter;->updateWindowingMode(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;I)V

    .line 483
    :cond_d
    return-void
.end method

.method updateWindowingMode(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;I)V
    .registers 7
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "windowingMode"    # I

    .line 534
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitPresenter;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0, p2}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 535
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v0, :cond_16

    .line 540
    invoke-virtual {v0, p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isLastRequestedWindowingModeEqual(I)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 542
    return-void

    .line 545
    :cond_f
    invoke-virtual {v0, p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setLastRequestedWindowingMode(I)V

    .line 546
    invoke-super {p0, p1, p2, p3}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->updateWindowingMode(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;I)V

    .line 547
    return-void

    .line 536
    :cond_16
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Setting windowing mode for a TaskFragment that is not registered with controller."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
