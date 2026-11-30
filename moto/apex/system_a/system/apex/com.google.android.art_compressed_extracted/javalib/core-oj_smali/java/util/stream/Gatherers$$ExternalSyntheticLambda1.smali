.class public final synthetic Ljava/util/stream/Gatherers$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/stream/Gatherer$Integrator$Greedy;


# instance fields
.field public final synthetic blacklist f$0:Ljava/util/function/BiFunction;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/util/function/BiFunction;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda1;->f$0:Ljava/util/function/BiFunction;

    return-void
.end method


# virtual methods
.method public final whitelist test-api integrate(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z
    .registers 5

    .line 0
    iget-object v0, p0, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda1;->f$0:Ljava/util/function/BiFunction;

    check-cast p1, Ljava/util/stream/Gatherers$1State;

    invoke-static {v0, p1, p2, p3}, Ljava/util/stream/Gatherers;->lambda$fold$3(Ljava/util/function/BiFunction;Ljava/util/stream/Gatherers$1State;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z

    move-result p1

    return p1
.end method
