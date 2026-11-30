.class public final synthetic Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/window/extensions/core/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroidx/window/extensions/embedding/SplitController;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Landroid/window/WindowContainerTransaction;


# direct methods
.method public synthetic constructor <init>(Landroidx/window/extensions/embedding/SplitController;Ljava/util/List;Landroid/window/WindowContainerTransaction;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda6;->f$0:Landroidx/window/extensions/embedding/SplitController;

    iput-object p2, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda6;->f$1:Ljava/util/List;

    iput-object p3, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda6;->f$2:Landroid/window/WindowContainerTransaction;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda6;->f$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda6;->f$1:Ljava/util/List;

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda6;->f$2:Landroid/window/WindowContainerTransaction;

    check-cast p1, Landroidx/window/extensions/embedding/TaskContainer;

    invoke-static {v0, v1, v2, p1}, Landroidx/window/extensions/embedding/SplitController;->$r8$lambda$WzvOp1O7KF3JIYP0esSskBskaNw(Landroidx/window/extensions/embedding/SplitController;Ljava/util/List;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V

    return-void
.end method
