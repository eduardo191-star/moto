.class final Landroidx/window/extensions/layout/WindowLayoutComponentImpl$ConfigurationChangeListener;
.super Ljava/lang/Object;
.source "WindowLayoutComponentImpl.java"

# interfaces
.implements Landroid/content/ComponentCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/layout/WindowLayoutComponentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ConfigurationChangeListener"
.end annotation


# instance fields
.field final mToken:Landroid/os/IBinder;

.field final synthetic this$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;


# direct methods
.method constructor <init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroid/os/IBinder;)V
    .registers 3
    .param p2, "token"    # Landroid/os/IBinder;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 467
    iput-object p1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$ConfigurationChangeListener;->this$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 468
    iput-object p2, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$ConfigurationChangeListener;->mToken:Landroid/os/IBinder;

    .line 469
    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .line 473
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$ConfigurationChangeListener;->this$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    invoke-static {v0}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->-$$Nest$fgetmLock(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 474
    :try_start_7
    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$ConfigurationChangeListener;->this$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    iget-object v2, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$ConfigurationChangeListener;->mToken:Landroid/os/IBinder;

    invoke-static {v1, v2}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->-$$Nest$monDisplayFeaturesChangedIfListening(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroid/os/IBinder;)V

    .line 475
    monitor-exit v0

    .line 476
    return-void

    .line 475
    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_7 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public onLowMemory()V
    .registers 1

    .line 480
    return-void
.end method
