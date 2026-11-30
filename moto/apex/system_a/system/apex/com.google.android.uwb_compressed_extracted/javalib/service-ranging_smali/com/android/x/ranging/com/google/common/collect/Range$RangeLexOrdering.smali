.class Lcom/android/x/ranging/com/google/common/collect/Range$RangeLexOrdering;
.super Lcom/android/x/ranging/com/google/common/collect/Ordering;
.source "Range.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field static final INSTANCE:Lcom/android/x/ranging/com/google/common/collect/Ordering;

.field private static final serialVersionUID:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 707
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/Range$RangeLexOrdering;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/common/collect/Range$RangeLexOrdering;-><init>()V

    sput-object v0, Lcom/android/x/ranging/com/google/common/collect/Range$RangeLexOrdering;->INSTANCE:Lcom/android/x/ranging/com/google/common/collect/Ordering;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 706
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/collect/Ordering;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/android/x/ranging/com/google/common/collect/Range;Lcom/android/x/ranging/com/google/common/collect/Range;)I
    .registers 5

    .line 711
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->start()Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

    move-result-object p0

    iget-object v0, p1, Lcom/android/x/ranging/com/google/common/collect/Range;->lowerBound:Lcom/android/x/ranging/com/google/common/collect/Cut;

    iget-object v1, p2, Lcom/android/x/ranging/com/google/common/collect/Range;->lowerBound:Lcom/android/x/ranging/com/google/common/collect/Cut;

    .line 712
    invoke-virtual {p0, v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

    move-result-object p0

    iget-object p1, p1, Lcom/android/x/ranging/com/google/common/collect/Range;->upperBound:Lcom/android/x/ranging/com/google/common/collect/Cut;

    iget-object p2, p2, Lcom/android/x/ranging/com/google/common/collect/Range;->upperBound:Lcom/android/x/ranging/com/google/common/collect/Cut;

    .line 713
    invoke-virtual {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

    move-result-object p0

    .line 714
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->result()I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 706
    check-cast p1, Lcom/android/x/ranging/com/google/common/collect/Range;

    check-cast p2, Lcom/android/x/ranging/com/google/common/collect/Range;

    invoke-virtual {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/collect/Range$RangeLexOrdering;->compare(Lcom/android/x/ranging/com/google/common/collect/Range;Lcom/android/x/ranging/com/google/common/collect/Range;)I

    move-result p0

    return p0
.end method
