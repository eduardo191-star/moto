.class Landroidx/window/extensions/embedding/DividerPresenter$Properties;
.super Ljava/lang/Object;
.source "DividerPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/DividerPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Properties"
.end annotation


# static fields
.field private static final CONFIGURATION_MASK_FOR_DIVIDER:I = 0x20003000


# instance fields
.field private final mConfiguration:Landroid/content/res/Configuration;

.field private final mDecorSurface:Landroid/view/SurfaceControl;

.field private final mDisplayId:I

.field private final mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

.field private final mDividerWidthPx:I

.field private final mInitialDividerPosition:I

.field private final mIsDraggableExpandType:Z

.field private final mIsReversedLayout:Z

.field private final mIsVerticalSplit:Z

.field private final mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

.field private final mSecondaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;


# direct methods
.method static bridge synthetic -$$Nest$fgetmConfiguration(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/content/res/Configuration;
    .registers 1

    iget-object p0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mConfiguration:Landroid/content/res/Configuration;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDecorSurface(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/view/SurfaceControl;
    .registers 1

    iget-object p0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mDecorSurface:Landroid/view/SurfaceControl;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDisplayId(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I
    .registers 1

    iget p0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mDisplayId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDividerAttributes(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroidx/window/extensions/embedding/DividerAttributes;
    .registers 1

    iget-object p0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDividerWidthPx(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I
    .registers 1

    iget p0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mDividerWidthPx:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmInitialDividerPosition(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I
    .registers 1

    iget p0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mInitialDividerPosition:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsDraggableExpandType(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z
    .registers 1

    iget-boolean p0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mIsDraggableExpandType:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsReversedLayout(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z
    .registers 1

    iget-boolean p0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mIsReversedLayout:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z
    .registers 1

    iget-boolean p0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mIsVerticalSplit:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPrimaryContainer(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 1

    iget-object p0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSecondaryContainer(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 1

    iget-object p0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mSecondaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smareSameSurfaces(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Z
    .registers 2

    invoke-static {p0, p1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->areSameSurfaces(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smequalsForDivider(Landroidx/window/extensions/embedding/DividerPresenter$Properties;Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z
    .registers 2

    invoke-static {p0, p1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->equalsForDivider(Landroidx/window/extensions/embedding/DividerPresenter$Properties;Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/DividerAttributes;Landroid/view/SurfaceControl;IZZIZLandroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 12
    .param p1, "configuration"    # Landroid/content/res/Configuration;
    .param p2, "dividerAttributes"    # Landroidx/window/extensions/embedding/DividerAttributes;
    .param p3, "decorSurface"    # Landroid/view/SurfaceControl;
    .param p4, "initialDividerPosition"    # I
    .param p5, "isVerticalSplit"    # Z
    .param p6, "isReversedLayout"    # Z
    .param p7, "displayId"    # I
    .param p8, "isDraggableExpandType"    # Z
    .param p9, "primaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p10, "secondaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 1005
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1006
    iput-object p1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mConfiguration:Landroid/content/res/Configuration;

    .line 1007
    iput-object p2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

    .line 1008
    iput-object p3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mDecorSurface:Landroid/view/SurfaceControl;

    .line 1009
    iput p4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mInitialDividerPosition:I

    .line 1010
    iput-boolean p5, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mIsVerticalSplit:Z

    .line 1011
    iput-boolean p6, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mIsReversedLayout:Z

    .line 1012
    iput p7, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mDisplayId:I

    .line 1013
    iput-boolean p8, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mIsDraggableExpandType:Z

    .line 1014
    iput-object p9, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 1015
    iput-object p10, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mSecondaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 1016
    invoke-static {p2}, Landroidx/window/extensions/embedding/DividerPresenter;->-$$Nest$smgetDividerWidthPx(Landroidx/window/extensions/embedding/DividerAttributes;)I

    move-result v0

    iput v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mDividerWidthPx:I

    .line 1017
    return-void
.end method

.method private static areConfigurationsEqualForDivider(Landroid/content/res/Configuration;Landroid/content/res/Configuration;)Z
    .registers 4
    .param p0, "a"    # Landroid/content/res/Configuration;
    .param p1, "b"    # Landroid/content/res/Configuration;

    .line 1057
    invoke-virtual {p0, p1}, Landroid/content/res/Configuration;->diff(Landroid/content/res/Configuration;)I

    move-result v0

    .line 1058
    .local v0, "diff":I
    const v1, 0x20003000

    and-int/2addr v1, v0

    if-nez v1, :cond_c

    const/4 v1, 0x1

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    return v1
.end method

.method private static areSameSurfaces(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Z
    .registers 3
    .param p0, "sc1"    # Landroid/view/SurfaceControl;
    .param p1, "sc2"    # Landroid/view/SurfaceControl;

    .line 1045
    if-ne p0, p1, :cond_4

    .line 1047
    const/4 v0, 0x1

    return v0

    .line 1049
    :cond_4
    if-eqz p0, :cond_e

    if-nez p1, :cond_9

    goto :goto_e

    .line 1052
    :cond_9
    invoke-virtual {p0, p1}, Landroid/view/SurfaceControl;->isSameSurface(Landroid/view/SurfaceControl;)Z

    move-result v0

    return v0

    .line 1050
    :cond_e
    :goto_e
    const/4 v0, 0x0

    return v0
.end method

.method private static equalsForDivider(Landroidx/window/extensions/embedding/DividerPresenter$Properties;Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z
    .registers 6
    .param p0, "a"    # Landroidx/window/extensions/embedding/DividerPresenter$Properties;
    .param p1, "b"    # Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    .line 1025
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 1026
    return v0

    .line 1028
    :cond_4
    const/4 v1, 0x0

    if-eqz p0, :cond_55

    if-nez p1, :cond_a

    goto :goto_55

    .line 1031
    :cond_a
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mDecorSurface:Landroid/view/SurfaceControl;

    iget-object v3, p1, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mDecorSurface:Landroid/view/SurfaceControl;

    invoke-static {v2, v3}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->areSameSurfaces(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Z

    move-result v2

    if-eqz v2, :cond_53

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

    iget-object v3, p1, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mDividerAttributes:Landroidx/window/extensions/embedding/DividerAttributes;

    .line 1032
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_53

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mConfiguration:Landroid/content/res/Configuration;

    iget-object v3, p1, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mConfiguration:Landroid/content/res/Configuration;

    .line 1033
    invoke-static {v2, v3}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->areConfigurationsEqualForDivider(Landroid/content/res/Configuration;Landroid/content/res/Configuration;)Z

    move-result v2

    if-eqz v2, :cond_53

    iget v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mInitialDividerPosition:I

    iget v3, p1, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mInitialDividerPosition:I

    if-ne v2, v3, :cond_53

    iget-boolean v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mIsVerticalSplit:Z

    iget-boolean v3, p1, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mIsVerticalSplit:Z

    if-ne v2, v3, :cond_53

    iget v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mDisplayId:I

    iget v3, p1, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mDisplayId:I

    if-ne v2, v3, :cond_53

    iget-boolean v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mIsReversedLayout:Z

    iget-boolean v3, p1, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mIsReversedLayout:Z

    if-ne v2, v3, :cond_53

    iget-boolean v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mIsDraggableExpandType:Z

    iget-boolean v3, p1, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mIsDraggableExpandType:Z

    if-ne v2, v3, :cond_53

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    iget-object v3, p1, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    if-ne v2, v3, :cond_53

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mSecondaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    iget-object v3, p1, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->mSecondaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    if-ne v2, v3, :cond_53

    goto :goto_54

    :cond_53
    move v0, v1

    .line 1031
    :goto_54
    return v0

    .line 1029
    :cond_55
    :goto_55
    return v1
.end method
