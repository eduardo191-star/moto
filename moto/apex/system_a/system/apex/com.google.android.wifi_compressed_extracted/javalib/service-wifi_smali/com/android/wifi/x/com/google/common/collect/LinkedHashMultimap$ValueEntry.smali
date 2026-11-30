.class final Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;
.super Lcom/android/wifi/x/com/google/common/collect/ImmutableEntry;
.source "LinkedHashMultimap.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueSetLink;


# instance fields
.field nextInValueBucket:Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;

.field private predecessorInMultimap:Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;

.field private predecessorInValueSet:Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueSetLink;

.field final smearedValueHash:I

.field private successorInMultimap:Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;

.field private successorInValueSet:Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueSetLink;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;)V
    .registers 5

    .line 203
    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/com/google/common/collect/ImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 204
    iput p3, p0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;->smearedValueHash:I

    .line 205
    iput-object p4, p0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;->nextInValueBucket:Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;

    return-void
.end method


# virtual methods
.method public getPredecessorInMultimap()Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;
    .registers 2

    .line 238
    iget-object p0, p0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;->predecessorInMultimap:Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;

    return-object p0
.end method

.method public getPredecessorInValueSet()Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueSetLink;
    .registers 1

    .line 219
    iget-object p0, p0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;->predecessorInValueSet:Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueSetLink;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueSetLink;

    return-object p0
.end method

.method public getSuccessorInMultimap()Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;
    .registers 2

    .line 242
    iget-object p0, p0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;->successorInMultimap:Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;

    return-object p0
.end method

.method public getSuccessorInValueSet()Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueSetLink;
    .registers 1

    .line 224
    iget-object p0, p0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;->successorInValueSet:Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueSetLink;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueSetLink;

    return-object p0
.end method

.method matchesValue(Ljava/lang/Object;I)Z
    .registers 4

    .line 214
    iget v0, p0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;->smearedValueHash:I

    if-ne v0, p2, :cond_10

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/common/collect/ImmutableEntry;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/android/wifi/x/com/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public setPredecessorInMultimap(Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;)V
    .registers 2

    .line 250
    iput-object p1, p0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;->predecessorInMultimap:Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;

    return-void
.end method

.method public setPredecessorInValueSet(Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueSetLink;)V
    .registers 2

    .line 229
    iput-object p1, p0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;->predecessorInValueSet:Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueSetLink;

    return-void
.end method

.method public setSuccessorInMultimap(Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;)V
    .registers 2

    .line 246
    iput-object p1, p0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;->successorInMultimap:Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;

    return-void
.end method

.method public setSuccessorInValueSet(Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueSetLink;)V
    .registers 2

    .line 234
    iput-object p1, p0, Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueEntry;->successorInValueSet:Lcom/android/wifi/x/com/google/common/collect/LinkedHashMultimap$ValueSetLink;

    return-void
.end method
