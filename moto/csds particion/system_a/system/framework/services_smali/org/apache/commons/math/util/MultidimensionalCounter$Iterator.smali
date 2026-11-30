.class public Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;
.super Ljava/lang/Object;
.source "MultidimensionalCounter.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/math/util/MultidimensionalCounter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Iterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field private count:I

.field private final counter:[I

.field final synthetic this$0:Lorg/apache/commons/math/util/MultidimensionalCounter;


# direct methods
.method constructor <init>(Lorg/apache/commons/math/util/MultidimensionalCounter;)V
    .registers 5
    .param p1, "this$0"    # Lorg/apache/commons/math/util/MultidimensionalCounter;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 84
    iput-object p1, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->this$0:Lorg/apache/commons/math/util/MultidimensionalCounter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iget-object v0, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->this$0:Lorg/apache/commons/math/util/MultidimensionalCounter;

    # getter for: Lorg/apache/commons/math/util/MultidimensionalCounter;->dimension:I
    invoke-static {v0}, Lorg/apache/commons/math/util/MultidimensionalCounter;->access$000(Lorg/apache/commons/math/util/MultidimensionalCounter;)I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->counter:[I

    .line 78
    const/4 v0, -0x1

    iput v0, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->count:I

    .line 85
    iget-object v1, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->counter:[I

    # getter for: Lorg/apache/commons/math/util/MultidimensionalCounter;->last:I
    invoke-static {p1}, Lorg/apache/commons/math/util/MultidimensionalCounter;->access$100(Lorg/apache/commons/math/util/MultidimensionalCounter;)I

    move-result v2

    aput v0, v1, v2

    .line 86
    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 123
    iget v0, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->count:I

    return v0
.end method

.method public getCount(I)I
    .registers 3
    .param p1, "dim"    # I

    .line 146
    iget-object v0, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->counter:[I

    aget v0, v0, p1

    return v0
.end method

.method public getCounts()[I
    .registers 4

    .line 131
    iget-object v0, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->this$0:Lorg/apache/commons/math/util/MultidimensionalCounter;

    iget-object v1, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->counter:[I

    iget-object v2, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->this$0:Lorg/apache/commons/math/util/MultidimensionalCounter;

    # getter for: Lorg/apache/commons/math/util/MultidimensionalCounter;->dimension:I
    invoke-static {v2}, Lorg/apache/commons/math/util/MultidimensionalCounter;->access$000(Lorg/apache/commons/math/util/MultidimensionalCounter;)I

    move-result v2

    # invokes: Lorg/apache/commons/math/util/MultidimensionalCounter;->copyOf([II)[I
    invoke-static {v0, v1, v2}, Lorg/apache/commons/math/util/MultidimensionalCounter;->access$300(Lorg/apache/commons/math/util/MultidimensionalCounter;[II)[I

    move-result-object v0

    return-object v0
.end method

.method public hasNext()Z
    .registers 5

    .line 92
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->this$0:Lorg/apache/commons/math/util/MultidimensionalCounter;

    # getter for: Lorg/apache/commons/math/util/MultidimensionalCounter;->dimension:I
    invoke-static {v1}, Lorg/apache/commons/math/util/MultidimensionalCounter;->access$000(Lorg/apache/commons/math/util/MultidimensionalCounter;)I

    move-result v1

    if-ge v0, v1, :cond_1d

    .line 93
    iget-object v1, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->counter:[I

    aget v1, v1, v0

    iget-object v2, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->this$0:Lorg/apache/commons/math/util/MultidimensionalCounter;

    # getter for: Lorg/apache/commons/math/util/MultidimensionalCounter;->size:[I
    invoke-static {v2}, Lorg/apache/commons/math/util/MultidimensionalCounter;->access$200(Lorg/apache/commons/math/util/MultidimensionalCounter;)[I

    move-result-object v2

    aget v2, v2, v0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-eq v1, v2, :cond_1a

    .line 94
    return v3

    .line 92
    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1d
    nop

    .line 97
    .end local v0    # "i":I
    const/4 v0, 0x0

    return v0
.end method

.method public next()Ljava/lang/Integer;
    .registers 4

    .line 105
    iget-object v0, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->this$0:Lorg/apache/commons/math/util/MultidimensionalCounter;

    # getter for: Lorg/apache/commons/math/util/MultidimensionalCounter;->last:I
    invoke-static {v0}, Lorg/apache/commons/math/util/MultidimensionalCounter;->access$100(Lorg/apache/commons/math/util/MultidimensionalCounter;)I

    move-result v0

    .local v0, "i":I
    :goto_6
    if-ltz v0, :cond_29

    .line 106
    iget-object v1, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->counter:[I

    aget v1, v1, v0

    iget-object v2, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->this$0:Lorg/apache/commons/math/util/MultidimensionalCounter;

    # getter for: Lorg/apache/commons/math/util/MultidimensionalCounter;->size:[I
    invoke-static {v2}, Lorg/apache/commons/math/util/MultidimensionalCounter;->access$200(Lorg/apache/commons/math/util/MultidimensionalCounter;)[I

    move-result-object v2

    aget v2, v2, v0

    add-int/lit8 v2, v2, -0x1

    if-ne v1, v2, :cond_20

    .line 107
    iget-object v1, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->counter:[I

    const/4 v2, 0x0

    aput v2, v1, v0

    .line 105
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    .line 109
    :cond_20
    iget-object v1, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->counter:[I

    aget v2, v1, v0

    add-int/lit8 v2, v2, 0x1

    aput v2, v1, v0

    .line 110
    nop

    .line 114
    .end local v0    # "i":I
    :cond_29
    iget v0, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->count:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 70
    invoke-virtual {p0}, Lorg/apache/commons/math/util/MultidimensionalCounter$Iterator;->next()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .registers 2

    .line 153
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
