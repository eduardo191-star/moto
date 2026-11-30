.class public final synthetic Ljdk/internal/vm/SharedThreadContainer$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic blacklist f$0:Ljdk/internal/vm/SharedThreadContainer;


# direct methods
.method public synthetic constructor blacklist <init>(Ljdk/internal/vm/SharedThreadContainer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljdk/internal/vm/SharedThreadContainer$$ExternalSyntheticLambda0;->f$0:Ljdk/internal/vm/SharedThreadContainer;

    return-void
.end method


# virtual methods
.method public final whitelist test-api test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Ljdk/internal/vm/SharedThreadContainer$$ExternalSyntheticLambda0;->f$0:Ljdk/internal/vm/SharedThreadContainer;

    check-cast p1, Ljava/lang/Thread;

    invoke-static {v0, p1}, Ljdk/internal/vm/SharedThreadContainer;->$r8$lambda$u-RmNEjANY46o5xy6egLaVL6D24(Ljdk/internal/vm/SharedThreadContainer;Ljava/lang/Thread;)Z

    move-result p1

    return p1
.end method
