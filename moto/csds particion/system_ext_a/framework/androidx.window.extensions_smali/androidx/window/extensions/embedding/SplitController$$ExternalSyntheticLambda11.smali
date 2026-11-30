.class public final synthetic Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/window/extensions/core/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    check-cast p1, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    invoke-static {v0, p1}, Landroidx/window/extensions/embedding/SplitController;->lambda$getActivityStackToken$3(Ljava/lang/String;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z

    move-result p1

    return p1
.end method
