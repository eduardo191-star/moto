.class Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$1;
.super Ljava/lang/Object;
.source "DeviceStateManagerFoldingFeatureProducer.java"

# interfaces
.implements Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;


# direct methods
.method public static synthetic $r8$lambda$LAGjBxBM6Q2r76dEXoW0YDvxXnY(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->-$$Nest$mnotifyFoldingFeatureChange(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)V
    .registers 2
    .param p1, "this$0"    # Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 85
    iput-object p1, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$1;->this$0:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDeviceStateChanged(Landroid/hardware/devicestate/DeviceState;)V
    .registers 5
    .param p1, "state"    # Landroid/hardware/devicestate/DeviceState;

    .line 88
    iget-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$1;->this$0:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    invoke-static {v0, p1}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->-$$Nest$fputmCurrentDeviceState(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;Landroid/hardware/devicestate/DeviceState;)V

    .line 89
    iget-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$1;->this$0:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    invoke-static {v0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->-$$Nest$fgetmRawFoldSupplier(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)Landroidx/window/common/RawFoldingFeatureProducer;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$1;->this$0:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    new-instance v2, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$1$$ExternalSyntheticLambda0;-><init>(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)V

    invoke-virtual {v0, v2}, Landroidx/window/common/RawFoldingFeatureProducer;->getData(Ljava/util/function/Consumer;)V

    .line 91
    return-void
.end method
