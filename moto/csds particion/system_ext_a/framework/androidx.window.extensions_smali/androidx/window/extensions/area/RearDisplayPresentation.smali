.class Landroidx/window/extensions/area/RearDisplayPresentation;
.super Landroid/app/Presentation;
.source "RearDisplayPresentation.java"

# interfaces
.implements Landroidx/window/extensions/area/ExtensionWindowAreaPresentation;


# instance fields
.field private final mStateConsumer:Landroidx/window/extensions/core/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/view/Display;Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 4
    .param p1, "outerContext"    # Landroid/content/Context;
    .param p2, "display"    # Landroid/view/Display;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/view/Display;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 38
    .local p3, "stateConsumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    invoke-direct {p0, p1, p2}, Landroid/app/Presentation;-><init>(Landroid/content/Context;Landroid/view/Display;)V

    .line 39
    iput-object p3, p0, Landroidx/window/extensions/area/RearDisplayPresentation;->mStateConsumer:Landroidx/window/extensions/core/util/function/Consumer;

    .line 40
    return-void
.end method


# virtual methods
.method public getPresentationContext()Landroid/content/Context;
    .registers 2

    .line 58
    invoke-virtual {p0}, Landroidx/window/extensions/area/RearDisplayPresentation;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method protected onStart()V
    .registers 3

    .line 51
    invoke-super {p0}, Landroid/app/Presentation;->onStart()V

    .line 52
    iget-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentation;->mStateConsumer:Landroidx/window/extensions/core/util/function/Consumer;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 53
    return-void
.end method

.method public setPresentationView(Landroid/view/View;)V
    .registers 3
    .param p1, "view"    # Landroid/view/View;

    .line 63
    invoke-virtual {p0, p1}, Landroidx/window/extensions/area/RearDisplayPresentation;->setContentView(Landroid/view/View;)V

    .line 64
    invoke-virtual {p0}, Landroidx/window/extensions/area/RearDisplayPresentation;->isShowing()Z

    move-result v0

    if-nez v0, :cond_c

    .line 65
    invoke-virtual {p0}, Landroidx/window/extensions/area/RearDisplayPresentation;->show()V

    .line 67
    :cond_c
    return-void
.end method
