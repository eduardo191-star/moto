.class final Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;
.super Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;
.source "MapMakerInternalMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "WeakKeyWeakValueSegment"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment<",
        "TK;TV;",
        "Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;",
        "Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field private final queueForKeys:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "TK;>;"
        }
    .end annotation
.end field

.field private final queueForValues:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "TV;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)V
    .registers 3

    .line 2201
    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)V

    .line 2195
    new-instance p1, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {p1}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->queueForKeys:Ljava/lang/ref/ReferenceQueue;

    .line 2196
    new-instance p1, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {p1}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->queueForValues:Ljava/lang/ref/ReferenceQueue;

    return-void
.end method

.method static synthetic access$1500(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;)Ljava/lang/ref/ReferenceQueue;
    .registers 1

    .line 2193
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->queueForValues:Ljava/lang/ref/ReferenceQueue;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;)Ljava/lang/ref/ReferenceQueue;
    .registers 1

    .line 2193
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->queueForKeys:Ljava/lang/ref/ReferenceQueue;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic castForTesting(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 2

    .line 2193
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->castForTesting(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public castForTesting(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;
    .registers 2

    .line 2223
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;

    return-object p1
.end method

.method maybeClearReferenceQueues()V
    .registers 2

    .line 2259
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->queueForKeys:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->clearReferenceQueue(Ljava/lang/ref/ReferenceQueue;)V

    return-void
.end method

.method maybeDrainReferenceQueues()V
    .registers 2

    .line 2253
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->queueForKeys:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->drainKeyReferenceQueue(Ljava/lang/ref/ReferenceQueue;)V

    .line 2254
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->queueForValues:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {p0, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->drainValueReferenceQueue(Ljava/lang/ref/ReferenceQueue;)V

    return-void
.end method

.method bridge synthetic self()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;
    .registers 1

    .line 2193
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->self()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;

    move-result-object p0

    return-object p0
.end method

.method self()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;
    .registers 1

    .line 0
    return-object p0
.end method
