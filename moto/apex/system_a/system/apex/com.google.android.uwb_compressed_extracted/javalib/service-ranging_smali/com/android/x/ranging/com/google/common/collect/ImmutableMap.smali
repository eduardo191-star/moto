.class public abstract Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;
.super Ljava/lang/Object;
.source "ImmutableMap.java"

# interfaces
.implements Ljava/util/Map;
.implements Ljava/io/Serializable;


# annotations
.annotation runtime Lcom/google/errorprone/annotations/DoNotMock;
    value = "Use ImmutableMap.of or another implementation"
.end annotation


# static fields
.field static final EMPTY_ENTRY_ARRAY:[Ljava/util/Map$Entry;

.field private static final serialVersionUID:J = 0xdecafL


# instance fields
.field private transient entrySet:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

.field private transient keySet:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

.field private transient values:Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    .line 757
    new-array v0, v0, [Ljava/util/Map$Entry;

    sput-object v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->EMPTY_ENTRY_ARRAY:[Ljava/util/Map$Entry;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 807
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;
    .registers 7

    .line 156
    invoke-static {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/CollectPreconditions;->checkEntryNotNull(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 157
    invoke-static {p2, p3}, Lcom/android/x/ranging/com/google/common/collect/CollectPreconditions;->checkEntryNotNull(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 158
    invoke-static {p4, p5}, Lcom/android/x/ranging/com/google/common/collect/CollectPreconditions;->checkEntryNotNull(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x3

    .line 159
    filled-new-array/range {p0 .. p5}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/x/ranging/com/google/common/collect/RegularImmutableMap;->create(I[Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/RegularImmutableMap;

    move-result-object p0

    return-object p0
.end method

.method public static of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;
    .registers 13

    .line 198
    invoke-static {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/CollectPreconditions;->checkEntryNotNull(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 199
    invoke-static {p2, p3}, Lcom/android/x/ranging/com/google/common/collect/CollectPreconditions;->checkEntryNotNull(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 200
    invoke-static {p4, p5}, Lcom/android/x/ranging/com/google/common/collect/CollectPreconditions;->checkEntryNotNull(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 201
    invoke-static {p6, p7}, Lcom/android/x/ranging/com/google/common/collect/CollectPreconditions;->checkEntryNotNull(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 202
    invoke-static {p8, p9}, Lcom/android/x/ranging/com/google/common/collect/CollectPreconditions;->checkEntryNotNull(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 203
    invoke-static {p10, p11}, Lcom/android/x/ranging/com/google/common/collect/CollectPreconditions;->checkEntryNotNull(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x6

    .line 204
    filled-new-array/range {p0 .. p11}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/x/ranging/com/google/common/collect/RegularImmutableMap;->create(I[Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/RegularImmutableMap;

    move-result-object p0

    return-object p0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/InvalidObjectException;
        }
    .end annotation

    .line 1211
    new-instance p0, Ljava/io/InvalidObjectException;

    const-string p1, "Use SerializedForm"

    invoke-direct {p0, p1}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final clear()V
    .registers 1

    .line 861
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .registers 2

    .line 871
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .registers 2

    .line 876
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->values()Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method abstract createEntrySet()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
.end method

.method abstract createKeySet()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
.end method

.method abstract createValues()Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection;
.end method

.method public entrySet()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 2

    .line 941
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->entrySet:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    if-nez v0, :cond_a

    .line 942
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->createEntrySet()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->entrySet:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    :cond_a
    return-object v0
.end method

.method public bridge synthetic entrySet()Ljava/util/Set;
    .registers 1

    .line 67
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->entrySet()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1100
    invoke-static {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/Maps;->equalsImpl(Ljava/util/Map;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public abstract get(Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method public final getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 924
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_7

    return-object p0

    :cond_7
    return-object p2
.end method

.method public hashCode()I
    .registers 1

    .line 1107
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->entrySet()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/collect/Sets;->hashCodeImpl(Ljava/util/Set;)I

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .registers 1

    .line 866
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method isHashCodeFast()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method abstract isPartialView()Z
.end method

.method public keySet()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 2

    .line 955
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->keySet:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    if-nez v0, :cond_a

    .line 956
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->createKeySet()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->keySet:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    :cond_a
    return-object v0
.end method

.method public bridge synthetic keySet()Ljava/util/Set;
    .registers 1

    .line 67
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->keySet()Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public final put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 821
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final putAll(Ljava/util/Map;)V
    .registers 2

    .line 848
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final remove(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 835
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 1116
    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/collect/Maps;->toStringImpl(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public values()Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection;
    .registers 2

    .line 989
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->values:Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection;

    if-nez v0, :cond_a

    .line 990
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->createValues()Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->values:Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection;

    :cond_a
    return-object v0
.end method

.method public bridge synthetic values()Ljava/util/Collection;
    .registers 1

    .line 67
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->values()Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection;

    move-result-object p0

    return-object p0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 2

    .line 1206
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$SerializedForm;

    invoke-direct {v0, p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap$SerializedForm;-><init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;)V

    return-object v0
.end method
