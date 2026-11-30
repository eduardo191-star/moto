.class public final synthetic Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Landroidx/window/extensions/core/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroid/content/Context;Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda1;->f$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    iput-object p2, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    iput-object p3, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda1;->f$2:Landroidx/window/extensions/core/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda1;->f$0:Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    iget-object v2, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda1;->f$2:Landroidx/window/extensions/core/util/function/Consumer;

    check-cast p1, Ljava/util/List;

    invoke-static {v0, v1, v2, p1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->$r8$lambda$AYmIqH7TH4YHNwY6t8u1jOPp-KQ(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroid/content/Context;Landroidx/window/extensions/core/util/function/Consumer;Ljava/util/List;)V

    return-void
.end method
