.class public Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;
.super Ljava/lang/Object;
.source "RearDisplayPresentationRequestCallback.java"

# interfaces
.implements Landroid/hardware/devicestate/DeviceStateRequest$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mDisplayManager:Landroid/hardware/display/DisplayManager;

.field private final mRearDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

.field private final mRearDisplayPresentationController:Landroidx/window/extensions/area/RearDisplayPresentationController;

.field private mWaitingForRearDisplay:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmDisplayManager(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;)Landroid/hardware/display/DisplayManager;
    .registers 1

    iget-object p0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mDisplayManager:Landroid/hardware/display/DisplayManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRearDisplayPresentationController(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;)Landroidx/window/extensions/area/RearDisplayPresentationController;
    .registers 1

    iget-object p0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mRearDisplayPresentationController:Landroidx/window/extensions/area/RearDisplayPresentationController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWaitingForRearDisplay(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;)Z
    .registers 1

    iget-boolean p0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mWaitingForRearDisplay:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmWaitingForRearDisplay(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;Z)V
    .registers 2

    iput-boolean p1, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mWaitingForRearDisplay:Z

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 33
    const-class v0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/window/extensions/area/RearDisplayPresentationController;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rearDisplayPresentationController"    # Landroidx/window/extensions/area/RearDisplayPresentationController;

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener;-><init>(Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback$RearDisplayListener-IA;)V

    iput-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mRearDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 41
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mWaitingForRearDisplay:Z

    .line 45
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    iput-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mDisplayManager:Landroid/hardware/display/DisplayManager;

    .line 46
    iget-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mDisplayManager:Landroid/hardware/display/DisplayManager;

    iget-object v1, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mRearDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 47
    invoke-virtual {p1}, Landroid/content/Context;->getMainThreadHandler()Landroid/os/Handler;

    move-result-object v2

    .line 46
    const-wide/16 v3, 0x5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;J)V

    .line 50
    iput-object p2, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mRearDisplayPresentationController:Landroidx/window/extensions/area/RearDisplayPresentationController;

    .line 51
    return-void
.end method


# virtual methods
.method public onRequestActivated(Landroid/hardware/devicestate/DeviceStateRequest;)V
    .registers 5
    .param p1, "request"    # Landroid/hardware/devicestate/DeviceStateRequest;

    .line 55
    iget-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mDisplayManager:Landroid/hardware/display/DisplayManager;

    const-string v1, "android.hardware.display.category.REAR"

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplays(Ljava/lang/String;)[Landroid/view/Display;

    move-result-object v0

    .line 56
    .local v0, "rearDisplays":[Landroid/view/Display;
    array-length v1, v0

    if-nez v1, :cond_f

    .line 58
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mWaitingForRearDisplay:Z

    .line 59
    return-void

    .line 61
    :cond_f
    iget-object v1, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mDisplayManager:Landroid/hardware/display/DisplayManager;

    iget-object v2, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mRearDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    invoke-virtual {v1, v2}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    .line 62
    iget-object v1, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mRearDisplayPresentationController:Landroidx/window/extensions/area/RearDisplayPresentationController;

    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-virtual {v1, v2}, Landroidx/window/extensions/area/RearDisplayPresentationController;->startSession(Landroid/view/Display;)V

    .line 63
    return-void
.end method

.method public onRequestCanceled(Landroid/hardware/devicestate/DeviceStateRequest;)V
    .registers 4
    .param p1, "request"    # Landroid/hardware/devicestate/DeviceStateRequest;

    .line 67
    iget-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mDisplayManager:Landroid/hardware/display/DisplayManager;

    iget-object v1, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mRearDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    .line 68
    iget-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationRequestCallback;->mRearDisplayPresentationController:Landroidx/window/extensions/area/RearDisplayPresentationController;

    invoke-virtual {v0}, Landroidx/window/extensions/area/RearDisplayPresentationController;->endSession()V

    .line 69
    return-void
.end method
