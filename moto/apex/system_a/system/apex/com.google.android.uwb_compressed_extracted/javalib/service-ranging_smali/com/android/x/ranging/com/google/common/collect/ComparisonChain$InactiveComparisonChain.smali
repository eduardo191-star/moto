.class final Lcom/android/x/ranging/com/google/common/collect/ComparisonChain$InactiveComparisonChain;
.super Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;
.source "ComparisonChain.java"


# instance fields
.field final result:I


# direct methods
.method constructor <init>(I)V
    .registers 3

    const/4 v0, 0x0

    .line 127
    invoke-direct {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;-><init>(Lcom/android/x/ranging/com/google/common/collect/ComparisonChain$1;)V

    .line 128
    iput p1, p0, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain$InactiveComparisonChain;->result:I

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Comparable;Ljava/lang/Comparable;)Lcom/android/x/ranging/com/google/common/collect/ComparisonChain;
    .registers 3

    .line 0
    return-object p0
.end method

.method public result()I
    .registers 1

    .line 174
    iget p0, p0, Lcom/android/x/ranging/com/google/common/collect/ComparisonChain$InactiveComparisonChain;->result:I

    return p0
.end method
