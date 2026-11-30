.class Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;
.super Ljava/lang/Object;
.source "RearDisplayPresentationRequestCallback.java"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RearDisplayListener"
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;


# direct methods
.method private constructor <init>(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 82
    iput-object p1, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;->this$0:Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;-><init>(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;)V

    return-void
.end method

.method private startRearDisplayPresentation(Landroid/view/Display;)V
    .registers 4
    .param p1, "rearDisplay"    # Landroid/view/Display;

    .line 109
    iget-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;->this$0:Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;

    invoke-static {v0}, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->-$$Nest$fgetmDisplayManager(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;)Landroid/hardware/display/DisplayManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    .line 110
    iget-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;->this$0:Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->-$$Nest$fputmWaitingForRearDisplay(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;Z)V

    .line 112
    iget-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;->this$0:Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;

    invoke-static {v0}, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->-$$Nest$fgetmRearDisplayPresentationController(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;)Landroidx/window/extensions/area/RearDisplayPresentationController;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/window/extensions/area/RearDisplayPresentationController;->startSession(Landroid/view/Display;)V

    .line 113
    return-void
.end method


# virtual methods
.method public onDisplayAdded(I)V
    .registers 4
    .param p1, "displayId"    # I

    .line 85
    iget-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;->this$0:Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;

    invoke-static {v0}, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->-$$Nest$fgetmDisplayManager(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;)Landroid/hardware/display/DisplayManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 86
    .local v0, "display":Landroid/view/Display;
    iget-object v1, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;->this$0:Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;

    invoke-static {v1}, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->-$$Nest$fgetmWaitingForRearDisplay(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;)Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-virtual {v0}, Landroid/view/Display;->getFlags()I

    move-result v1

    and-int/lit16 v1, v1, 0x2000

    if-eqz v1, :cond_1d

    .line 87
    invoke-direct {p0, v0}, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;->startRearDisplayPresentation(Landroid/view/Display;)V

    .line 89
    :cond_1d
    return-void
.end method

.method public onDisplayChanged(I)V
    .registers 4
    .param p1, "displayId"    # I

    .line 96
    iget-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;->this$0:Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;

    invoke-static {v0}, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->-$$Nest$fgetmDisplayManager(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;)Landroid/hardware/display/DisplayManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 97
    .local v0, "display":Landroid/view/Display;
    iget-object v1, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;->this$0:Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;

    invoke-static {v1}, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->-$$Nest$fgetmWaitingForRearDisplay(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;)Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-virtual {v0}, Landroid/view/Display;->getFlags()I

    move-result v1

    and-int/lit16 v1, v1, 0x2000

    if-eqz v1, :cond_1d

    .line 98
    invoke-direct {p0, v0}, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;->startRearDisplayPresentation(Landroid/view/Display;)V

    .line 100
    :cond_1d
    return-void
.end method

.method public onDisplayRemoved(I)V
    .registers 2
    .param p1, "displayId"    # I

    .line 92
    return-void
.end method
