.class public final Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;
.super Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;
.source "ImmutableSortedMap.java"

# interfaces
.implements Ljava/util/NavigableMap;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$Builder;,
        Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$SerializedForm;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap<",
        "TK;TV;>;",
        "Ljava/util/NavigableMap<",
        "TK;TV;>;"
    }
.end annotation


# static fields
.field private static final NATURAL_EMPTY_MAP:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

.field private static final NATURAL_ORDER:Ljava/util/Comparator;

.field private static final serialVersionUID:J


# instance fields
.field private transient descendingMap:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

.field private final transient keySet:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

.field private final transient valueList:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 116
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;->natural()Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->NATURAL_ORDER:Ljava/util/Comparator;

    .line 118
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    .line 120
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;->natural()Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->emptySet(Ljava/util/Comparator;)Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    move-result-object v1

    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->of()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->NATURAL_EMPTY_MAP:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    return-void
.end method

.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;)V
    .registers 4

    const/4 v0, 0x0

    .line 812
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;)V
    .registers 4

    .line 818
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;-><init>()V

    .line 819
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    .line 820
    iput-object p2, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->valueList:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    .line 821
    iput-object p3, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->descendingMap:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    return-void
.end method

.method static synthetic access$000(Ljava/util/Comparator;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;
    .registers 3

    .line 65
    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->of(Ljava/util/Comparator;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;)Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->valueList:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    return-object p0
.end method

.method static emptyMap(Ljava/util/Comparator;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;
    .registers 3

    .line 123
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;->natural()Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 124
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->of()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0

    .line 126
    :cond_f
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    .line 127
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->emptySet(Ljava/util/Comparator;)Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    move-result-object p0

    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->of()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;)V

    return-object v0
.end method

.method private getSubMap(II)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;
    .registers 5

    if-nez p1, :cond_9

    .line 948
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->size()I

    move-result v0

    if-ne p2, v0, :cond_9

    return-object p0

    :cond_9
    if-ne p1, p2, :cond_14

    .line 951
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->comparator()Ljava/util/Comparator;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->emptyMap(Ljava/util/Comparator;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0

    .line 953
    :cond_14
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    .line 954
    invoke-virtual {v1, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->getSubSet(II)Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->valueList:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->subList(II)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;)V

    return-object v0
.end method

.method public static of()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;
    .registers 1

    .line 140
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->NATURAL_EMPTY_MAP:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    return-object v0
.end method

.method private static of(Ljava/util/Comparator;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;
    .registers 5

    .line 150
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    new-instance v1, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    .line 151
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p1

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Comparator;

    invoke-direct {v1, p1, p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;Ljava/util/Comparator;)V

    .line 152
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;)V

    return-object v0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/InvalidObjectException;
        }
    .end annotation

    .line 1208
    new-instance p0, Ljava/io/InvalidObjectException;

    const-string p1, "Use SerializedForm"

    invoke-direct {p0, p1}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public ceilingEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;
    .registers 3

    const/4 v0, 0x1

    .line 1086
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->tailMap(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->firstEntry()Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public ceilingKey(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1092
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->ceilingEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps;->keyOrNull(Ljava/util/Map$Entry;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public comparator()Ljava/util/Comparator;
    .registers 1

    .line 934
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->comparator()Ljava/util/Comparator;

    move-result-object p0

    return-object p0
.end method

.method createEntrySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;
    .registers 2

    .line 899
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;->of()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0

    :cond_b
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$1EntrySet;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;)V

    return-object v0
.end method

.method createKeySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;
    .registers 2

    .line 910
    new-instance p0, Ljava/lang/AssertionError;

    const-string v0, "should never be called"

    invoke-direct {p0, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method createValues()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection;
    .registers 2

    .line 924
    new-instance p0, Ljava/lang/AssertionError;

    const-string v0, "should never be called"

    invoke-direct {p0, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public descendingKeySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 1

    .line 1175
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->descendingSet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic descendingKeySet()Ljava/util/NavigableSet;
    .registers 1

    .line 63
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->descendingKeySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public descendingMap()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;
    .registers 4

    .line 1156
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->descendingMap:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    if-nez v0, :cond_2e

    .line 1158
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 1159
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->comparator()Ljava/util/Comparator;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;->from(Ljava/util/Comparator;)Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;->reverse()Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->emptyMap(Ljava/util/Comparator;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0

    .line 1161
    :cond_1b
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    .line 1162
    invoke-virtual {v1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->descendingSet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object v1

    check-cast v1, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    iget-object v2, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->valueList:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {v2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->reverse()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object v2

    invoke-direct {v0, v1, v2, p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;)V

    :cond_2e
    return-object v0
.end method

.method public bridge synthetic descendingMap()Ljava/util/NavigableMap;
    .registers 1

    .line 63
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->descendingMap()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0
.end method

.method public entrySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;
    .registers 1

    .line 844
    invoke-super {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;->entrySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic entrySet()Ljava/util/Set;
    .registers 1

    .line 63
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->entrySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public firstEntry()Ljava/util/Map$Entry;
    .registers 2

    .line 1110
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->entrySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;->asList()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map$Entry;

    return-object p0
.end method

.method public firstKey()Ljava/lang/Object;
    .registers 1

    .line 939
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->first()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public floorEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;
    .registers 3

    const/4 v0, 0x1

    .line 1074
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->headMap(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->lastEntry()Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public floorKey(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1080
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->floorEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps;->keyOrNull(Ljava/util/Map$Entry;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 832
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    invoke-virtual {v0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_b

    const/4 p0, 0x0

    return-object p0

    .line 833
    :cond_b
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->valueList:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public headMap(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;
    .registers 3

    const/4 v0, 0x0

    .line 969
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->headMap(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0
.end method

.method public headMap(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;
    .registers 4

    .line 985
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->headIndex(Ljava/lang/Object;Z)I

    move-result p1

    const/4 p2, 0x0

    invoke-direct {p0, p2, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->getSubMap(II)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic headMap(Ljava/lang/Object;Z)Ljava/util/NavigableMap;
    .registers 3

    .line 63
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->headMap(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic headMap(Ljava/lang/Object;)Ljava/util/SortedMap;
    .registers 2

    .line 63
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->headMap(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0
.end method

.method public higherEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;
    .registers 3

    const/4 v0, 0x0

    .line 1098
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->tailMap(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->firstEntry()Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public higherKey(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1104
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->higherEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps;->keyOrNull(Ljava/util/Map$Entry;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic keySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;
    .registers 1

    .line 63
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public keySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 1

    .line 905
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    return-object p0
.end method

.method public bridge synthetic keySet()Ljava/util/Set;
    .registers 1

    .line 63
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public lastEntry()Ljava/util/Map$Entry;
    .registers 2

    .line 1116
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->entrySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;->asList()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map$Entry;

    return-object p0
.end method

.method public lastKey()Ljava/lang/Object;
    .registers 1

    .line 944
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->last()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public lowerEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;
    .registers 3

    const/4 v0, 0x0

    .line 1062
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->headMap(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->lastEntry()Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public lowerKey(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1068
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->lowerEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps;->keyOrNull(Ljava/util/Map$Entry;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public navigableKeySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 1

    .line 1170
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    return-object p0
.end method

.method public bridge synthetic navigableKeySet()Ljava/util/NavigableSet;
    .registers 1

    .line 63
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->navigableKeySet()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object p0

    return-object p0
.end method

.method public final pollFirstEntry()Ljava/util/Map$Entry;
    .registers 1

    .line 1131
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final pollLastEntry()Ljava/util/Map$Entry;
    .registers 1

    .line 1146
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public size()I
    .registers 1

    .line 826
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->valueList:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result p0

    return p0
.end method

.method public subMap(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1000
    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->subMap(Ljava/lang/Object;ZLjava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0
.end method

.method public subMap(Ljava/lang/Object;ZLjava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;
    .registers 7

    .line 1019
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1020
    invoke-static {p3}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1022
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->comparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {v0, p1, p3}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    if-gtz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    const-string v1, "expected fromKey <= toKey but %s > %s"

    .line 1021
    invoke-static {v0, v1, p1, p3}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkArgument(ZLjava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1026
    invoke-virtual {p0, p3, p4}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->headMap(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->tailMap(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic subMap(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableMap;
    .registers 5

    .line 63
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->subMap(Ljava/lang/Object;ZLjava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic subMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedMap;
    .registers 3

    .line 63
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->subMap(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0
.end method

.method public tailMap(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;
    .registers 3

    const/4 v0, 0x1

    .line 1040
    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->tailMap(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0
.end method

.method public tailMap(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;
    .registers 4

    .line 1056
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->keySet:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;

    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableSortedSet;->tailIndex(Ljava/lang/Object;Z)I

    move-result p1

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->size()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->getSubMap(II)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic tailMap(Ljava/lang/Object;Z)Ljava/util/NavigableMap;
    .registers 3

    .line 63
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->tailMap(Ljava/lang/Object;Z)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic tailMap(Ljava/lang/Object;)Ljava/util/SortedMap;
    .registers 2

    .line 63
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->tailMap(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;

    move-result-object p0

    return-object p0
.end method

.method public values()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection;
    .registers 1

    .line 919
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->valueList:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    return-object p0
.end method

.method public bridge synthetic values()Ljava/util/Collection;
    .registers 1

    .line 63
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->values()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection;

    move-result-object p0

    return-object p0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 2

    .line 1203
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$SerializedForm;

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$SerializedForm;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;)V

    return-object v0
.end method
