.class public final synthetic Ljava/util/stream/Gatherers$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic blacklist f$0:I


# direct methods
.method public synthetic constructor blacklist <init>(I)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda6;->f$0:I

    return-void
.end method


# virtual methods
.method public final whitelist test-api get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget v0, p0, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda6;->f$0:I

    invoke-static {v0}, Ljava/util/stream/Gatherers;->lambda$windowSliding$1(I)Ljava/util/stream/Gatherers$1SlidingWindow;

    move-result-object v0

    return-object v0
.end method
