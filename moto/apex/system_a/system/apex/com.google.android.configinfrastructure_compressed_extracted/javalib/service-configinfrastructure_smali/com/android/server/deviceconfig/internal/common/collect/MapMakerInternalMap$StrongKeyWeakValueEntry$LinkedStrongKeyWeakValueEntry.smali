.class final Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$LinkedStrongKeyWeakValueEntry;
.super Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;
.source "MapMakerInternalMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LinkedStrongKeyWeakValueEntry"
.end annotation


# instance fields
.field private final next:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;


# direct methods
.method constructor <init>(Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;)V
    .registers 5

    const/4 v0, 0x0

    .line 506
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;-><init>(Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1;)V

    .line 507
    iput-object p3, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$LinkedStrongKeyWeakValueEntry;->next:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;

    return-void
.end method


# virtual methods
.method public bridge synthetic getNext()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 1

    .line 501
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$LinkedStrongKeyWeakValueEntry;->getNext()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public getNext()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;
    .registers 1

    .line 512
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$LinkedStrongKeyWeakValueEntry;->next:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;

    return-object p0
.end method
