.class public abstract Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;
.super Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;
.source "ImmutableBiMap.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/collect/BiMap;


# static fields
.field private static final serialVersionUID:J = 0xdecafL


# direct methods
.method constructor <init>()V
    .registers 1

    .line 549
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;-><init>()V

    return-void
.end method

.method public static copyOf(Ljava/lang/Iterable;)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;
    .registers 3

    .line 543
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_c

    .line 544
    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    goto :goto_d

    :cond_c
    const/4 v0, 0x4

    .line 546
    :goto_d
    new-instance v1, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;

    invoke-direct {v1, v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;-><init>(I)V

    invoke-virtual {v1, p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;->putAll(Ljava/lang/Iterable;)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$Builder;->build()Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    move-result-object p0

    return-object p0
.end method

.method public static copyOf(Ljava/util/Map;)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;
    .registers 3

    .line 519
    instance-of v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    if-eqz v0, :cond_e

    .line 521
    move-object v0, p0

    check-cast v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    .line 524
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->isPartialView()Z

    move-result v1

    if-nez v1, :cond_e

    return-object v0

    .line 528
    :cond_e
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;->copyOf(Ljava/lang/Iterable;)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    move-result-object p0

    return-object p0
.end method

.method public static of()Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;
    .registers 1

    .line 79
    sget-object v0, Lcom/android/x/ranging/com/google/common/collect/RegularImmutableBiMap;->EMPTY:Lcom/android/x/ranging/com/google/common/collect/RegularImmutableBiMap;

    return-object v0
.end method

.method public static of(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;
    .registers 3

    .line 84
    invoke-static {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/CollectPreconditions;->checkEntryNotNull(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 85
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/RegularImmutableBiMap;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x1

    invoke-direct {v0, p0, p1}, Lcom/android/x/ranging/com/google/common/collect/RegularImmutableBiMap;-><init>([Ljava/lang/Object;I)V

    return-object v0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/InvalidObjectException;
        }
    .end annotation

    .line 618
    new-instance p0, Ljava/io/InvalidObjectException;

    const-string p1, "Use SerializedForm"

    invoke-direct {p0, p1}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method bridge synthetic createValues()Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection;
    .registers 1

    .line 46
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;->createValues()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method final createValues()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 2

    .line 570
    new-instance p0, Ljava/lang/AssertionError;

    const-string v0, "should never be called"

    invoke-direct {p0, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public abstract inverse()Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;
.end method

.method public bridge synthetic values()Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection;
    .registers 1

    .line 46
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;->values()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public values()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 1

    .line 565
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;->inverse()Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->keySet()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic values()Ljava/util/Collection;
    .registers 1

    .line 46
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;->values()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic values()Ljava/util/Set;
    .registers 1

    .line 46
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;->values()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 2

    .line 613
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$SerializedForm;

    invoke-direct {v0, p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap$SerializedForm;-><init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableBiMap;)V

    return-object v0
.end method
