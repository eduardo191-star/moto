.class public final synthetic Ljava/util/stream/Gatherers$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# direct methods
.method public synthetic constructor blacklist <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final whitelist test-api accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 0
    check-cast p1, Ljava/util/stream/Gatherers$1State;

    check-cast p2, Ljava/util/stream/Gatherer$Downstream;

    invoke-static {p1, p2}, Ljava/util/stream/Gatherers;->lambda$fold$4(Ljava/util/stream/Gatherers$1State;Ljava/util/stream/Gatherer$Downstream;)V

    return-void
.end method
