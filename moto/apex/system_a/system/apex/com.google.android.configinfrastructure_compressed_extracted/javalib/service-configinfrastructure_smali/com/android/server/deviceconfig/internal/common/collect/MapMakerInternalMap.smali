.class Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;
.super Ljava/util/AbstractMap;
.source "MapMakerInternalMap.java"

# interfaces
.implements Ljava/util/concurrent/ConcurrentMap;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$KeySet;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Values;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$EntrySet;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$SerializationProxy;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractSerializationProxy;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$EntryIterator;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WriteThroughEntry;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$ValueIterator;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$KeyIterator;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$HashIterator;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReferenceImpl;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$DummyInternalEntry;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractWeakKeyEntry;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueEntry;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractStrongKeyEntry;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        "E::",
        "Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;",
        "S:",
        "Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment<",
        "TK;TV;TE;TS;>;>",
        "Ljava/util/AbstractMap<",
        "TK;TV;>;",
        "Ljava/util/concurrent/ConcurrentMap<",
        "TK;TV;>;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field static final UNSET_WEAK_VALUE_REFERENCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

.field private static final serialVersionUID:J = 0x5L


# instance fields
.field final concurrencyLevel:I

.field final transient entryHelper:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;

.field transient entrySet:Ljava/util/Set;

.field final keyEquivalence:Lcom/android/server/deviceconfig/internal/common/base/Equivalence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/common/base/Equivalence;"
        }
    .end annotation
.end field

.field transient keySet:Ljava/util/Set;

.field final transient segmentMask:I

.field final transient segmentShift:I

