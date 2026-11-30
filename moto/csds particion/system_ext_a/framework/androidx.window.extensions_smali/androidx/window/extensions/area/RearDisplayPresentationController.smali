.class Landroidx/window/extensions/area/RearDisplayPresentationController;
.super Ljava/lang/Object;
.source "RearDisplayPresentationController.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mExtensionWindowAreaPresentation:Landroidx/window/extensions/area/ExtensionWindowAreaPresentation;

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
.method constructor <init>(Landroid/content/Context;Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 58
    .local p2, "stateConsumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    iput-object p1, p0, Landroidx/window/extensions/area/RearDisplayPresentationController;->mContext:Landroid/content/Context;

    .line 63
    iput-object p2, p0, Landroidx/window/extensions/area/RearDisplayPresentationController;->mStateConsumer:Landroidx/window/extensions/core/util/function/Consumer;

    .line 64
    return-void
.end method


# virtual methods
.method public endSession()V
    .registers 3

    .line 73
    iget-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationController;->mStateConsumer:Landroidx/window/extensions/core/util/function/Consumer;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 74
    return-void
.end method

.method public getWindowAreaPresentation()Landroidx/window/extensions/area/ExtensionWindowAreaPresentation;
    .registers 2

    .line 78
    iget-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationController;->mExtensionWindowAreaPresentation:Landroidx/window/extensions/area/ExtensionWindowAreaPresentation;

    return-object v0
.end method

.method public startSession(Landroid/view/Display;)V
    .registers 5
    .param p1, "rearDisplay"    # Landroid/view/Display;

    .line 67
    new-instance v0, Landroidx/window/extensions/area/RearDisplayPresentation;

    iget-object v1, p0, Landroidx/window/extensions/area/RearDisplayPresentationController;->mContext:Landroid/content/Context;

    iget-object v2, p0, Landroidx/window/extensions/area/RearDisplayPresentationController;->mStateConsumer:Landroidx/window/extensions/core/util/function/Consumer;

    invoke-direct {v0, v1, p1, v2}, Landroidx/window/extensions/area/RearDisplayPresentation;-><init>(Landroid/content/Context;Landroid/view/Display;Landroidx/window/extensions/core/util/function/Consumer;)V

    iput-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationController;->mExtensionWindowAreaPresentation:Landroidx/window/extensions/area/ExtensionWindowAreaPresentation;

    .line 69
    iget-object v0, p0, Landroidx/window/extensions/area/RearDisplayPresentationController;->mStateConsumer:Landroidx/window/extensions/core/util/function/Consumer;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 70
    return-void
.end method
