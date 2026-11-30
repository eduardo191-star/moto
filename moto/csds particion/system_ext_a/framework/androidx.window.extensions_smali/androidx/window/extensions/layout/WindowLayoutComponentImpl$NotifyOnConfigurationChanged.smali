.class final Landroidx/window/extensions/layout/WindowLayoutComponentImpl$NotifyOnConfigurationChanged;
.super Landroidx/window/common/EmptyLifecycleCallbacksAdapter;
.source "WindowLayoutComponentImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/layout/WindowLayoutComponentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "NotifyOnConfigurationChanged"
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;


# direct methods
.method private constructor <init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 436
    iput-object p1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$NotifyOnConfigurationChanged;->this$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    invoke-direct {p0}, Landroidx/window/common/EmptyLifecycleCallbacksAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroidx/window/extensions/layout/WindowLayoutComponentImpl$NotifyOnConfigurationChanged-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$NotifyOnConfigurationChanged;-><init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;)V

    return-void
.end method


# virtual methods
.method public onActivityConfigurationChanged(Landroid/app/Activity;)V
    .registers 5
    .param p1, "activity"    # Landroid/app/Activity;

    .line 447
    invoke-super {p0, p1}, Landroidx/window/common/EmptyLifecycleCallbacksAdapter;->onActivityConfigurationChanged(Landroid/app/Activity;)V

    .line 448
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$NotifyOnConfigurationChanged;->this$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    invoke-static {v0}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->-$$Nest$fgetmLock(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 449
    :try_start_a
    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$NotifyOnConfigurationChanged;->this$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    invoke-virtual {p1}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v1, v2}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->-$$Nest$monDisplayFeaturesChangedIfListening(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroid/os/IBinder;)V

    .line 450
    monitor-exit v0

    .line 451
    return-void

    .line 450
    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_a .. :try_end_17} :catchall_15

    throw v1
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 6
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .line 439
    invoke-super {p0, p1, p2}, Landroidx/window/common/EmptyLifecycleCallbacksAdapter;->onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V

    .line 440
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$NotifyOnConfigurationChanged;->this$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    invoke-static {v0}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->-$$Nest$fgetmLock(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 441
    :try_start_a
    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$NotifyOnConfigurationChanged;->this$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    invoke-virtual {p1}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v1, v2}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->-$$Nest$monDisplayFeaturesChangedIfListening(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroid/os/IBinder;)V

    .line 442
    monitor-exit v0

    .line 443
    return-void

    .line 442
    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_a .. :try_end_17} :catchall_15

    throw v1
.end method
