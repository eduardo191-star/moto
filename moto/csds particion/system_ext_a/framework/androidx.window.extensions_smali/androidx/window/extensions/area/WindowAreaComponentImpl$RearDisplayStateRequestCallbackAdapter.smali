.class Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;
.super Ljava/lang/Object;
.source "WindowAreaComponentImpl.java"

# interfaces
.implements Landroid/hardware/devicestate/DeviceStateRequest$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/area/WindowAreaComponentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RearDisplayStateRequestCallbackAdapter"
.end annotation


# instance fields
.field private final mRearDisplaySessionCallback:Landroidx/window/extensions/core/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Landroidx/window/extensions/area/WindowAreaComponentImpl;


# direct methods
.method constructor <init>(Landroidx/window/extensions/area/WindowAreaComponentImpl;Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 3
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 609
    .local p2, "callback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    iput-object p1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;->this$0:Landroidx/window/extensions/area/WindowAreaComponentImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 610
    iput-object p2, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;->mRearDisplaySessionCallback:Landroidx/window/extensions/core/util/function/Consumer;

    .line 611
    return-void
.end method


# virtual methods
.method public onRequestActivated(Landroid/hardware/devicestate/DeviceStateRequest;)V
    .registers 5
    .param p1, "request"    # Landroid/hardware/devicestate/DeviceStateRequest;

    .line 615
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;->this$0:Landroidx/window/extensions/area/WindowAreaComponentImpl;

    invoke-static {v0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->-$$Nest$fgetmLock(Landroidx/window/extensions/area/WindowAreaComponentImpl;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 616
    :try_start_7
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;->this$0:Landroidx/window/extensions/area/WindowAreaComponentImpl;

    invoke-static {v1}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->-$$Nest$fgetmRearDisplayStateRequest(Landroidx/window/extensions/area/WindowAreaComponentImpl;)Landroid/hardware/devicestate/DeviceStateRequest;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 617
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;->this$0:Landroidx/window/extensions/area/WindowAreaComponentImpl;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->-$$Nest$fputmRearDisplaySessionStatus(Landroidx/window/extensions/area/WindowAreaComponentImpl;I)V

    .line 618
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;->mRearDisplaySessionCallback:Landroidx/window/extensions/core/util/function/Consumer;

    iget-object v2, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;->this$0:Landroidx/window/extensions/area/WindowAreaComponentImpl;

    invoke-static {v2}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->-$$Nest$fgetmRearDisplaySessionStatus(Landroidx/window/extensions/area/WindowAreaComponentImpl;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 620
    :cond_28
    monitor-exit v0

    .line 621
    return-void

    .line 620
    :catchall_2a
    move-exception v1

    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_7 .. :try_end_2c} :catchall_2a

    throw v1
.end method

.method public onRequestCanceled(Landroid/hardware/devicestate/DeviceStateRequest;)V
    .registers 5
    .param p1, "request"    # Landroid/hardware/devicestate/DeviceStateRequest;

    .line 625
    iget-object v0, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;->this$0:Landroidx/window/extensions/area/WindowAreaComponentImpl;

    invoke-static {v0}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->-$$Nest$fgetmLock(Landroidx/window/extensions/area/WindowAreaComponentImpl;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 626
    :try_start_7
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;->this$0:Landroidx/window/extensions/area/WindowAreaComponentImpl;

    invoke-static {v1}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->-$$Nest$fgetmRearDisplayStateRequest(Landroidx/window/extensions/area/WindowAreaComponentImpl;)Landroid/hardware/devicestate/DeviceStateRequest;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 627
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;->this$0:Landroidx/window/extensions/area/WindowAreaComponentImpl;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->-$$Nest$fputmRearDisplayStateRequest(Landroidx/window/extensions/area/WindowAreaComponentImpl;Landroid/hardware/devicestate/DeviceStateRequest;)V

    .line 629
    :cond_19
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;->this$0:Landroidx/window/extensions/area/WindowAreaComponentImpl;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->-$$Nest$fputmRearDisplaySessionStatus(Landroidx/window/extensions/area/WindowAreaComponentImpl;I)V

    .line 630
    iget-object v1, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;->mRearDisplaySessionCallback:Landroidx/window/extensions/core/util/function/Consumer;

    iget-object v2, p0, Landroidx/window/extensions/area/WindowAreaComponentImpl$RearDisplayStateRequestCallbackAdapter;->this$0:Landroidx/window/extensions/area/WindowAreaComponentImpl;

    invoke-static {v2}, Landroidx/window/extensions/area/WindowAreaComponentImpl;->-$$Nest$fgetmRearDisplaySessionStatus(Landroidx/window/extensions/area/WindowAreaComponentImpl;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 631
    monitor-exit v0

    .line 632
    return-void

    .line 631
    :catchall_30
    move-exception v1

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_7 .. :try_end_32} :catchall_30

    throw v1
.end method
