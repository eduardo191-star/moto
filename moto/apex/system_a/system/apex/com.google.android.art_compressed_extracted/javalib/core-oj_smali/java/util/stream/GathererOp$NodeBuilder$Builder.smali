.class final Ljava/util/stream/GathererOp$NodeBuilder$Builder;
.super Ljava/util/stream/SpinedBuffer;
.source "GathererOp.java"

# interfaces
.implements Ljava/util/stream/Node;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/stream/GathererOp$NodeBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<X:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/stream/SpinedBuffer<",
        "TX;>;",
        "Ljava/util/stream/Node<",
        "TX;>;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 80
    .local p0, "this":Ljava/util/stream/GathererOp$NodeBuilder$Builder;, "Ljava/util/stream/GathererOp$NodeBuilder$Builder<TX;>;"
    invoke-direct {p0}, Ljava/util/stream/SpinedBuffer;-><init>()V

    .line 81
    return-void
.end method
