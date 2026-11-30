.class final Lcom/android/server/deviceconfig/internal/common/collect/ComparatorOrdering;
.super Lcom/android/server/deviceconfig/internal/common/collect/Ordering;
.source "ComparatorOrdering.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/server/deviceconfig/internal/common/collect/Ordering;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J


# instance fields
.field final comparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/Comparator;)V
    .registers 2

    .line 34
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;-><init>()V

    .line 35
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Comparator;

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ComparatorOrdering;->comparator:Ljava/util/Comparator;

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 40
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ComparatorOrdering;->comparator:Ljava/util/Comparator;

    invoke-interface {p0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p1, p0, :cond_4

    const/4 p0, 0x1

    return p0

    .line 48
    :cond_4
    instance-of v0, p1, Lcom/android/server/deviceconfig/internal/common/collect/ComparatorOrdering;

    if-eqz v0, :cond_13

    .line 49
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/ComparatorOrdering;

    .line 50
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ComparatorOrdering;->comparator:Ljava/util/Comparator;

    iget-object p1, p1, Lcom/android/server/deviceconfig/internal/common/collect/ComparatorOrdering;->comparator:Ljava/util/Comparator;

    invoke-interface {p0, p1}, Ljava/util/Comparator;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ComparatorOrdering;->comparator:Ljava/util/Comparator;

    invoke-interface {p0}, Ljava/util/Comparator;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 62
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ComparatorOrdering;->comparator:Ljava/util/Comparator;

    invoke-interface {p0}, Ljava/util/Comparator;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
