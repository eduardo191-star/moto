.class public final synthetic Ljava/util/stream/Gatherers$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic blacklist f$0:Ljava/util/function/Supplier;

.field public final synthetic blacklist f$1:Ljava/util/function/BiFunction;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/util/function/Supplier;Ljava/util/function/BiFunction;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda9;->f$0:Ljava/util/function/Supplier;

    iput-object p2, p0, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda9;->f$1:Ljava/util/function/BiFunction;

    return-void
.end method


# virtual methods
.method public final whitelist test-api get()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda9;->f$0:Ljava/util/function/Supplier;

    iget-object v1, p0, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda9;->f$1:Ljava/util/function/BiFunction;

    invoke-static {v0, v1}, Ljava/util/stream/Gatherers;->lambda$scan$5(Ljava/util/function/Supplier;Ljava/util/function/BiFunction;)Ljava/util/stream/Gatherers$2State;

    move-result-object v0

    return-object v0
.end method