.field final transient segments:[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

.field transient values:Ljava/util/Collection;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1042
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->UNSET_WEAK_VALUE_REFERENCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    return-void
.end method

.method private constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;)V
    .registers 7

    .line 165
    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    .line 166
    invoke-virtual {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;->getConcurrencyLevel()I

    move-result v0

    const/high16 v1, 0x10000

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->concurrencyLevel:I

    .line 168
    invoke-virtual {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;->getKeyEquivalence()Lcom/android/server/deviceconfig/internal/common/base/Equivalence;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->keyEquivalence:Lcom/android/server/deviceconfig/internal/common/base/Equivalence;

    .line 169
    iput-object p2, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->entryHelper:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;

    .line 171
    invoke-virtual {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;->getInitialCapacity()I

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    move v2, p2

    move v1, v0

    .line 177
    :goto_25
    iget v3, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->concurrencyLevel:I

    if-ge v1, v3, :cond_2e

    add-int/lit8 v2, v2, 0x1

    shl-int/lit8 v1, v1, 0x1

    goto :goto_25

    :cond_2e
    rsub-int/lit8 v2, v2, 0x20

    .line 181
    iput v2, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentShift:I

    add-int/lit8 v2, v1, -0x1

    .line 182
    iput v2, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentMask:I

    .line 184
    invoke-virtual {p0, v1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->newSegmentArray(I)[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segments:[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    .line 186
    div-int v2, p1, v1

    mul-int/2addr v1, v2

    if-ge v1, p1, :cond_43

    add-int/lit8 v2, v2, 0x1

    :cond_43
    :goto_43
    if-ge v0, v2, :cond_48

    shl-int/lit8 v0, v0, 0x1

    goto :goto_43

    .line 196
    :cond_48
    :goto_48
    iget-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segments:[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    array-length v1, p1

    if-ge p2, v1, :cond_56

    .line 197
    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->createSegment(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object v1

    aput-object v1, p1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_48

    :cond_56
    return-void
.end method

.method static create(Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;
    .registers 4

    .line 204
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;->getKeyStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object v0

    sget-object v1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->STRONG:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    if-ne v0, v1, :cond_18

    .line 205
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;->getValueStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object v0

    if-ne v0, v1, :cond_18

    .line 206
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;

    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;->instance()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;)V

    return-object v0

    .line 208
    :cond_18
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;->getKeyStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object v0

    if-ne v0, v1, :cond_30

    .line 209
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;->getValueStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object v0

    sget-object v2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->WEAK:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    if-ne v0, v2, :cond_30

    .line 210
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;

    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;->instance()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;)V

    return-object v0

    .line 212
    :cond_30
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;->getKeyStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object v0

    sget-object v2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->WEAK:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    if-ne v0, v2, :cond_48

    .line 213
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;->getValueStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object v0

    if-ne v0, v1, :cond_48

    .line 214
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;

    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;->instance()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;)V

    return-object v0

    .line 216
    :cond_48
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;->getKeyStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object v0

    if-ne v0, v2, :cond_5e

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;->getValueStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object v0

    if-ne v0, v2, :cond_5e

    .line 217
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;

    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;->instance()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMaker;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;)V

    return-object v0

    .line 219
    :cond_5e
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/InvalidObjectException;
        }
    .end annotation

    .line 2858
    new-instance p0, Ljava/io/InvalidObjectException;

    const-string p1, "Use SerializationProxy"

    invoke-direct {p0, p1}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static rehash(I)I
    .registers 3

    .line 0
    shl-int/lit8 v0, p0, 0xf

    xor-int/lit16 v0, v0, -0x3283

    add-int/2addr p0, v0

    ushr-int/lit8 v0, p0, 0xa

    xor-int/2addr p0, v0

    shl-int/lit8 v0, p0, 0x3

    add-int/2addr p0, v0

    ushr-int/lit8 v0, p0, 0x6

    xor-int/2addr p0, v0

    shl-int/lit8 v0, p0, 0x2

    shl-int/lit8 v1, p0, 0xe

    add-int/2addr v0, v1

    add-int/2addr p0, v0

    ushr-int/lit8 v0, p0, 0x10

    xor-int/2addr p0, v0

    return p0
.end method

.method static unsetWeakValueReference()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    .registers 1

    .line 383
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->UNSET_WEAK_VALUE_REFERENCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    return-object v0
.end method


# virtual methods
.method public clear()V
    .registers 4

    .line 2520
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segments:[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_4
    if-ge v1, v0, :cond_e

    aget-object v2, p0, v1

    .line 2521
    invoke-virtual {v2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->clear()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_e
    return-void
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .registers 3

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 2406
    :cond_4
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->hash(Ljava/lang/Object;)I

    move-result v0

    .line 2407
    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentFor(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->containsKey(Ljava/lang/Object;I)Z

    move-result p0

    return p0
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .registers 19

    move-object/from16 v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    move-object/from16 v2, p0

    .line 2421
    iget-object v3, v2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segments:[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    const-wide/16 v4, -0x1

    move v6, v1

    :goto_d
    const/4 v7, 0x3

    if-ge v6, v7, :cond_63

    .line 2425
    array-length v7, v3

    const-wide/16 v8, 0x0

    move v10, v1

    :goto_14
    if-ge v10, v7, :cond_56

    aget-object v11, v3, v10

    .line 2427
    iget v12, v11, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->count:I

    .line 2429
    iget-object v12, v11, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    move v13, v1

    .line 2430
    :goto_1d
    invoke-virtual {v12}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->length()I

    move-result v14

    if-ge v13, v14, :cond_4b

    .line 2431
    invoke-virtual {v12, v13}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;

    :goto_29
    if-eqz v14, :cond_46

    .line 2432
    invoke-virtual {v11, v14}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->getLiveValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Ljava/lang/Object;

    move-result-object v15

    move/from16 v16, v1

    if-eqz v15, :cond_3f

    .line 2433
    invoke-virtual {v2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->valueEquivalence()Lcom/android/server/deviceconfig/internal/common/base/Equivalence;

    move-result-object v1

    invoke-virtual {v1, v0, v15}, Lcom/android/server/deviceconfig/internal/common/base/Equivalence;->equivalent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    const/4 v0, 0x1

    return v0

    .line 2431
    :cond_3f
    invoke-interface {v14}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;->getNext()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;

    move-result-object v14

    move/from16 v1, v16

    goto :goto_29

    :cond_46
    move/from16 v16, v1

    add-int/lit8 v13, v13, 0x1

    goto :goto_1d

    :cond_4b
    move/from16 v16, v1

    .line 2438
    iget v1, v11, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->modCount:I

    int-to-long v11, v1

    add-long/2addr v8, v11

    add-int/lit8 v10, v10, 0x1

    move/from16 v1, v16

    goto :goto_14

    :cond_56
    move/from16 v16, v1

    cmp-long v1, v8, v4

    if-nez v1, :cond_5d

    goto :goto_65

    :cond_5d
    add-int/lit8 v6, v6, 0x1

    move-wide v4, v8

    move/from16 v1, v16

    goto :goto_d

    :cond_63
    move/from16 v16, v1

    :goto_65
    return v16
.end method

.method copyEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;TE;)TE;"
        }
    .end annotation

    .line 1113
    invoke-interface {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;->getHash()I

    move-result v0

    .line 1114
    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentFor(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->copyEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;

    move-result-object p0

    return-object p0
.end method

.method createSegment(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;
    .registers 3

    .line 1154
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->entryHelper:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;

    invoke-interface {v0, p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;->newSegment(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object p0

    return-object p0
.end method

.method public entrySet()Ljava/util/Set;
    .registers 2

    .line 2545
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->entrySet:Ljava/util/Set;

    if-eqz v0, :cond_5

    return-object v0

    .line 2546
    :cond_5
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$EntrySet;

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$EntrySet;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;)V

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->entrySet:Ljava/util/Set;

    return-object v0
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 2384
    :cond_4
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->hash(Ljava/lang/Object;)I

    move-result v0

    .line 2385
    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentFor(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method getLiveValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Ljava/lang/Object;
    .registers 2

    .line 1163
    invoke-interface {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;->getKey()Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 1166
    :cond_8
    invoke-interface {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;->getValue()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method hash(Ljava/lang/Object;)I
    .registers 2

    .line 1118
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->keyEquivalence:Lcom/android/server/deviceconfig/internal/common/base/Equivalence;

    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/base/Equivalence;->hash(Ljava/lang/Object;)I

    move-result p0

    .line 1119
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->rehash(I)I

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .registers 10

    .line 2348
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segments:[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move-wide v4, v0

    move v3, v2

    .line 2349
    :goto_7
    array-length v6, p0

    if-ge v3, v6, :cond_1a

    .line 2350
    aget-object v6, p0, v3

    iget v6, v6, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->count:I

    if-eqz v6, :cond_11

    return v2

    .line 2353
    :cond_11
    aget-object v6, p0, v3

    iget v6, v6, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->modCount:I

    int-to-long v6, v6

    add-long/2addr v4, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_1a
    cmp-long v3, v4, v0

    const/4 v6, 0x1

    if-eqz v3, :cond_39

    move v3, v2

    .line 2357
    :goto_20
    array-length v7, p0

    if-ge v3, v7, :cond_33

    .line 2358
    aget-object v7, p0, v3

    iget v7, v7, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->count:I

    if-eqz v7, :cond_2a

    return v2

    .line 2361
    :cond_2a
    aget-object v7, p0, v3

    iget v7, v7, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->modCount:I

    int-to-long v7, v7

    sub-long/2addr v4, v7

    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    :cond_33
    cmp-long p0, v4, v0

    if-nez p0, :cond_38

    return v6

    :cond_38
    return v2

    :cond_39
    return v6
.end method

.method isLiveForTesting(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;",
            ")Z"
        }
    .end annotation

    .line 1139
    invoke-interface {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;->getHash()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentFor(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->getLiveValueForTesting(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public keySet()Ljava/util/Set;
    .registers 2

    .line 2529
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->keySet:Ljava/util/Set;

    if-eqz v0, :cond_5

    return-object v0

    .line 2530
    :cond_5
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$KeySet;

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$KeySet;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;)V

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->keySet:Ljava/util/Set;

    return-object v0
.end method

.method keyStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
    .registers 1

    .line 2323
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->entryHelper:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;

    invoke-interface {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;->keyStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object p0

    return-object p0
.end method

.method final newSegmentArray(I)[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;
    .registers 2

    .line 1171
    new-array p0, p1, [Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    return-object p0
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 2452
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2453
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2454
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->hash(Ljava/lang/Object;)I

    move-result v0

    .line 2455
    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentFor(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->put(Ljava/lang/Object;ILjava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public putAll(Ljava/util/Map;)V
    .registers 4

    .line 2470
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 2471
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_20
    return-void
.end method

.method public putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 2462
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2463
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2464
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->hash(Ljava/lang/Object;)I

    move-result v0

    .line 2465
    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentFor(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->put(Ljava/lang/Object;ILjava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method reclaimKey(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)V
    .registers 3

    .line 1129
    invoke-interface {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;->getHash()I

    move-result v0

    .line 1130
    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentFor(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->reclaimKey(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;I)Z

    return-void
.end method

.method reclaimValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;)V
    .registers 4

    .line 1123
    invoke-interface {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;->getEntry()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;

    move-result-object v0

    .line 1124
    invoke-interface {v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;->getHash()I

    move-result v1

    .line 1125
    invoke-virtual {p0, v1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentFor(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object p0

    invoke-interface {v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0, v1, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->reclaimValue(Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;)Z

    return-void
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 2482
    :cond_4
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->hash(Ljava/lang/Object;)I

    move-result v0

    .line 2483
    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentFor(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->remove(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public remove(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 4

    if-eqz p1, :cond_12

    if-nez p2, :cond_5

    goto :goto_12

    .line 2492
    :cond_5
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->hash(Ljava/lang/Object;)I

    move-result v0

    .line 2493
    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentFor(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object p0

    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->remove(Ljava/lang/Object;ILjava/lang/Object;)Z

    move-result p0

    return p0

    :cond_12
    :goto_12
    const/4 p0, 0x0

    return p0
.end method

.method public replace(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 2512
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2513
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2514
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->hash(Ljava/lang/Object;)I

    move-result v0

    .line 2515
    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentFor(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object p0

    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->replace(Ljava/lang/Object;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public replace(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 5

    .line 2499
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2500
    invoke-static {p3}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p2, :cond_a

    const/4 p0, 0x0

    return p0

    .line 2504
    :cond_a
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->hash(Ljava/lang/Object;)I

    move-result v0

    .line 2505
    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentFor(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    move-result-object p0

    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->replace(Ljava/lang/Object;ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method segmentFor(I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;
    .registers 4

    .line 1150
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segments:[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    iget v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentShift:I

    ushr-int/2addr p1, v1

    iget p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segmentMask:I

    and-int/2addr p0, p1

    aget-object p0, v0, p0

    return-object p0
.end method

.method public size()I
    .registers 6

    .line 2370
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->segments:[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 2372
    :goto_5
    array-length v3, p0

    if-ge v2, v3, :cond_11

    .line 2373
    aget-object v3, p0, v2

    iget v3, v3, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->count:I

    int-to-long v3, v3

    add-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 2375
    :cond_11
    invoke-static {v0, v1}, Lcom/android/server/deviceconfig/internal/common/primitives/Ints;->saturatedCast(J)I

    move-result p0

    return p0
.end method

.method valueEquivalence()Lcom/android/server/deviceconfig/internal/common/base/Equivalence;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/server/deviceconfig/internal/common/base/Equivalence;"
        }
    .end annotation

    .line 2333
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->entryHelper:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;

    invoke-interface {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;->valueStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->defaultEquivalence()Lcom/android/server/deviceconfig/internal/common/base/Equivalence;

    move-result-object p0

    return-object p0
.end method

.method valueStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
    .registers 1

    .line 2328
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->entryHelper:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;

    invoke-interface {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;->valueStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object p0

    return-object p0
.end method

.method public values()Ljava/util/Collection;
    .registers 2

    .line 2537
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->values:Ljava/util/Collection;

    if-eqz v0, :cond_5

    return-object v0

    .line 2538
    :cond_5
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Values;

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Values;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;)V

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->values:Ljava/util/Collection;

    return-object v0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 8

    .line 2847
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$SerializationProxy;

    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->entryHelper:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;

    .line 2848
    invoke-interface {v1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;->keyStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->entryHelper:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;

    .line 2849
    invoke-interface {v2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;->valueStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->keyEquivalence:Lcom/android/server/deviceconfig/internal/common/base/Equivalence;

    iget-object v4, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->entryHelper:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;

    .line 2851
    invoke-interface {v4}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;->valueStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->defaultEquivalence()Lcom/android/server/deviceconfig/internal/common/base/Equivalence;

    move-result-object v4

    iget v5, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->concurrencyLevel:I

    move-object v6, p0

    invoke-direct/range {v0 .. v6}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$SerializationProxy;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;Lcom/android/server/deviceconfig/internal/common/base/Equivalence;Lcom/android/server/deviceconfig/internal/common/base/Equivalence;ILjava/util/concurrent/ConcurrentMap;)V

    return-object v0
.end method
