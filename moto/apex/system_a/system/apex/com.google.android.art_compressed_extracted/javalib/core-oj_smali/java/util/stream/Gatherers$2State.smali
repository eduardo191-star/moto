.class Ljava/util/stream/Gatherers$2State;
.super Ljava/lang/Object;
.source "Gatherers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/util/stream/Gatherers;->scan(Ljava/util/function/Supplier;Ljava/util/function/BiFunction;)Ljava/util/stream/Gatherer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "State"
.end annotation


# instance fields
.field blacklist current:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TR;"
        }
    .end annotation
.end field

.field final synthetic blacklist val$initial:Ljava/util/function/Supplier;

.field final synthetic blacklist val$scanner:Ljava/util/function/BiFunction;


# direct methods
.method constructor blacklist <init>(Ljava/util/function/Supplier;Ljava/util/function/BiFunction;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 316
    iput-object p1, p0, Ljava/util/stream/Gatherers$2State;->val$initial:Ljava/util/function/Supplier;

    iput-object p2, p0, Ljava/util/stream/Gatherers$2State;->val$scanner:Ljava/util/function/BiFunction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 317
    iget-object p1, p0, Ljava/util/stream/Gatherers$2State;->val$initial:Ljava/util/function/Supplier;

    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Ljava/util/stream/Gatherers$2State;->current:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method blacklist integrate(Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TR;>;)Z"
        }
    .end annotation

    .line 319
    .local p1, "element":Ljava/lang/Object;, "TT;"
    .local p2, "downstream":Ljava/util/stream/Gatherer$Downstream;, "Ljava/util/stream/Gatherer$Downstream<-TR;>;"
    iget-object v0, p0, Ljava/util/stream/Gatherers$2State;->val$scanner:Ljava/util/function/BiFunction;

    iget-object v1, p0, Ljava/util/stream/Gatherers$2State;->current:Ljava/lang/Object;

    invoke-interface {v0, v1, p1}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Ljava/util/stream/Gatherers$2State;->current:Ljava/lang/Object;

    invoke-interface {p2, v0}, Ljava/util/stream/Gatherer$Downstream;->push(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
