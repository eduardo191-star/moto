.class public final synthetic Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/stream/Gatherer$Integrator$Greedy;


# direct methods
.method public synthetic constructor blacklist <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final whitelist test-api integrate(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z
    .registers 4

    .line 0
    check-cast p1, Ljava/util/stream/Gatherers$Composite$1State;

    invoke-virtual {p1, p2, p3}, Ljava/util/stream/Gatherers$Composite$1State;->integrate(Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z

    move-result p1

    return p1
.end method
