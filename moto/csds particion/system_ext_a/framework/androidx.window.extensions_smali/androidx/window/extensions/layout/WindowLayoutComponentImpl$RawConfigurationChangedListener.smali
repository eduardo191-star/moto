.class final Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener;
.super Ljava/lang/Object;
.source "WindowLayoutComponentImpl.java"

# interfaces
.implements Ljava/util/function/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/layout/WindowLayoutComponentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "RawConfigurationChangedListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Consumer<",
        "Landroid/os/IBinder;",
        ">;"
    }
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

    .line 454
    iput-object p1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener;->this$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener;-><init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;)V

    return-void
.end method


# virtual methods
.method public accept(Landroid/os/IBinder;)V
    .registers 4
    .param p1, "activityToken"    # Landroid/os/IBinder;

    .line 458
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener;->this$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    invoke-static {v0}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->-$$Nest$fgetmLock(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 459
    :try_start_7
    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener;->this$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    invoke-static {v1, p1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->-$$Nest$monDisplayFeaturesChangedIfListening(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroid/os/IBinder;)V

    .line 460
    monitor-exit v0

    .line 461
    return-void

    .line 460
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 454
    check-cast p1, Landroid/os/IBinder;

    invoke-virtual {p0, p1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener;->accept(Landroid/os/IBinder;)V

    return-void
.end method
