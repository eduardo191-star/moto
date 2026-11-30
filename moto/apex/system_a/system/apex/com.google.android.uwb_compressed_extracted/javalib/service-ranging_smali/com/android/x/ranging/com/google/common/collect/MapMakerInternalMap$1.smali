.class Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$1;
.super Ljava/lang/Object;
.source "MapMakerInternalMap.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakValueReference;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1043
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 1

    .line 0
    return-void
.end method

.method public copyFor(Ljava/lang/ref/ReferenceQueue;Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$DummyInternalEntry;)Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakValueReference;
    .registers 3

    .line 0
    return-object p0
.end method

.method public bridge synthetic copyFor(Ljava/lang/ref/ReferenceQueue;Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakValueReference;
    .registers 3

    .line 1043
    invoke-static {p2}, Lcom/android/server/ranging/rtt/RttStationConfigSelector$SelectedRttStationConfig$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$1;->copyFor(Ljava/lang/ref/ReferenceQueue;Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$DummyInternalEntry;)Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$WeakValueReference;

    move-result-object p0

    return-object p0
.end method

.method public get()Ljava/lang/Object;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getEntry()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$DummyInternalEntry;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic getEntry()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 1

    .line 1043
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$1;->getEntry()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$DummyInternalEntry;

    const/4 p0, 0x0

    return-object p0
.end method
