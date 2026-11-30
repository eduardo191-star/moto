.class public final synthetic Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Landroidx/window/extensions/embedding/SplitController;


# direct methods
.method public synthetic constructor <init>(Landroidx/window/extensions/embedding/SplitController;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda1;->f$0:Landroidx/window/extensions/embedding/SplitController;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda1;->f$0:Landroidx/window/extensions/embedding/SplitController;

    check-cast p1, Landroid/os/IBinder;

    check-cast p2, Landroid/window/ActivityWindowInfo;

    invoke-virtual {v0, p1, p2}, Landroidx/window/extensions/embedding/SplitController;->onActivityWindowInfoChanged(Landroid/os/IBinder;Landroid/window/ActivityWindowInfo;)V

    return-void
.end method
