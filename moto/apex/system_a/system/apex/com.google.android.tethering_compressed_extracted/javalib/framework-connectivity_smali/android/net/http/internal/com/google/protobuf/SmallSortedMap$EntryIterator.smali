.class Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;
.super Ljava/lang/Object;
.source "SmallSortedMap.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EntryIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field private blacklist lazyOverflowIterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation
.end field

.field private blacklist nextCalledBeforeRemove:Z

.field private blacklist pos:I

.field final synthetic blacklist this$0:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;


# direct methods
.method private constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 519
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TK;TV;>.EntryIterator;"
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->this$0:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 521
    const/4 p1, -0x1

    iput p1, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->pos:I

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;Landroid/net/http/internal/com/google/protobuf/SmallSortedMap-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;-><init>(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)V

    return-void
.end method

.method private blacklist getOverflowIterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    .line 565
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TK;TV;>.EntryIterator;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->lazyOverflowIterator:Ljava/util/Iterator;

    if-nez v0, :cond_14

    .line 566
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->this$0:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->-$$Nest$fgetoverflowEntries(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->lazyOverflowIterator:Ljava/util/Iterator;

    .line 568
    :cond_14
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->lazyOverflowIterator:Ljava/util/Iterator;

    return-object v0
.end method


# virtual methods
.method public whitelist test-api hasNext()Z
    .registers 4

    .line 527
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TK;TV;>.EntryIterator;"
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->pos:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->this$0:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->-$$Nest$fgetentriesSize(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)I

    move-result v2

    if-lt v0, v2, :cond_25

    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->this$0:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->-$$Nest$fgetoverflowEntries(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)Ljava/util/Map;

    move-result-object v0

    .line 528
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_23

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->getOverflowIterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_23

    goto :goto_25

    :cond_23
    const/4 v1, 0x0

    goto :goto_26

    :cond_25
    :goto_25
    nop

    .line 527
    :goto_26
    return v1
.end method

.method public bridge synthetic whitelist test-api next()Ljava/lang/Object;
    .registers 2

    .line 519
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TK;TV;>.EntryIterator;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->next()Ljava/util/Map$Entry;

    move-result-object v0

    return-object v0
.end method

.method public blacklist next()Ljava/util/Map$Entry;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;"
        }
    .end annotation

    .line 533
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TK;TV;>.EntryIterator;"
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->nextCalledBeforeRemove:Z

    .line 536
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->pos:I

    add-int/2addr v1, v0

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->pos:I

    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->this$0:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->-$$Nest$fgetentriesSize(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)I

    move-result v0

    if-ge v1, v0, :cond_1d

    .line 538
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->this$0:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->-$$Nest$fgetentries(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)[Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->pos:I

    aget-object v0, v0, v1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$Entry;

    .line 539
    .local v0, "e":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$Entry;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TK;TV;>.Entry;"
    return-object v0

    .line 541
    .end local v0    # "e":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$Entry;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TK;TV;>.Entry;"
    :cond_1d
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->getOverflowIterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    return-object v0
.end method

.method public whitelist test-api remove()V
    .registers 4

    .line 546
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;, "Landroid/net/http/internal/com/google/protobuf/SmallSortedMap<TK;TV;>.EntryIterator;"
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->nextCalledBeforeRemove:Z

    if-eqz v0, :cond_2a

    .line 549
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->nextCalledBeforeRemove:Z

    .line 550
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->this$0:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->-$$Nest$mcheckMutable(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)V

    .line 552
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->pos:I

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->this$0:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->-$$Nest$fgetentriesSize(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;)I

    move-result v1

    if-ge v0, v1, :cond_22

    .line 553
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->this$0:Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->pos:I

    add-int/lit8 v2, v1, -0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->pos:I

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;->-$$Nest$mremoveArrayEntryAt(Landroid/net/http/internal/com/google/protobuf/SmallSortedMap;I)Ljava/lang/Object;

    goto :goto_29

    .line 555
    :cond_22
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/SmallSortedMap$EntryIterator;->getOverflowIterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 557
    :goto_29
    return-void

    .line 547
    :cond_2a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "remove() was called before next()"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
