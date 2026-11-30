.class final Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$LinkedWeakKeyStrongValueEntry;
.super Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;
.source "MapMakerInternalMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LinkedWeakKeyStrongValueEntry"
.end annotation


# instance fields
.field private final next:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;


# direct methods
.method private constructor <init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;)V
    .registers 6

    const/4 v0, 0x0

    .line 806
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;-><init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1;)V

    .line 807
    iput-object p4, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$LinkedWeakKeyStrongValueEntry;->next:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1;)V
    .registers 6

    .line 800
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$LinkedWeakKeyStrongValueEntry;-><init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic getNext()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 1

    .line 800
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$LinkedWeakKeyStrongValueEntry;->getNext()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public getNext()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;
    .registers 1

    .line 812
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$LinkedWeakKeyStrongValueEntry;->next:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;

    return-object p0
.end method
