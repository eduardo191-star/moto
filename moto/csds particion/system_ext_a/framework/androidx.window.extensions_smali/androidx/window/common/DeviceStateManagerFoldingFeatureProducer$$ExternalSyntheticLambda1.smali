.class public final synthetic Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;


# direct methods
.method public synthetic constructor <init>(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda1;->f$0:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda1;->f$0:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->$r8$lambda$GB0hfZ-lxAe8HsA-zP_T0uLXh8Q(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
