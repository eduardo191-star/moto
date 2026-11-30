.class Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;
.super Ljava/lang/Object;
.source "LinkedHashMultimap.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field expectedModCount:I

.field nextEntry:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

.field final synthetic this$1:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;

.field toRemove:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;


# direct methods
.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;)V
    .registers 3

    .line 409
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->this$1:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 410
    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;->firstEntry:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;->access$000(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;)Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->nextEntry:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

    .line 412
    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;->modCount:I
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;->access$100(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;)I

    move-result p1

    iput p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->expectedModCount:I

    return-void
.end method

.method private checkForComodification()V
    .registers 2

    .line 415
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->this$1:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;->modCount:I
    invoke-static {v0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;->access$100(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;)I

    move-result v0

    iget p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->expectedModCount:I

    if-ne v0, p0, :cond_b

    return-void

    .line 416
    :cond_b
    new-instance p0, Ljava/util/ConcurrentModificationException;

    invoke-direct {p0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw p0
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 422
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->checkForComodification()V

    .line 423
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->nextEntry:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->this$1:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;

    if-eq v0, p0, :cond_b

    const/4 p0, 0x1

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .registers 3

    .line 429
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 432
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->nextEntry:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

    check-cast v0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;

    .line 433
    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableEntry;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 434
    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->toRemove:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;

    .line 435
    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->getSuccessorInValueSet()Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->nextEntry:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

    return-object v1

    .line 430
    :cond_17
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public remove()V
    .registers 3

    .line 441
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->checkForComodification()V

    .line 442
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->toRemove:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    const-string v1, "no calls to next() since the last call to remove()"

    invoke-static {v0, v1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 443
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->this$1:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;

    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->toRemove:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;

    invoke-virtual {v1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableEntry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;->remove(Ljava/lang/Object;)Z

    .line 444
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->this$1:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;->modCount:I
    invoke-static {v0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;->access$100(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;)I

    move-result v0

    iput v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->expectedModCount:I

    const/4 v0, 0x0

    .line 445
    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet$1;->toRemove:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;

    return-void
.end method
