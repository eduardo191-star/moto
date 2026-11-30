.class final Ljava/util/stream/GathererOp$NodeBuilder;
.super Ljava/lang/Object;
.source "GathererOp.java"

# interfaces
.implements Ljava/util/function/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/stream/GathererOp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "NodeBuilder"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/util/stream/GathererOp$NodeBuilder$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<X:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/function/Consumer<",
        "TX;>;"
    }
.end annotation


# static fields
.field private static final blacklist LINEAR_APPEND_MAX:I = 0x8


# instance fields
.field private blacklist leftMost:Ljava/util/stream/Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/Node<",
            "TX;>;"
        }
    .end annotation
.end field

.field private blacklist rightMost:Ljava/util/stream/GathererOp$NodeBuilder$Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/GathererOp$NodeBuilder$Builder<",
            "TX;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 84
    .local p0, "this":Ljava/util/stream/GathererOp$NodeBuilder;, "Ljava/util/stream/GathererOp$NodeBuilder<TX;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    return-void
.end method

.method private blacklist isEmpty()Z
    .registers 2

    .line 91
    .local p0, "this":Ljava/util/stream/GathererOp$NodeBuilder;, "Ljava/util/stream/GathererOp$NodeBuilder<TX;>;"
    iget-object v0, p0, Ljava/util/stream/GathererOp$NodeBuilder;->rightMost:Ljava/util/stream/GathererOp$NodeBuilder$Builder;

    if-nez v0, :cond_a

    iget-object v0, p0, Ljava/util/stream/GathererOp$NodeBuilder;->leftMost:Ljava/util/stream/Node;

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method


# virtual methods
.method public whitelist test-api accept(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TX;)V"
        }
    .end annotation

    .line 96
    .local p0, "this":Ljava/util/stream/GathererOp$NodeBuilder;, "Ljava/util/stream/GathererOp$NodeBuilder<TX;>;"
    .local p1, "x":Ljava/lang/Object;, "TX;"
    iget-object v0, p0, Ljava/util/stream/GathererOp$NodeBuilder;->rightMost:Ljava/util/stream/GathererOp$NodeBuilder$Builder;

    .line 97
    .local v0, "b":Ljava/util/stream/GathererOp$NodeBuilder$Builder;, "Ljava/util/stream/GathererOp$NodeBuilder$Builder<TX;>;"
    if-nez v0, :cond_c

    new-instance v1, Ljava/util/stream/GathererOp$NodeBuilder$Builder;

    invoke-direct {v1}, Ljava/util/stream/GathererOp$NodeBuilder$Builder;-><init>()V

    iput-object v1, p0, Ljava/util/stream/GathererOp$NodeBuilder;->rightMost:Ljava/util/stream/GathererOp$NodeBuilder$Builder;

    goto :goto_d

    :cond_c
    move-object v1, v0

    :goto_d
    invoke-virtual {v1, p1}, Ljava/util/stream/SpinedBuffer;->accept(Ljava/lang/Object;)V

    .line 98
    return-void
.end method

