.class final Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;
.super Lcom/android/server/deviceconfig/internal/common/collect/ImmutableEntry;
.source "LinkedHashMultimap.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ValueEntry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/server/deviceconfig/internal/common/collect/ImmutableEntry<",
        "TK;TV;>;",
        "Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;"
    }
.end annotation


# instance fields
.field nextInValueBucket:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field private predecessorInMultimap:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field private predecessorInValueSet:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;"
        }
    .end annotation
.end field

.field final smearedValueHash:I

.field private successorInMultimap:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field private successorInValueSet:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;)V
    .registers 5

    .line 203
    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 204
    iput p3, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->smearedValueHash:I

    .line 205
    iput-object p4, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->nextInValueBucket:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;

    return-void
.end method


# virtual methods
.method public getPredecessorInMultimap()Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;
    .registers 2

    .line 238
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->predecessorInMultimap:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;

    return-object p0
.end method

.method public getPredecessorInValueSet()Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;
    .registers 1

    .line 219
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->predecessorInValueSet:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

    return-object p0
.end method

.method public getSuccessorInMultimap()Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;
    .registers 2

    .line 242
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->successorInMultimap:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;

    return-object p0
.end method

.method public getSuccessorInValueSet()Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;
    .registers 1

    .line 224
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->successorInValueSet:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

    return-object p0
.end method

.method matchesValue(Ljava/lang/Object;I)Z
    .registers 4

    .line 214
    iget v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->smearedValueHash:I

    if-ne v0, p2, :cond_10

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableEntry;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public setPredecessorInMultimap(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;)V
    .registers 2

    .line 250
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->predecessorInMultimap:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;

    return-void
.end method

.method public setPredecessorInValueSet(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;)V
    .registers 2

    .line 229
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->predecessorInValueSet:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

    return-void
.end method

.method public setSuccessorInMultimap(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;)V
    .registers 2

    .line 246
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->successorInMultimap:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;

    return-void
.end method

.method public setSuccessorInValueSet(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;)V
    .registers 2

    .line 234
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->successorInValueSet:Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

    return-void
.end method
