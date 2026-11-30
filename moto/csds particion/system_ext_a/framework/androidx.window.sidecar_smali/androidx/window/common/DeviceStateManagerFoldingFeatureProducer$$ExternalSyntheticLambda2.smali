.class public final synthetic Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

.field public final synthetic f$1:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;Ljava/util/function/Consumer;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda2;->f$0:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    iput-object p2, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda2;->f$1:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda2;->f$0:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    iget-object v1, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda2;->f$1:Ljava/util/function/Consumer;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, p1}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->$r8$lambda$JVS6m01xAnoohJTixZI3fIFxIvY(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;Ljava/util/function/Consumer;Ljava/lang/String;)V

    return-void
.end method
