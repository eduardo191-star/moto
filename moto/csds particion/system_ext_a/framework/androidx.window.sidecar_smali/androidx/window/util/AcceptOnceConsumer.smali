.class public Landroidx/window/util/AcceptOnceConsumer;
.super Ljava/lang/Object;
.source "AcceptOnceConsumer.java"

# interfaces
.implements Ljava/util/function/Consumer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/util/AcceptOnceConsumer$AcceptOnceProducerCallback;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/function/Consumer<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final mCallback:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final mProducer:Landroidx/window/util/AcceptOnceConsumer$AcceptOnceProducerCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/util/AcceptOnceConsumer$AcceptOnceProducerCallback<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/window/util/AcceptOnceConsumer$AcceptOnceProducerCallback;Ljava/util/function/Consumer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/util/AcceptOnceConsumer$AcceptOnceProducerCallback<",
            "TT;>;",
            "Ljava/util/function/Consumer<",
            "TT;>;)V"
        }
    .end annotation

    .line 33
    .local p0, "this":Landroidx/window/util/AcceptOnceConsumer;, "Landroidx/window/util/AcceptOnceConsumer<TT;>;"
    .local p1, "producer":Landroidx/window/util/AcceptOnceConsumer$AcceptOnceProducerCallback;, "Landroidx/window/util/AcceptOnceConsumer$AcceptOnceProducerCallback<TT;>;"
    .local p2, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Landroidx/window/util/AcceptOnceConsumer;->mProducer:Landroidx/window/util/AcceptOnceConsumer$AcceptOnceProducerCallback;

    .line 35
    iput-object p2, p0, Landroidx/window/util/AcceptOnceConsumer;->mCallback:Ljava/util/function/Consumer;

    .line 36
    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 40
    .local p0, "this":Landroidx/window/util/AcceptOnceConsumer;, "Landroidx/window/util/AcceptOnceConsumer<TT;>;"
    .local p1, "t":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Landroidx/window/util/AcceptOnceConsumer;->mCallback:Ljava/util/function/Consumer;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 41
    iget-object v0, p0, Landroidx/window/util/AcceptOnceConsumer;->mProducer:Landroidx/window/util/AcceptOnceConsumer$AcceptOnceProducerCallback;

    invoke-interface {v0, p0}, Landroidx/window/util/AcceptOnceConsumer$AcceptOnceProducerCallback;->onConsumerReadyToBeRemoved(Ljava/util/function/Consumer;)V

    .line 42
    return-void
.end method
