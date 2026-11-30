.class Landroidx/window/extensions/embedding/DividerPresenter$Renderer;
.super Ljava/lang/Object;
.source "DividerPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/DividerPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Renderer"
.end annotation


# instance fields
.field private final mDividerLayout:Landroid/widget/FrameLayout;

.field private final mDividerLine:Landroid/view/View;

.field private mDividerPosition:I

.field private final mDividerSurface:Landroid/view/SurfaceControl;

.field private mDividerSurfaceWidthPx:I

.field private mDragHandle:Landroid/view/View;

.field private mHandleWidthPx:I

.field private mIsDragging:Z

.field private final mListener:Landroid/view/View$OnTouchListener;

.field private mPrimaryVeil:Landroid/view/SurfaceControl;

.field private mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

.field private mSecondaryVeil:Landroid/view/SurfaceControl;

.field private final mViewHost:Landroid/view/SurfaceControlViewHost;

.field private final mWindowlessWindowManager:Landroid/view/WindowlessWindowManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDragHandle(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;)Landroid/view/View;
    .registers 1

    iget-object p0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDragHandle:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsDragging(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;)Z
    .registers 1

    iget-boolean p0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mIsDragging:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmIsDragging(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;Z)V
    .registers 2

    iput-boolean p1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mIsDragging:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mhideVeils(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;Landroid/view/SurfaceControl$Transaction;)V
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->hideVeils(Landroid/view/SurfaceControl$Transaction;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDividerPosition(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->setDividerPosition(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowVeils(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;Landroid/view/SurfaceControl$Transaction;)V
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->showVeils(Landroid/view/SurfaceControl$Transaction;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdate(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;Landroidx/window/extensions/embedding/DividerPresenter$Properties;)V
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->update(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateSurface(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;)V
    .registers 1

    invoke-direct {p0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->updateSurface()V

    return-void
.end method

.method private constructor <init>(Landroidx/window/extensions/embedding/DividerPresenter$Properties;Landroid/view/View$OnTouchListener;)V
    .registers 9
    .param p1, "properties"    # Landroidx/window/extensions/embedding/DividerPresenter$Properties;
    .param p2, "listener"    # Landroid/view/View$OnTouchListener;

    .line 1092
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1093
    iput-object p1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    .line 1094
    iput-object p2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mListener:Landroid/view/View$OnTouchListener;

    .line 1096
    const-string v0, "DividerSurface"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->createChildSurface(Ljava/lang/String;Z)Landroid/view/SurfaceControl;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurface:Landroid/view/SurfaceControl;

    .line 1097
    new-instance v0, Landroid/view/WindowlessWindowManager;

    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmConfiguration(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/content/res/Configuration;

    move-result-object v1

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurface:Landroid/view/SurfaceControl;

    new-instance v3, Landroid/window/InputTransferToken;

    invoke-direct {v3}, Landroid/window/InputTransferToken;-><init>()V

    invoke-direct {v0, v1, v2, v3}, Landroid/view/WindowlessWindowManager;-><init>(Landroid/content/res/Configuration;Landroid/view/SurfaceControl;Landroid/window/InputTransferToken;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mWindowlessWindowManager:Landroid/view/WindowlessWindowManager;

    .line 1102
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityThread;->getApplication()Landroid/app/Application;

    move-result-object v0

    .line 1103
    .local v0, "context":Landroid/content/Context;
    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    .line 1104
    .local v1, "displayManager":Landroid/hardware/display/DisplayManager;
    new-instance v2, Landroid/view/SurfaceControlViewHost;

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v3}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDisplayId(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v3

    .line 1105
    invoke-virtual {v1, v3}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v3

    iget-object v4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mWindowlessWindowManager:Landroid/view/WindowlessWindowManager;

    const-string v5, "DividerContainer"

    invoke-direct {v2, v0, v3, v4, v5}, Landroid/view/SurfaceControlViewHost;-><init>(Landroid/content/Context;Landroid/view/Display;Landroid/view/WindowlessWindowManager;Ljava/lang/String;)V

    iput-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mViewHost:Landroid/view/SurfaceControlViewHost;

    .line 1107
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerLayout:Landroid/widget/FrameLayout;

    .line 1108
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerLine:Landroid/view/View;

    .line 1110
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->update()V

    .line 1111
    return-void
.end method

.method synthetic constructor <init>(Landroidx/window/extensions/embedding/DividerPresenter$Properties;Landroid/view/View$OnTouchListener;Landroidx/window/extensions/embedding/DividerPresenter$Renderer-IA;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;-><init>(Landroidx/window/extensions/embedding/DividerPresenter$Properties;Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static colorToFloatArray(Landroid/graphics/Color;)[F
    .registers 6
    .param p0, "color"    # Landroid/graphics/Color;

    .line 1410
    invoke-virtual {p0}, Landroid/graphics/Color;->red()F

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Color;->green()F

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Color;->blue()F

    move-result v2

    const/4 v3, 0x3

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v0, v3, v4

    const/4 v0, 0x1

    aput v1, v3, v0

    const/4 v0, 0x2

    aput v2, v3, v0

    return-object v3
.end method

.method private createChildSurface(Ljava/lang/String;Z)Landroid/view/SurfaceControl;
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "visible"    # Z

    .line 1327
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmConfiguration(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1328
    .local v0, "bounds":Landroid/graphics/Rect;
    new-instance v1, Landroid/view/SurfaceControl$Builder;

    invoke-direct {v1}, Landroid/view/SurfaceControl$Builder;-><init>()V

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v2}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDecorSurface(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/view/SurfaceControl;

    move-result-object v2

    .line 1329
    invoke-virtual {v1, v2}, Landroid/view/SurfaceControl$Builder;->setParent(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Builder;

    move-result-object v1

    .line 1330
    invoke-virtual {v1, p1}, Landroid/view/SurfaceControl$Builder;->setName(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v1

    .line 1331
    xor-int/lit8 v2, p2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/SurfaceControl$Builder;->setHidden(Z)Landroid/view/SurfaceControl$Builder;

    move-result-object v1

    .line 1332
    const-string v2, "DividerManager.createChildSurface"

    invoke-virtual {v1, v2}, Landroid/view/SurfaceControl$Builder;->setCallsite(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v1

    .line 1333
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/view/SurfaceControl$Builder;->setBufferSize(II)Landroid/view/SurfaceControl$Builder;

    move-result-object v1

    .line 1334
    invoke-virtual {v1}, Landroid/view/SurfaceControl$Builder;->setEffectLayer()Landroid/view/SurfaceControl$Builder;

    move-result-object v1

    .line 1335
    invoke-virtual {v1}, Landroid/view/SurfaceControl$Builder;->build()Landroid/view/SurfaceControl;

    move-result-object v1

    .line 1328
    return-object v1
.end method

.method private createVeils()V
    .registers 3

    .line 1339
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mPrimaryVeil:Landroid/view/SurfaceControl;

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 1340
    const-string v0, "DividerPrimaryVeil"

    invoke-direct {p0, v0, v1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->createChildSurface(Ljava/lang/String;Z)Landroid/view/SurfaceControl;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mPrimaryVeil:Landroid/view/SurfaceControl;

    .line 1342
    :cond_d
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mSecondaryVeil:Landroid/view/SurfaceControl;

    if-nez v0, :cond_19

    .line 1343
    const-string v0, "DividerSecondaryVeil"

    invoke-direct {p0, v0, v1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->createChildSurface(Ljava/lang/String;Z)Landroid/view/SurfaceControl;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mSecondaryVeil:Landroid/view/SurfaceControl;

    .line 1345
    :cond_19
    return-void
.end method

.method private drawDragHandle()V
    .registers 8

    .line 1284
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1285
    .local v0, "context":Landroid/content/Context;
    new-instance v1, Landroid/widget/ImageButton;

    invoke-direct {v1, v0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1286
    .local v1, "button":Landroid/widget/ImageButton;
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v2}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v2

    const v3, 0x1050039

    const v4, 0x1050038

    if-eqz v2, :cond_2f

    .line 1287
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 1288
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    .line 1290
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    goto :goto_44

    .line 1292
    :cond_2f
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 1293
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    .line 1295
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    :goto_44
    nop

    .line 1297
    .local v2, "params":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v3, 0x11

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1298
    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1299
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    .line 1301
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 1302
    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v4

    .line 1301
    const v5, 0x1080115

    invoke-virtual {v3, v5, v4}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 1303
    .local v3, "handle":Landroid/graphics/drawable/Drawable;
    iget-object v4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v4}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v4

    if-eqz v4, :cond_6b

    .line 1304
    invoke-virtual {v1, v3}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_90

    .line 1307
    :cond_6b
    new-instance v4, Landroid/graphics/drawable/RotateDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/RotateDrawable;-><init>()V

    .line 1308
    .local v4, "rotatedHandle":Landroid/graphics/drawable/RotateDrawable;
    const/high16 v5, 0x42b40000    # 90.0f

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/RotateDrawable;->setFromDegrees(F)V

    .line 1309
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/RotateDrawable;->setToDegrees(F)V

    .line 1310
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/RotateDrawable;->setPivotXRelative(Z)V

    .line 1311
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/RotateDrawable;->setPivotYRelative(Z)V

    .line 1312
    const/high16 v6, 0x3f000000    # 0.5f

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/RotateDrawable;->setPivotX(F)V

    .line 1313
    invoke-virtual {v4, v6}, Landroid/graphics/drawable/RotateDrawable;->setPivotY(F)V

    .line 1314
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/RotateDrawable;->setLevel(I)Z

    .line 1315
    invoke-virtual {v4, v3}, Landroid/graphics/drawable/RotateDrawable;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1317
    invoke-virtual {v1, v4}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1320
    .end local v4    # "rotatedHandle":Landroid/graphics/drawable/RotateDrawable;
    :goto_90
    iget-object v4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v1, v4}, Landroid/widget/ImageButton;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1321
    iput-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDragHandle:Landroid/view/View;

    .line 1322
    iget-object v4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1323
    return-void
.end method

.method private hideVeils(Landroid/view/SurfaceControl$Transaction;)V
    .registers 5
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 1374
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mPrimaryVeil:Landroid/view/SurfaceControl;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/SurfaceControl$Transaction;->setVisibility(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mSecondaryVeil:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v2, v1}, Landroid/view/SurfaceControl$Transaction;->setVisibility(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    .line 1375
    return-void
.end method

.method private removeVeils(Landroid/view/SurfaceControl$Transaction;)V
    .registers 3
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 1348
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mPrimaryVeil:Landroid/view/SurfaceControl;

    if-eqz v0, :cond_9

    .line 1349
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mPrimaryVeil:Landroid/view/SurfaceControl;

    invoke-virtual {p1, v0}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 1351
    :cond_9
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mSecondaryVeil:Landroid/view/SurfaceControl;

    if-eqz v0, :cond_12

    .line 1352
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mSecondaryVeil:Landroid/view/SurfaceControl;

    invoke-virtual {p1, v0}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 1354
    :cond_12
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mPrimaryVeil:Landroid/view/SurfaceControl;

    .line 1355
    iput-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mSecondaryVeil:Landroid/view/SurfaceControl;

    .line 1356
    return-void
.end method

.method private setDividerPosition(I)V
    .registers 2
    .param p1, "dividerPosition"    # I

    .line 1154
    iput p1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerPosition:I

    .line 1155
    return-void
.end method

.method private showVeils(Landroid/view/SurfaceControl$Transaction;)V
    .registers 8
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 1359
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmPrimaryContainer(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    invoke-static {}, Landroidx/window/extensions/embedding/DividerPresenter;->-$$Nest$sfgetDEFAULT_PRIMARY_VEIL_COLOR()Landroid/graphics/Color;

    move-result-object v1

    invoke-static {v0, v1}, Landroidx/window/extensions/embedding/DividerPresenter;->getContainerBackgroundColor(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/graphics/Color;)Landroid/graphics/Color;

    move-result-object v0

    .line 1361
    .local v0, "primaryVeilColor":Landroid/graphics/Color;
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmSecondaryContainer(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    invoke-static {}, Landroidx/window/extensions/embedding/DividerPresenter;->-$$Nest$sfgetDEFAULT_SECONDARY_VEIL_COLOR()Landroid/graphics/Color;

    move-result-object v2

    invoke-static {v1, v2}, Landroidx/window/extensions/embedding/DividerPresenter;->getContainerBackgroundColor(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/graphics/Color;)Landroid/graphics/Color;

    move-result-object v1

    .line 1363
    .local v1, "secondaryVeilColor":Landroid/graphics/Color;
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mPrimaryVeil:Landroid/view/SurfaceControl;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->colorToFloatArray(Landroid/graphics/Color;)[F

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Landroid/view/SurfaceControl$Transaction;->setColor(Landroid/view/SurfaceControl;[F)Landroid/view/SurfaceControl$Transaction;

    move-result-object v2

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mSecondaryVeil:Landroid/view/SurfaceControl;

    .line 1364
    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->colorToFloatArray(Landroid/graphics/Color;)[F

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/view/SurfaceControl$Transaction;->setColor(Landroid/view/SurfaceControl;[F)Landroid/view/SurfaceControl$Transaction;

    move-result-object v2

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurface:Landroid/view/SurfaceControl;

    .line 1365
    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/view/SurfaceControl$Transaction;->setLayer(Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    move-result-object v2

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mPrimaryVeil:Landroid/view/SurfaceControl;

    .line 1366
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5}, Landroid/view/SurfaceControl$Transaction;->setLayer(Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    move-result-object v2

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mSecondaryVeil:Landroid/view/SurfaceControl;

    .line 1367
    invoke-virtual {v2, v3, v5}, Landroid/view/SurfaceControl$Transaction;->setLayer(Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    move-result-object v2

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mPrimaryVeil:Landroid/view/SurfaceControl;

    .line 1368
    invoke-virtual {v2, v3, v4}, Landroid/view/SurfaceControl$Transaction;->setVisibility(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    move-result-object v2

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mSecondaryVeil:Landroid/view/SurfaceControl;

    .line 1369
    invoke-virtual {v2, v3, v4}, Landroid/view/SurfaceControl$Transaction;->setVisibility(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    .line 1370
    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->updateVeils(Landroid/view/SurfaceControl$Transaction;)V

    .line 1371
    return-void
.end method

.method private update(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)V
    .registers 2
    .param p1, "newProperties"    # Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    .line 1115
    iput-object p1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    .line 1116
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->update()V

    .line 1117
    return-void
.end method

.method private updateDivider(Landroid/view/SurfaceControl$Transaction;)V
    .registers 7
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 1257
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 1258
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerLayout:Landroid/widget/FrameLayout;

    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerLine:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1259
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsDraggableExpandType(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-boolean v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mIsDragging:Z

    if-nez v0, :cond_1f

    .line 1261
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerLine:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_2e

    .line 1263
    :cond_1f
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerLine:Landroid/view/View;

    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerAttributes(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/DividerAttributes;->getDividerColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1265
    :goto_2e
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmConfiguration(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1266
    .local v0, "taskBounds":Landroid/graphics/Rect;
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerLine:Landroid/view/View;

    .line 1267
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v2}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v2

    if-eqz v2, :cond_54

    .line 1268
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v3}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerWidthPx(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v3

    .line 1269
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    goto :goto_63

    .line 1270
    :cond_54
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 1271
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    iget-object v4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v4}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerWidthPx(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1266
    :goto_63
    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1273
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerAttributes(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/DividerAttributes;->getDividerType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_7a

    .line 1275
    invoke-direct {p0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->createVeils()V

    .line 1276
    invoke-direct {p0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->drawDragHandle()V

    goto :goto_7d

    .line 1278
    :cond_7a
    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->removeVeils(Landroid/view/SurfaceControl$Transaction;)V

    .line 1280
    :goto_7d
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mViewHost:Landroid/view/SurfaceControlViewHost;

    invoke-virtual {v1}, Landroid/view/SurfaceControlViewHost;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    .line 1281
    return-void
.end method

.method private updateLayout()V
    .registers 15

    .line 1225
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmConfiguration(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1226
    .local v0, "taskBounds":Landroid/graphics/Rect;
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 1227
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    iget v3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurfaceWidthPx:I

    .line 1229
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v4

    const v6, 0x20000028

    const/4 v7, -0x3

    const/16 v5, 0x3e8

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    goto :goto_39

    .line 1233
    :cond_27
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    .line 1234
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v9

    iget v10, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurfaceWidthPx:I

    const v12, 0x20000028

    const/4 v13, -0x3

    const/16 v11, 0x3e8

    move-object v8, v1

    invoke-direct/range {v8 .. v13}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    :goto_39
    nop

    .line 1239
    .local v1, "lp":Landroid/view/WindowManager$LayoutParams;
    const-string v2, "AE Divider"

    invoke-virtual {v1, v2}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 1245
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerLayout:Landroid/widget/FrameLayout;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setLayoutDirection(I)V

    .line 1246
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mViewHost:Landroid/view/SurfaceControlViewHost;

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v3, v1}, Landroid/view/SurfaceControlViewHost;->setView(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 1247
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mViewHost:Landroid/view/SurfaceControlViewHost;

    invoke-virtual {v2, v1}, Landroid/view/SurfaceControlViewHost;->relayout(Landroid/view/WindowManager$LayoutParams;)V

    .line 1248
    return-void
.end method

.method private updateSurface()V
    .registers 2

    .line 1165
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 1166
    .local v0, "t":Landroid/view/SurfaceControl$Transaction;
    invoke-direct {p0, v0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->updateSurface(Landroid/view/SurfaceControl$Transaction;)V

    .line 1167
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 1168
    return-void
.end method

.method private updateSurface(Landroid/view/SurfaceControl$Transaction;)V
    .registers 8
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 1179
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmConfiguration(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1182
    .local v0, "taskBounds":Landroid/graphics/Rect;
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerAttributes(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/DividerAttributes;->getDividerType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_5d

    .line 1187
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerWidthPx(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v1

    iget v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mHandleWidthPx:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurfaceWidthPx:I

    .line 1188
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsReversedLayout(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v1

    if-eqz v1, :cond_32

    .line 1189
    iget v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerPosition:I

    goto :goto_3e

    .line 1190
    :cond_32
    iget v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerPosition:I

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v2}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerWidthPx(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v2

    add-int/2addr v1, v2

    iget v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurfaceWidthPx:I

    sub-int/2addr v1, v2

    :goto_3e
    nop

    .line 1191
    .local v1, "dividerSurfacePosition":I
    int-to-long v2, v1

    .line 1193
    iget-object v4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v4}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v4

    if-eqz v4, :cond_50

    .line 1194
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v4

    iget v5, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurfaceWidthPx:I

    sub-int/2addr v4, v5

    goto :goto_57

    .line 1195
    :cond_50
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v4

    iget v5, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurfaceWidthPx:I

    sub-int/2addr v4, v5

    .line 1192
    :goto_57
    const/4 v5, 0x0

    invoke-static {v2, v3, v5, v4}, Ljava/lang/Math;->clamp(JII)I

    move-result v1

    goto :goto_67

    .line 1197
    .end local v1    # "dividerSurfacePosition":I
    :cond_5d
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerWidthPx(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v1

    iput v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurfaceWidthPx:I

    .line 1198
    iget v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerPosition:I

    .line 1201
    .restart local v1    # "dividerSurfacePosition":I
    :goto_67
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v2}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_82

    .line 1202
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurface:Landroid/view/SurfaceControl;

    int-to-float v4, v1

    invoke-virtual {p1, v2, v4, v3}, Landroid/view/SurfaceControl$Transaction;->setPosition(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;

    .line 1203
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurface:Landroid/view/SurfaceControl;

    iget v4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurfaceWidthPx:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v5

    invoke-virtual {p1, v2, v4, v5}, Landroid/view/SurfaceControl$Transaction;->setWindowCrop(Landroid/view/SurfaceControl;II)Landroid/view/SurfaceControl$Transaction;

    goto :goto_93

    .line 1205
    :cond_82
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurface:Landroid/view/SurfaceControl;

    int-to-float v4, v1

    invoke-virtual {p1, v2, v3, v4}, Landroid/view/SurfaceControl$Transaction;->setPosition(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;

    .line 1206
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurface:Landroid/view/SurfaceControl;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v4

    iget v5, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurfaceWidthPx:I

    invoke-virtual {p1, v2, v4, v5}, Landroid/view/SurfaceControl$Transaction;->setWindowCrop(Landroid/view/SurfaceControl;II)Landroid/view/SurfaceControl$Transaction;

    .line 1210
    :goto_93
    iget v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerPosition:I

    sub-int/2addr v2, v1

    .line 1211
    .local v2, "offset":I
    iget-object v4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerLine:Landroid/view/View;

    iget-object v5, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v5}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v5

    if-eqz v5, :cond_a2

    int-to-float v5, v2

    goto :goto_a3

    :cond_a2
    move v5, v3

    :goto_a3
    invoke-virtual {v4, v5}, Landroid/view/View;->setX(F)V

    .line 1212
    iget-object v4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerLine:Landroid/view/View;

    iget-object v5, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v5}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v5

    if-eqz v5, :cond_b1

    goto :goto_b2

    :cond_b1
    int-to-float v3, v2

    :goto_b2
    invoke-virtual {v4, v3}, Landroid/view/View;->setY(F)V

    .line 1214
    iget-boolean v3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mIsDragging:Z

    if-eqz v3, :cond_bc

    .line 1215
    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->updateVeils(Landroid/view/SurfaceControl$Transaction;)V

    .line 1217
    :cond_bc
    return-void
.end method

.method private updateVeils(Landroid/view/SurfaceControl$Transaction;)V
    .registers 9
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 1378
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmConfiguration(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1383
    .local v0, "taskBounds":Landroid/graphics/Rect;
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4f

    .line 1384
    new-instance v1, Landroid/graphics/Rect;

    iget v3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerPosition:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-direct {v1, v2, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1385
    .local v1, "boundsLeft":Landroid/graphics/Rect;
    new-instance v3, Landroid/graphics/Rect;

    iget v4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerPosition:I

    iget-object v5, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v5}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerWidthPx(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v5

    add-int/2addr v4, v5

    .line 1386
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v6

    invoke-direct {v3, v4, v2, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object v2, v3

    .line 1387
    .local v2, "boundsRight":Landroid/graphics/Rect;
    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v3}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsReversedLayout(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v3

    if-eqz v3, :cond_41

    move-object v3, v2

    goto :goto_42

    :cond_41
    move-object v3, v1

    .line 1388
    .local v3, "primaryBounds":Landroid/graphics/Rect;
    :goto_42
    iget-object v4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v4}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsReversedLayout(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v4

    if-eqz v4, :cond_4c

    move-object v4, v1

    goto :goto_4d

    :cond_4c
    move-object v4, v2

    :goto_4d
    move-object v1, v4

    .line 1389
    .end local v2    # "boundsRight":Landroid/graphics/Rect;
    .local v1, "secondaryBounds":Landroid/graphics/Rect;
    goto :goto_88

    .line 1390
    .end local v1    # "secondaryBounds":Landroid/graphics/Rect;
    .end local v3    # "primaryBounds":Landroid/graphics/Rect;
    :cond_4f
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    iget v4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerPosition:I

    invoke-direct {v1, v2, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1391
    .local v1, "boundsTop":Landroid/graphics/Rect;
    new-instance v3, Landroid/graphics/Rect;

    iget v4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerPosition:I

    iget-object v5, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v5}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerWidthPx(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v5

    add-int/2addr v4, v5

    .line 1393
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v6

    invoke-direct {v3, v2, v4, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object v2, v3

    .line 1394
    .local v2, "boundsBottom":Landroid/graphics/Rect;
    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v3}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsReversedLayout(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v3

    if-eqz v3, :cond_7b

    move-object v3, v2

    goto :goto_7c

    :cond_7b
    move-object v3, v1

    .line 1395
    .restart local v3    # "primaryBounds":Landroid/graphics/Rect;
    :goto_7c
    iget-object v4, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v4}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsReversedLayout(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v4

    if-eqz v4, :cond_86

    move-object v4, v1

    goto :goto_87

    :cond_86
    move-object v4, v2

    :goto_87
    move-object v1, v4

    .line 1397
    .end local v2    # "boundsBottom":Landroid/graphics/Rect;
    .local v1, "secondaryBounds":Landroid/graphics/Rect;
    :goto_88
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mPrimaryVeil:Landroid/view/SurfaceControl;

    if-eqz v2, :cond_af

    .line 1398
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mPrimaryVeil:Landroid/view/SurfaceControl;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v5

    invoke-virtual {p1, v2, v4, v5}, Landroid/view/SurfaceControl$Transaction;->setWindowCrop(Landroid/view/SurfaceControl;II)Landroid/view/SurfaceControl$Transaction;

    .line 1399
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mPrimaryVeil:Landroid/view/SurfaceControl;

    iget v4, v3, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    iget v5, v3, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    invoke-virtual {p1, v2, v4, v5}, Landroid/view/SurfaceControl$Transaction;->setPosition(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;

    .line 1400
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mPrimaryVeil:Landroid/view/SurfaceControl;

    invoke-virtual {v3}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    invoke-virtual {p1, v2, v4}, Landroid/view/SurfaceControl$Transaction;->setVisibility(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    .line 1402
    :cond_af
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mSecondaryVeil:Landroid/view/SurfaceControl;

    if-eqz v2, :cond_d6

    .line 1403
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mSecondaryVeil:Landroid/view/SurfaceControl;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v5

    invoke-virtual {p1, v2, v4, v5}, Landroid/view/SurfaceControl$Transaction;->setWindowCrop(Landroid/view/SurfaceControl;II)Landroid/view/SurfaceControl$Transaction;

    .line 1404
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mSecondaryVeil:Landroid/view/SurfaceControl;

    iget v4, v1, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    iget v5, v1, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    invoke-virtual {p1, v2, v4, v5}, Landroid/view/SurfaceControl$Transaction;->setPosition(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;

    .line 1405
    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mSecondaryVeil:Landroid/view/SurfaceControl;

    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    invoke-virtual {p1, v2, v4}, Landroid/view/SurfaceControl$Transaction;->setVisibility(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    .line 1407
    :cond_d6
    return-void
.end method


# virtual methods
.method release()V
    .registers 3

    .line 1145
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mViewHost:Landroid/view/SurfaceControlViewHost;

    invoke-virtual {v0}, Landroid/view/SurfaceControlViewHost;->release()V

    .line 1147
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 1148
    .local v0, "t":Landroid/view/SurfaceControl$Transaction;
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerSurface:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v1}, Landroid/view/SurfaceControl$Transaction;->remove(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 1149
    invoke-direct {p0, v0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->removeVeils(Landroid/view/SurfaceControl$Transaction;)V

    .line 1150
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 1151
    return-void
.end method

.method update()V
    .registers 4

    .line 1122
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmInitialDividerPosition(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v0

    iput v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mDividerPosition:I

    .line 1123
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mWindowlessWindowManager:Landroid/view/WindowlessWindowManager;

    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmConfiguration(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/content/res/Configuration;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/WindowlessWindowManager;->setConfiguration(Landroid/content/res/Configuration;)V

    .line 1125
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerAttributes(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/DividerAttributes;->getDividerType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_36

    .line 1128
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityThread;->getApplication()Landroid/app/Application;

    move-result-object v0

    .line 1129
    .local v0, "context":Landroid/content/Context;
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x1050039

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mHandleWidthPx:I

    .line 1131
    .end local v0    # "context":Landroid/content/Context;
    goto :goto_39

    .line 1132
    :cond_36
    const/4 v0, 0x0

    iput v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->mHandleWidthPx:I

    .line 1136
    :goto_39
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 1137
    .local v0, "t":Landroid/view/SurfaceControl$Transaction;
    invoke-direct {p0, v0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->updateSurface(Landroid/view/SurfaceControl$Transaction;)V

    .line 1138
    invoke-direct {p0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->updateLayout()V

    .line 1139
    invoke-direct {p0, v0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->updateDivider(Landroid/view/SurfaceControl$Transaction;)V

    .line 1140
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 1141
    return-void
.end method
