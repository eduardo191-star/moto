.class Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;
.super Lcom/android/server/nearby/com/google/common/collect/ImmutableList;
.source "ImmutableList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/com/google/common/collect/ImmutableList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ReverseImmutableList"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/server/nearby/com/google/common/collect/ImmutableList<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final transient forwardList:Lcom/android/server/nearby/com/google/common/collect/ImmutableList;


# direct methods
.method constructor <init>(Lcom/android/server/nearby/com/google/common/collect/ImmutableList;)V
    .registers 2

    .line 611
    invoke-direct {p0}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList;-><init>()V

    .line 612
    iput-object p1, p0, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->forwardList:Lcom/android/server/nearby/com/google/common/collect/ImmutableList;

    return-void
.end method

.method private reverseIndex(I)I
    .registers 2

    .line 616
    invoke-virtual {p0}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    sub-int/2addr p0, p1

    return p0
.end method

.method private reversePosition(I)I
    .registers 2

    .line 620
    invoke-virtual {p0}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->size()I

    move-result p0

    sub-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method public contains(Ljava/lang/Object;)Z
    .registers 2

    .line 630
    iget-object p0, p0, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->forwardList:Lcom/android/server/nearby/com/google/common/collect/ImmutableList;

    invoke-virtual {p0, p1}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public get(I)Ljava/lang/Object;
    .registers 3

    .line 653
    invoke-virtual {p0}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->size()I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/server/nearby/com/google/common/base/Preconditions;->checkElementIndex(II)I

    .line 654
    iget-object v0, p0, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->forwardList:Lcom/android/server/nearby/com/google/common/collect/ImmutableList;

    invoke-direct {p0, p1}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->reverseIndex(I)I

    move-result p0

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .registers 3

    .line 635
    iget-object v0, p0, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->forwardList:Lcom/android/server/nearby/com/google/common/collect/ImmutableList;

    invoke-virtual {v0, p1}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList;->lastIndexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_d

    .line 636
    invoke-direct {p0, p1}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->reverseIndex(I)I

    move-result p0

    return p0

    :cond_d
    const/4 p0, -0x1

    return p0
.end method

.method isPartialView()Z
    .registers 1

    .line 664
    iget-object p0, p0, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->forwardList:Lcom/android/server/nearby/com/google/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/android/server/nearby/com/google/common/collect/ImmutableCollection;->isPartialView()Z

    move-result p0

    return p0
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .registers 3

    .line 641
    iget-object v0, p0, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->forwardList:Lcom/android/server/nearby/com/google/common/collect/ImmutableList;

    invoke-virtual {v0, p1}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_d

    .line 642
    invoke-direct {p0, p1}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->reverseIndex(I)I

    move-result p0

    return p0

    :cond_d
    const/4 p0, -0x1

    return p0
.end method

.method public reverse()Lcom/android/server/nearby/com/google/common/collect/ImmutableList;
    .registers 1

    .line 625
    iget-object p0, p0, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->forwardList:Lcom/android/server/nearby/com/google/common/collect/ImmutableList;

    return-object p0
.end method

.method public size()I
    .registers 1

    .line 659
    iget-object p0, p0, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->forwardList:Lcom/android/server/nearby/com/google/common/collect/ImmutableList;

    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result p0

    return p0
.end method

.method public subList(II)Lcom/android/server/nearby/com/google/common/collect/ImmutableList;
    .registers 4

    .line 647
    invoke-virtual {p0}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->size()I

    move-result v0

    invoke-static {p1, p2, v0}, Lcom/android/server/nearby/com/google/common/base/Preconditions;->checkPositionIndexes(III)V

    .line 648
    iget-object v0, p0, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->forwardList:Lcom/android/server/nearby/com/google/common/collect/ImmutableList;

    invoke-direct {p0, p2}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->reversePosition(I)I

    move-result p2

    invoke-direct {p0, p1}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->reversePosition(I)I

    move-result p0

    invoke-virtual {v0, p2, p0}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList;->subList(II)Lcom/android/server/nearby/com/google/common/collect/ImmutableList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList;->reverse()Lcom/android/server/nearby/com/google/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic subList(II)Ljava/util/List;
    .registers 3

    .line 608
    invoke-virtual {p0, p1, p2}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList$ReverseImmutableList;->subList(II)Lcom/android/server/nearby/com/google/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 1

    .line 673
    invoke-super {p0}, Lcom/android/server/nearby/com/google/common/collect/ImmutableList;->writeReplace()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
