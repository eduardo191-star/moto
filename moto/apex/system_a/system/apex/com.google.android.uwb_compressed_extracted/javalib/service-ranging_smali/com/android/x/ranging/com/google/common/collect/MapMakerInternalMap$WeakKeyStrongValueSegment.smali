.class final Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;
.super Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$Segment;
.source "MapMakerInternalMap.java"


# instance fields
.field private final queueForKeys:Ljava/lang/ref/ReferenceQueue;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap;I)V
    .registers 3

    .line 2162
    invoke-direct {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$Segment;-><init>(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap;I)V

    .line 2156
    new-instance p1, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {p1}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;->queueForKeys:Ljava/lang/ref/ReferenceQueue;

    return-void
.end method

.method static synthetic access$1200(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;)Ljava/lang/ref/ReferenceQueue;
    .registers 1

    .line 2154
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;->queueForKeys:Ljava/lang/ref/ReferenceQueue;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic castForTesting(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 2

    .line 2154
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;->castForTesting(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public castForTesting(Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;
    .registers 2

    .line 2178
    check-cast p1, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;

    return-object p1
.end method

.method maybeClearReferenceQueues()V
    .registers 2

    .line 2188
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;->queueForKeys:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$Segment;->clearReferenceQueue(Ljava/lang/ref/ReferenceQueue;)V

    return-void
.end method

.method maybeDrainReferenceQueues()V
    .registers 2

    .line 2183
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;->queueForKeys:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$Segment;->drainKeyReferenceQueue(Ljava/lang/ref/ReferenceQueue;)V

    return-void
.end method

.method bridge synthetic self()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$Segment;
    .registers 1

    .line 2154
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;->self()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;

    move-result-object p0

    return-object p0
.end method

.method self()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;
    .registers 1

    .line 0
    return-object p0
.end method
