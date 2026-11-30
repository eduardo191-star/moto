.class Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;
.super Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractWeakKeyEntry;
.source "MapMakerInternalMap.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueEntry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "WeakKeyWeakValueEntry"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$LinkedWeakKeyWeakValueEntry;
    }
.end annotation


# instance fields
.field private volatile valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;


# direct methods
.method constructor <init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;I)V
    .registers 4

    .line 888
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractWeakKeyEntry;-><init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;I)V

    .line 885
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->unsetWeakValueReference()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    return-void
.end method

.method static synthetic access$1400(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    .registers 1

    .line 881
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    .registers 2

    .line 881
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    return-object p1
.end method


# virtual methods
.method public final getValue()Ljava/lang/Object;
    .registers 1

    .line 893
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    invoke-interface {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getValueReference()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    .registers 1

    .line 898
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    return-object p0
.end method
