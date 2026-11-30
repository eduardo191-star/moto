.class final Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;
.super Ljava/lang/Object;
.source "MapMakerInternalMap.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Helper"
.end annotation


# static fields
.field private static final INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 921
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 918
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static instance()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;
    .registers 1

    .line 925
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic copy(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 4

    .line 918
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;

    check-cast p2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;

    check-cast p3, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;->copy(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public copy(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;
    .registers 7

    .line 951
    invoke-virtual {p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractWeakKeyEntry;->getKey()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 956
    :cond_8
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->isCollected(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Z

    move-result v2

    if-eqz v2, :cond_f

    return-object v1

    .line 959
    :cond_f
    iget v1, p2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractWeakKeyEntry;->hash:I

    invoke-virtual {p0, p1, v0, v1, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;->newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;

    move-result-object p0

    .line 960
    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;->access$1400(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    move-result-object p2

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->queueForValues:Ljava/lang/ref/ReferenceQueue;
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->access$1500(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;)Ljava/lang/ref/ReferenceQueue;

    move-result-object p1

    invoke-interface {p2, p1, p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;->copyFor(Ljava/lang/ref/ReferenceQueue;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    move-result-object p1

    # setter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;->access$1402(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    return-object p0
.end method

.method public keyStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
    .registers 1

    .line 930
    sget-object p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->WEAK:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    return-object p0
.end method

.method public bridge synthetic newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 5

    .line 918
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;

    check-cast p4, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;->newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;
    .registers 5

    if-nez p4, :cond_c

    .line 979
    new-instance p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->queueForKeys:Ljava/lang/ref/ReferenceQueue;
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->access$1600(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;)Ljava/lang/ref/ReferenceQueue;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;-><init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;I)V

    return-object p0

    .line 980
    :cond_c
    new-instance p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$LinkedWeakKeyWeakValueEntry;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->queueForKeys:Ljava/lang/ref/ReferenceQueue;
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->access$1600(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;)Ljava/lang/ref/ReferenceQueue;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$LinkedWeakKeyWeakValueEntry;-><init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;)V

    return-object p0
.end method

.method public bridge synthetic newSegment(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;
    .registers 3

    .line 918
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;->newSegment(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;

    move-result-object p0

    return-object p0
.end method

.method public newSegment(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;
    .registers 3

    .line 942
    new-instance p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;

    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)V

    return-object p0
.end method

.method public bridge synthetic setValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;Ljava/lang/Object;)V
    .registers 4

    .line 918
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;

    check-cast p2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry$Helper;->setValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;Ljava/lang/Object;)V

    return-void
.end method

.method public setValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;Ljava/lang/Object;)V
    .registers 5

    .line 967
    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;->access$1400(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    move-result-object p0

    .line 968
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReferenceImpl;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->queueForValues:Ljava/lang/ref/ReferenceQueue;
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;->access$1500(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueSegment;)Ljava/lang/ref/ReferenceQueue;

    move-result-object p1

    invoke-direct {v0, p1, p3, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReferenceImpl;-><init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)V

    # setter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    invoke-static {p2, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;->access$1402(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyWeakValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    .line 969
    invoke-interface {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;->clear()V

    return-void
.end method

.method public valueStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
    .registers 1

    .line 935
    sget-object p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->WEAK:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    return-object p0
.end method
