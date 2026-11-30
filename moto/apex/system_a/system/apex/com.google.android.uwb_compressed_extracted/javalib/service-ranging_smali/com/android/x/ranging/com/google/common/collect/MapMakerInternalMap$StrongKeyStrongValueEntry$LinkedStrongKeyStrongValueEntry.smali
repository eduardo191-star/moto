.class final Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$LinkedStrongKeyStrongValueEntry;
.super Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;
.source "MapMakerInternalMap.java"


# instance fields
.field private final next:Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;


# direct methods
.method constructor <init>(Ljava/lang/Object;ILcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;)V
    .registers 5

    const/4 v0, 0x0

    .line 407
    invoke-direct {p0, p1, p2, v0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;-><init>(Ljava/lang/Object;ILcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$1;)V

    .line 408
    iput-object p3, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$LinkedStrongKeyStrongValueEntry;->next:Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;

    return-void
.end method


# virtual methods
.method public bridge synthetic getNext()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 1

    .line 402
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$LinkedStrongKeyStrongValueEntry;->getNext()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public getNext()Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;
    .registers 1

    .line 413
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$LinkedStrongKeyStrongValueEntry;->next:Lcom/android/x/ranging/com/google/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;

    return-object p0
.end method
