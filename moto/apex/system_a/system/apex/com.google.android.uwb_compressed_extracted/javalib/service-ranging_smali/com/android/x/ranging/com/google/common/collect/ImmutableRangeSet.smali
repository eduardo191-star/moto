.class public final Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;
.super Lcom/android/x/ranging/com/google/common/collect/AbstractRangeSet;
.source "ImmutableRangeSet.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final ALL:Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;

.field private static final EMPTY:Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;


# instance fields
.field private final transient ranges:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 57
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;

    .line 58
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->of()Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;-><init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableList;)V

    sput-object v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;->EMPTY:Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;

    .line 60
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;

    .line 61
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/Range;->all()Lcom/android/x/ranging/com/google/common/collect/Range;

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;-><init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableList;)V

    sput-object v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;->ALL:Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;

    return-void
.end method

.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableList;)V
    .registers 2

    .line 150
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/collect/AbstractRangeSet;-><init>()V

    .line 151
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;->ranges:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    return-void
.end method

.method static all()Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;
    .registers 1

    .line 105
    sget-object v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;->ALL:Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;

    return-object v0
.end method

.method public static builder()Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;
    .registers 1

    .line 751
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;

    invoke-direct {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$Builder;-><init>()V

    return-object v0
.end method

.method public static of()Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;
    .registers 1

    .line 84
    sget-object v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;->EMPTY:Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;

    return-object v0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/InvalidObjectException;
        }
    .end annotation

    .line 876
    new-instance p0, Ljava/io/InvalidObjectException;

    const-string p1, "Use SerializedForm"

    invoke-direct {p0, p1}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public asRanges()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 3

    .line 305
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;->ranges:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 306
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0

    .line 308
    :cond_d
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/RegularImmutableSortedSet;

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;->ranges:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/Range;->rangeLexOrdering()Lcom/android/x/ranging/com/google/common/collect/Ordering;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/x/ranging/com/google/common/collect/RegularImmutableSortedSet;-><init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableList;Ljava/util/Comparator;)V

    return-object v0
.end method

.method public bridge synthetic asRanges()Ljava/util/Set;
    .registers 1

    .line 51
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;->asRanges()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic equals(Ljava/lang/Object;)Z
    .registers 2

    .line 51
    invoke-super {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/AbstractRangeSet;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 2

    .line 871
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$SerializedForm;

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet;->ranges:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-direct {v0, p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableRangeSet$SerializedForm;-><init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableList;)V

    return-object v0
.end method
