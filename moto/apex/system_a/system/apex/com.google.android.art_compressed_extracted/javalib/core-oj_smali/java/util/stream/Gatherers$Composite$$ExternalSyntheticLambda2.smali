.class public final synthetic Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic blacklist f$0:Ljava/util/function/BiConsumer;

.field public final synthetic blacklist f$1:Ljava/util/stream/Gatherer$Integrator;

.field public final synthetic blacklist f$2:Ljava/util/function/BiConsumer;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda2;->f$0:Ljava/util/function/BiConsumer;

    iput-object p2, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda2;->f$1:Ljava/util/stream/Gatherer$Integrator;

    iput-object p3, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda2;->f$2:Ljava/util/function/BiConsumer;

    return-void
.end method


# virtual methods
.method public final whitelist test-api accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    .line 0
    iget-object v0, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda2;->f$0:Ljava/util/function/BiConsumer;

    iget-object v1, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda2;->f$1:Ljava/util/stream/Gatherer$Integrator;

    iget-object v2, p0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda2;->f$2:Ljava/util/function/BiConsumer;

    check-cast p1, Ljava/lang/Void;

    check-cast p2, Ljava/util/stream/Gatherer$Downstream;

    invoke-static {v0, v1, v2, p1, p2}, Ljava/util/stream/Gatherers$Composite;->lambda$impl$3(Ljava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;Ljava/lang/Void;Ljava/util/stream/Gatherer$Downstream;)V

    return-void
.end method
