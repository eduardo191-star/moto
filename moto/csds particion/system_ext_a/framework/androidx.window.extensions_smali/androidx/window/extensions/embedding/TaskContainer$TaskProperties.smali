.class final Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
.super Ljava/lang/Object;
.source "TaskContainer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/TaskContainer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TaskProperties"
.end annotation


# instance fields
.field private final mConfiguration:Landroid/content/res/Configuration;

.field private final mDisplayId:I


# direct methods
.method constructor <init>(ILandroid/content/res/Configuration;)V
    .registers 3
    .param p1, "displayId"    # I
    .param p2, "configuration"    # Landroid/content/res/Configuration;

    .line 681
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 682
    iput p1, p0, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->mDisplayId:I

    .line 683
    iput-object p2, p0, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->mConfiguration:Landroid/content/res/Configuration;

    .line 684
    return-void
.end method

.method static getTaskPropertiesFromActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    .registers 9
    .param p0, "activity"    # Landroid/app/Activity;

    .line 729
    invoke-virtual {p0}, Landroid/app/Activity;->getDisplayId()I

    move-result v0

    .line 733
    .local v0, "displayId":I
    new-instance v1, Landroid/content/res/Configuration;

    .line 734
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 735
    .local v1, "activityConfig":Landroid/content/res/Configuration;
    iget-object v2, v1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    .line 736
    .local v2, "windowConfiguration":Landroid/app/WindowConfiguration;
    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->getWindowingMode()I

    move-result v3

    .line 737
    .local v3, "windowingMode":I
    invoke-static {v3}, Landroid/app/WindowConfiguration;->inMultiWindowMode(I)Z

    move-result v4

    if-nez v4, :cond_2a

    .line 739
    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->getMaxBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/app/WindowConfiguration;->setBounds(Landroid/graphics/Rect;)V

    .line 740
    new-instance v4, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    invoke-direct {v4, v0, v1}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;-><init>(ILandroid/content/res/Configuration;)V

    return-object v4

    .line 742
    :cond_2a
    invoke-static {}, Landroid/app/ActivityClient;->getInstance()Landroid/app/ActivityClient;

    move-result-object v4

    .line 743
    invoke-virtual {p0}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/app/ActivityClient;->getTaskConfiguration(Landroid/os/IBinder;)Landroid/content/res/Configuration;

    move-result-object v4

    .line 744
    .local v4, "taskConfig":Landroid/content/res/Configuration;
    if-nez v4, :cond_58

    .line 745
    invoke-static {}, Landroidx/window/extensions/embedding/TaskContainer;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Could not obtain task configuration for activity:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 748
    new-instance v5, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    invoke-direct {v5, v0, v1}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;-><init>(ILandroid/content/res/Configuration;)V

    return-object v5

    .line 750
    :cond_58
    new-instance v5, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    invoke-direct {v5, v0, v4}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;-><init>(ILandroid/content/res/Configuration;)V

    return-object v5
.end method


# virtual methods
.method getConfiguration()Landroid/content/res/Configuration;
    .registers 2

    .line 692
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->mConfiguration:Landroid/content/res/Configuration;

    return-object v0
.end method

.method getDisplayId()I
    .registers 2

    .line 687
    iget v0, p0, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->mDisplayId:I

    return v0
.end method

.method getTaskMetrics()Landroid/view/WindowMetrics;
    .registers 5

    .line 698
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->mConfiguration:Landroid/content/res/Configuration;

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 700
    .local v0, "taskBounds":Landroid/graphics/Rect;
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->mConfiguration:Landroid/content/res/Configuration;

    iget v1, v1, Landroid/content/res/Configuration;->densityDpi:I

    int-to-float v1, v1

    const v2, 0x3bcccccd    # 0.00625f

    mul-float/2addr v1, v2

    .line 701
    .local v1, "density":F
    new-instance v2, Landroid/view/WindowMetrics;

    sget-object v3, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    invoke-direct {v2, v0, v3, v1}, Landroid/view/WindowMetrics;-><init>(Landroid/graphics/Rect;Landroid/view/WindowInsets;F)V

    return-object v2
.end method

.method translateAbsoluteBoundsToRelativeBounds(Landroid/graphics/Rect;)V
    .registers 5
    .param p1, "inOutBounds"    # Landroid/graphics/Rect;

    .line 706
    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 707
    return-void

    .line 709
    :cond_7
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->mConfiguration:Landroid/content/res/Configuration;

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 710
    .local v0, "taskBounds":Landroid/graphics/Rect;
    iget v1, v0, Landroid/graphics/Rect;->left:I

    neg-int v1, v1

    iget v2, v0, Landroid/graphics/Rect;->top:I

    neg-int v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Rect;->offset(II)V

    .line 711
    return-void
.end method
