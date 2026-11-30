.class Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedSet$SerializedForm;
.super Ljava/lang/Object;
.source "ImmutableSortedSet.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J


# instance fields
.field final comparator:Ljava/util/Comparator;

.field final elements:[Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/util/Comparator;[Ljava/lang/Object;)V
    .registers 3

    .line 772
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 773
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedSet$SerializedForm;->comparator:Ljava/util/Comparator;

    .line 774
    iput-object p2, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedSet$SerializedForm;->elements:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method readResolve()Ljava/lang/Object;
    .registers 3

    .line 779
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedSet$Builder;

    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedSet$SerializedForm;->comparator:Ljava/util/Comparator;

    invoke-direct {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedSet$Builder;-><init>(Ljava/util/Comparator;)V

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedSet$SerializedForm;->elements:[Ljava/lang/Object;

    invoke-virtual {v0, p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedSet$Builder;->add([Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedSet$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedSet$Builder;->build()Lcom/android/x/ranging/com/google/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method
