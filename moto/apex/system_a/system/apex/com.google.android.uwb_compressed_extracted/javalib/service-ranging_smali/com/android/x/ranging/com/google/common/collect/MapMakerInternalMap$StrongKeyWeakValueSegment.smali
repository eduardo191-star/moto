.class final Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;
.super Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$Segment;
.source "MapMakerInternalMap.java"


# instance fields
.field private final queueForValues:Ljava/lang/ref/ReferenceQueue;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap;I)V
    .registers 3

    .line 2074
    invoke-direct {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$Segment;-><init>(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap;I)V

    .line 2068
    new-instance p1, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {p1}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;->queueForValues:Ljava/lang/ref/ReferenceQueue;

    return-void
.end method

.method static synthetic access$500(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;)Ljava/lang/ref/ReferenceQueue;
    .registers 1

    .line 2066
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;->queueForValues:Ljava/lang/ref/ReferenceQueue;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic castForTesting(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 2

    .line 2066
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;->castForTesting(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public castForTesting(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;
    .registers 2

    .line 2092
    check-cast p1, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;

    return-object p1
.end method

.method maybeClearReferenceQueues()V
    .registers 2

    .line 2127
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;->queueForValues:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$Segment;->clearReferenceQueue(Ljava/lang/ref/ReferenceQueue;)V

    return-void
.end method

.method maybeDrainReferenceQueues()V
    .registers 2

    .line 2122
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;->queueForValues:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$Segment;->drainValueReferenceQueue(Ljava/lang/ref/ReferenceQueue;)V

    return-void
.end method

.method bridge synthetic self()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$Segment;
    .registers 1

    .line 2066
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;->self()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;

    move-result-object p0

    return-object p0
.end method

.method self()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;
    .registers 1

    .line 0
    return-object p0
.end method
