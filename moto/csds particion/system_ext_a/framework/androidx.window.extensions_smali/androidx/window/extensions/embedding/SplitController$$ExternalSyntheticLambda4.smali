.class public final synthetic Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Landroidx/window/extensions/embedding/SplitController;


# direct methods
.method public synthetic constructor <init>(Landroidx/window/extensions/embedding/SplitController;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda4;->f$0:Landroidx/window/extensions/embedding/SplitController;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda4;->f$0:Landroidx/window/extensions/embedding/SplitController;

    check-cast p1, Landroid/os/IBinder;

    invoke-static {v0, p1}, Landroidx/window/extensions/embedding/SplitController;->$r8$lambda$8mFzk05EAmiRhRQs06v6JTcHXyk(Landroidx/window/extensions/embedding/SplitController;Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object p1

    return-object p1
.end method
