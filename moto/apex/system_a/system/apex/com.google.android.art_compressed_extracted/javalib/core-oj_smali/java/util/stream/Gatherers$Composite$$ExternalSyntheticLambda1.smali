.class public final synthetic Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/stream/Gatherer$Integrator$Greedy;


# instance fields
.field public final synthetic blacklist f$0:Ljava/util/stream/Gatherer$Integrator;

.field public final synthetic blacklist f$1:Ljava/util/stream/Gatherer$Integrator;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/util/stream/Gatherer$Integrator;Ljava/util/stream/Gatherer$Integrator;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda1;->f$0:Ljava/util/stream/Gatherer$Integrator;

    iput-object p2, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda1;->f$1:Ljava/util/stream/Gatherer$Integrator;

    return-void
.end method


# virtual methods
.method public final whitelist test-api integrate(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z
    .registers 6

    .line 0
    iget-object v0, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda1;->f$0:Ljava/util/stream/Gatherer$Integrator;

    iget-object v1, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda1;->f$1:Ljava/util/stream/Gatherer$Integrator;

    check-cast p1, Ljava/lang/Void;

    invoke-static {v0, v1, p1, p2, p3}, Ljava/util/stream/Gatherers$Composite;->lambda$impl$1(Ljava/util/stream/Gatherer$Integrator;Ljava/util/stream/Gatherer$Integrator;Ljava/lang/Void;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z

    move-result p1

    return p1
.end method
