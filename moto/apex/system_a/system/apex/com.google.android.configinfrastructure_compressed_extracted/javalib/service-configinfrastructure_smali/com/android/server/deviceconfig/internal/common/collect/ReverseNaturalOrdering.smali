.class final Lcom/android/server/deviceconfig/internal/common/collect/ReverseNaturalOrdering;
.super Lcom/android/server/deviceconfig/internal/common/collect/Ordering;
.source "ReverseNaturalOrdering.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/server/deviceconfig/internal/common/collect/Ordering;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field static final INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/ReverseNaturalOrdering;

.field private static final serialVersionUID:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 30
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ReverseNaturalOrdering;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/common/collect/ReverseNaturalOrdering;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/ReverseNaturalOrdering;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/ReverseNaturalOrdering;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 99
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;-><init>()V

    return-void
.end method

.method private readResolve()Ljava/lang/Object;
    .registers 1

    .line 91
    sget-object p0, Lcom/android/server/deviceconfig/internal/common/collect/ReverseNaturalOrdering;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/ReverseNaturalOrdering;

    return-object p0
.end method


# virtual methods
.method public compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I
    .registers 3

    .line 34
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-ne p1, p2, :cond_7

    const/4 p0, 0x0

    return p0

    .line 39
    :cond_7
    invoke-interface {p2, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 26
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Ljava/lang/Comparable;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ReverseNaturalOrdering;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public reverse()Lcom/android/server/deviceconfig/internal/common/collect/Ordering;
    .registers 1

    .line 44
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;->natural()Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 96
    const-string p0, "Ordering.natural().reverse()"

    return-object p0
.end method
