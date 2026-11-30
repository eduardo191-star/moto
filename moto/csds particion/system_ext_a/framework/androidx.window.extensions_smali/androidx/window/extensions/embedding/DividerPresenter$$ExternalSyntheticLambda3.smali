.class public final synthetic Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/window/extensions/core/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroidx/window/extensions/embedding/DividerPresenter;

.field public final synthetic f$1:Landroid/view/SurfaceControl$Transaction;


# direct methods
.method public synthetic constructor <init>(Landroidx/window/extensions/embedding/DividerPresenter;Landroid/view/SurfaceControl$Transaction;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda3;->f$0:Landroidx/window/extensions/embedding/DividerPresenter;

    iput-object p2, p0, Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda3;->f$1:Landroid/view/SurfaceControl$Transaction;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda3;->f$0:Landroidx/window/extensions/embedding/DividerPresenter;

    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda3;->f$1:Landroid/view/SurfaceControl$Transaction;

    check-cast p1, Landroid/window/WindowContainerTransaction;

    invoke-static {v0, v1, p1}, Landroidx/window/extensions/embedding/DividerPresenter;->$r8$lambda$RPF652m-pnngVvOuaz6zHf7mPPg(Landroidx/window/extensions/embedding/DividerPresenter;Landroid/view/SurfaceControl$Transaction;Landroid/window/WindowContainerTransaction;)V

    return-void
.end method
