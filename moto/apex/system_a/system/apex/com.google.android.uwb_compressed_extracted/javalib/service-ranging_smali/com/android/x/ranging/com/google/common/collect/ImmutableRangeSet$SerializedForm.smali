.class final Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$SerializedForm;
.super Ljava/lang/Object;
.source "ImmutableRangeSet.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private final ranges:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableList;)V
    .registers 2

    .line 854
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 855
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$SerializedForm;->ranges:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    return-void
.end method


# virtual methods
.method readResolve()Ljava/lang/Object;
    .registers 3

    .line 859
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$SerializedForm;->ranges:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 860
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;->of()Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;

    move-result-object p0

    return-object p0

    .line 861
    :cond_d
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$SerializedForm;->ranges:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/Range;->all()Lcom/android/x/ranging/com/google/common/collect/Range;

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 862
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;->all()Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;

    move-result-object p0

    return-object p0

    .line 864
    :cond_22
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$SerializedForm;->ranges:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-direct {v0, p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;-><init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableList;)V

    return-object v0
.end method
