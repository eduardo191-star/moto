.class public final synthetic Ljdk/internal/vm/ThreadContainers$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic blacklist f$0:Ljdk/internal/vm/ThreadContainer;


# direct methods
.method public synthetic constructor blacklist <init>(Ljdk/internal/vm/ThreadContainer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljdk/internal/vm/ThreadContainers$$ExternalSyntheticLambda2;->f$0:Ljdk/internal/vm/ThreadContainer;

    return-void
.end method


# virtual methods
.method public final whitelist test-api test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Ljdk/internal/vm/ThreadContainers$$ExternalSyntheticLambda2;->f$0:Ljdk/internal/vm/ThreadContainer;

    check-cast p1, Ljdk/internal/vm/ThreadContainer;

    invoke-static {v0, p1}, Ljdk/internal/vm/ThreadContainers;->lambda$children$0(Ljdk/internal/vm/ThreadContainer;Ljdk/internal/vm/ThreadContainer;)Z

    move-result p1

    return p1
.end method
