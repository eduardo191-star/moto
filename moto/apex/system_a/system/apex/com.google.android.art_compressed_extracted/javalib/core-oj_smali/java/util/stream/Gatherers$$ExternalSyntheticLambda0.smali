.class public final synthetic Ljava/util/stream/Gatherers$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic blacklist f$0:Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/util/function/Supplier;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Supplier;

    return-void
.end method


# virtual methods
.method public final whitelist test-api get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Supplier;

    invoke-static {v0}, Ljava/util/stream/Gatherers;->lambda$fold$2(Ljava/util/function/Supplier;)Ljava/util/stream/Gatherers$1State;

    move-result-object v0

    return-object v0
.end method
