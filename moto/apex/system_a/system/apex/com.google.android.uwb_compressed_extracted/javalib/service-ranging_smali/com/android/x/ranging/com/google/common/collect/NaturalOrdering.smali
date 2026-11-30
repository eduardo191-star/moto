.class final Lcom/android/x/ranging/com/google/common/collect/NaturalOrdering;
.super Lcom/android/x/ranging/com/google/common/collect/Ordering;
.source "NaturalOrdering.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field static final INSTANCE:Lcom/android/x/ranging/com/google/common/collect/NaturalOrdering;

.field private static final serialVersionUID:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 32
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/NaturalOrdering;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/common/collect/NaturalOrdering;-><init>()V

    sput-object v0, Lcom/android/x/ranging/com/google/common/collect/NaturalOrdering;->INSTANCE:Lcom/android/x/ranging/com/google/common/collect/NaturalOrdering;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 78
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/collect/Ordering;-><init>()V

    return-void
.end method

.method private readResolve()Ljava/lang/Object;
    .registers 1

    .line 70
    sget-object p0, Lcom/android/x/ranging/com/google/common/collect/NaturalOrdering;->INSTANCE:Lcom/android/x/ranging/com/google/common/collect/NaturalOrdering;

    return-object p0
.end method


# virtual methods
.method public compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I
    .registers 3

    .line 40
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    invoke-static {p2}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    invoke-interface {p1, p2}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 28
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Ljava/lang/Comparable;

    invoke-virtual {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/collect/NaturalOrdering;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method

.method public reverse()Lcom/android/x/ranging/com/google/common/collect/Ordering;
    .registers 1

    .line 65
    sget-object p0, Lcom/android/x/ranging/com/google/common/collect/ReverseNaturalOrdering;->INSTANCE:Lcom/android/x/ranging/com/google/common/collect/ReverseNaturalOrdering;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 75
    const-string p0, "Ordering.natural()"

    return-object p0
.end method
