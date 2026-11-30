.class final Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$LinkedWeakKeyWeakValueEntry;
.super Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;
.source "MapMakerInternalMap.java"


# instance fields
.field private final next:Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;


# direct methods
.method constructor <init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;ILcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;)V
    .registers 5

    .line 907
    invoke-direct {p0, p1, p2, p3}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;-><init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;I)V

    .line 908
    iput-object p4, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$LinkedWeakKeyWeakValueEntry;->next:Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;

    return-void
.end method


# virtual methods
.method public bridge synthetic getNext()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 1

    .line 901
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$LinkedWeakKeyWeakValueEntry;->getNext()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public getNext()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;
    .registers 1

    .line 913
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$LinkedWeakKeyWeakValueEntry;->next:Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;

    return-object p0
.end method
