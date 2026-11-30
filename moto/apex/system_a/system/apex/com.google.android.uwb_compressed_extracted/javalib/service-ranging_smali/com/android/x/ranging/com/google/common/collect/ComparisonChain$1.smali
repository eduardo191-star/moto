.class Lcom/android/x/ranging/com/google/common/collect/ComparisonChain$1;
.super Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;
.source "ComparisonChain.java"


# direct methods
.method constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 67
    invoke-direct {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;-><init>(Lcom/android/x/ranging/com/google/common/collect/ComparisonChain$1;)V

    return-void
.end method


# virtual methods
.method classify(I)Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;
    .registers 2

    if-gez p1, :cond_7

    .line 111
    # getter for: Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->LESS:Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->access$100()Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

    move-result-object p0

    return-object p0

    :cond_7
    if-lez p1, :cond_e

    # getter for: Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->GREATER:Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->access$200()Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

    move-result-object p0

    return-object p0

    :cond_e
    # getter for: Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->ACTIVE:Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;->access$300()Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

    move-result-object p0

    return-object p0
.end method

.method public compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;
    .registers 3

    .line 71
    invoke-interface {p1, p2}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain$1;->classify(I)Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;

    move-result-object p0

    return-object p0
.end method

.method public result()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method
