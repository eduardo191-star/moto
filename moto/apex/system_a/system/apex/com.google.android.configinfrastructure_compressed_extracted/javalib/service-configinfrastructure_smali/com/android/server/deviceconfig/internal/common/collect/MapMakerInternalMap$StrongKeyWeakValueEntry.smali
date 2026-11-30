.class Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;
.super Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractStrongKeyEntry;
.source "MapMakerInternalMap.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueEntry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "StrongKeyWeakValueEntry"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;,
        Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$LinkedStrongKeyWeakValueEntry;
    }
.end annotation


# instance fields
.field private volatile valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;


# direct methods
.method private constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    .line 487
    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractStrongKeyEntry;-><init>(Ljava/lang/Object;I)V

    .line 484
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;->unsetWeakValueReference()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1;)V
    .registers 4

    .line 480
    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;-><init>(Ljava/lang/Object;I)V

    return-void
.end method

.method static synthetic access$400(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    .registers 1

    .line 480
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    return-object p0
.end method

.method static synthetic access$402(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    .registers 2

    .line 480
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    return-object p1
.end method


# virtual methods
.method public final getValue()Ljava/lang/Object;
    .registers 1

    .line 493
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    invoke-interface {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getValueReference()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    .registers 1

    .line 498
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    return-object p0
.end method
