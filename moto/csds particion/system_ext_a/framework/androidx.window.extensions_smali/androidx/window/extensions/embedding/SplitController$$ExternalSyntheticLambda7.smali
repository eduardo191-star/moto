.class public final synthetic Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/window/extensions/core/util/function/Consumer;

.field public final synthetic f$1:Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;


# direct methods
.method public synthetic constructor <init>(Landroidx/window/extensions/core/util/function/Consumer;Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda7;->f$0:Landroidx/window/extensions/core/util/function/Consumer;

    iput-object p2, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda7;->f$1:Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda7;->f$0:Landroidx/window/extensions/core/util/function/Consumer;

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda7;->f$1:Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;

    invoke-static {v0, v1}, Landroidx/window/extensions/embedding/SplitController;->lambda$onActivityWindowInfoChanged$9(Landroidx/window/extensions/core/util/function/Consumer;Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;)V

    return-void
.end method