.method public blacklist build()Ljava/util/stream/Node;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Node<",
            "TX;>;"
        }
    .end annotation

    .line 117
    .local p0, "this":Ljava/util/stream/GathererOp$NodeBuilder;, "Ljava/util/stream/GathererOp$NodeBuilder<TX;>;"
    invoke-direct {p0}, Ljava/util/stream/GathererOp$NodeBuilder;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 118
    sget-object v0, Ljava/util/stream/StreamShape;->REFERENCE:Ljava/util/stream/StreamShape;

    invoke-static {v0}, Ljava/util/stream/Nodes;->emptyNode(Ljava/util/stream/StreamShape;)Ljava/util/stream/Node;

    move-result-object v0

    return-object v0

    .line 120
    :cond_d
    iget-object v0, p0, Ljava/util/stream/GathererOp$NodeBuilder;->rightMost:Ljava/util/stream/GathererOp$NodeBuilder$Builder;

    .line 122
    .local v0, "rm":Ljava/util/stream/GathererOp$NodeBuilder$Builder;, "Ljava/util/stream/GathererOp$NodeBuilder$Builder<TX;>;"
    if-eqz v0, :cond_22

    .line 123
    const/4 v1, 0x0

    iput-object v1, p0, Ljava/util/stream/GathererOp$NodeBuilder;->rightMost:Ljava/util/stream/GathererOp$NodeBuilder$Builder;

    .line 124
    iget-object v1, p0, Ljava/util/stream/GathererOp$NodeBuilder;->leftMost:Ljava/util/stream/Node;

    .line 125
    .local v1, "lm":Ljava/util/stream/Node;, "Ljava/util/stream/Node<TX;>;"
    if-nez v1, :cond_1a

    move-object v2, v0

    goto :goto_20

    :cond_1a
    sget-object v2, Ljava/util/stream/StreamShape;->REFERENCE:Ljava/util/stream/StreamShape;

    invoke-static {v2, v1, v0}, Ljava/util/stream/Nodes;->conc(Ljava/util/stream/StreamShape;Ljava/util/stream/Node;Ljava/util/stream/Node;)Ljava/util/stream/Node;

    move-result-object v2

    :goto_20
    iput-object v2, p0, Ljava/util/stream/GathererOp$NodeBuilder;->leftMost:Ljava/util/stream/Node;

    .line 128
    .end local v1    # "lm":Ljava/util/stream/Node;, "Ljava/util/stream/Node<TX;>;"
    :cond_22
    iget-object v1, p0, Ljava/util/stream/GathererOp$NodeBuilder;->leftMost:Ljava/util/stream/Node;

    return-object v1
.end method

.method public blacklist join(Ljava/util/stream/GathererOp$NodeBuilder;)Ljava/util/stream/GathererOp$NodeBuilder;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/GathererOp$NodeBuilder<",
            "TX;>;)",
            "Ljava/util/stream/GathererOp$NodeBuilder<",
            "TX;>;"
        }
    .end annotation

    .line 101
    .local p0, "this":Ljava/util/stream/GathererOp$NodeBuilder;, "Ljava/util/stream/GathererOp$NodeBuilder<TX;>;"
    .local p1, "that":Ljava/util/stream/GathererOp$NodeBuilder;, "Ljava/util/stream/GathererOp$NodeBuilder<TX;>;"
    invoke-direct {p0}, Ljava/util/stream/GathererOp$NodeBuilder;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 102
    return-object p1

    .line 104
    :cond_7
    invoke-direct {p1}, Ljava/util/stream/GathererOp$NodeBuilder;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_33

    .line 105
    invoke-virtual {p1}, Ljava/util/stream/GathererOp$NodeBuilder;->build()Ljava/util/stream/Node;

    move-result-object v0

    .line 106
    .local v0, "tb":Ljava/util/stream/Node;, "Ljava/util/stream/Node<TX;>;"
    iget-object v1, p0, Ljava/util/stream/GathererOp$NodeBuilder;->rightMost:Ljava/util/stream/GathererOp$NodeBuilder$Builder;

    if-eqz v1, :cond_27

    instance-of v1, v0, Ljava/util/stream/GathererOp$NodeBuilder$Builder;

    if-eqz v1, :cond_27

    .line 107
    invoke-interface {v0}, Ljava/util/stream/Node;->count()J

    move-result-wide v1

    const-wide/16 v3, 0x8

    cmp-long v1, v1, v3

    if-gez v1, :cond_27

    .line 108
    invoke-interface {v0, p0}, Ljava/util/stream/Node;->forEach(Ljava/util/function/Consumer;)V

    goto :goto_33

    .line 110
    :cond_27
    sget-object v1, Ljava/util/stream/StreamShape;->REFERENCE:Ljava/util/stream/StreamShape;

    invoke-virtual {p0}, Ljava/util/stream/GathererOp$NodeBuilder;->build()Ljava/util/stream/Node;

    move-result-object v2

    invoke-static {v1, v2, v0}, Ljava/util/stream/Nodes;->conc(Ljava/util/stream/StreamShape;Ljava/util/stream/Node;Ljava/util/stream/Node;)Ljava/util/stream/Node;

    move-result-object v1

    iput-object v1, p0, Ljava/util/stream/GathererOp$NodeBuilder;->leftMost:Ljava/util/stream/Node;

    .line 113
    .end local v0    # "tb":Ljava/util/stream/Node;, "Ljava/util/stream/Node<TX;>;"
    :cond_33
    :goto_33
    return-object p0
.end method
