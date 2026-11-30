.class Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;
.super Ljava/lang/Object;
.source "TaskFragmentContainer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/TaskFragmentContainer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "OverlayContainerRestoreParams"
.end annotation


# instance fields
.field final mIntent:Landroid/content/Intent;

.field final mOptions:Landroid/os/Bundle;

.field final mOverlayToken:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;Landroid/os/Bundle;Landroid/content/Intent;)V
    .registers 4
    .param p1, "overlayToken"    # Landroid/os/IBinder;
    .param p2, "options"    # Landroid/os/Bundle;
    .param p3, "intent"    # Landroid/content/Intent;

    .line 1224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1225
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;->mOverlayToken:Landroid/os/IBinder;

    .line 1226
    iput-object p2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;->mOptions:Landroid/os/Bundle;

    .line 1227
    iput-object p3, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;->mIntent:Landroid/content/Intent;

    .line 1228
    return-void
.end method
