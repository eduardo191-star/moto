.class final Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;
.super Ljava/lang/Object;
.source "MapMakerInternalMap.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Helper"
.end annotation


# static fields
.field private static final INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 520
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 517
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static instance()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;
    .registers 1

    .line 524
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic copy(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 4

    .line 517
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;

    check-cast p2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;

    check-cast p3, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;->copy(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public copy(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;
    .registers 6

    .line 551
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;->isCollected(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 554
    :cond_8
    iget-object v0, p2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractStrongKeyEntry;->key:Ljava/lang/Object;

    iget v1, p2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractStrongKeyEntry;->hash:I

    invoke-virtual {p0, p1, v0, v1, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;->newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;

    move-result-object p0

    .line 555
    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;->access$400(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    move-result-object p2

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;->queueForValues:Ljava/lang/ref/ReferenceQueue;
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;->access$500(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;)Ljava/lang/ref/ReferenceQueue;

    move-result-object p1

    invoke-interface {p2, p1, p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;->copyFor(Ljava/lang/ref/ReferenceQueue;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    move-result-object p1

    # setter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;->access$402(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    return-object p0
.end method

.method public keyStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
    .registers 1

    .line 529
    sget-object p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->STRONG:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    return-object p0
.end method

.method public bridge synthetic newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 5

    .line 517
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;

    check-cast p4, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;->newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;
    .registers 5

    if-nez p4, :cond_9

    .line 574
    new-instance p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p3, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;-><init>(Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1;)V

    return-object p0

    .line 575
    :cond_9
    new-instance p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$LinkedStrongKeyWeakValueEntry;

    invoke-direct {p0, p2, p3, p4}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$LinkedStrongKeyWeakValueEntry;-><init>(Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;)V

    return-object p0
.end method

.method public bridge synthetic newSegment(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;
    .registers 3

    .line 517
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;->newSegment(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;

    move-result-object p0

    return-object p0
.end method

.method public newSegment(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;
    .registers 3

    .line 542
    new-instance p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;

    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)V

    return-object p0
.end method

.method public bridge synthetic setValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;Ljava/lang/Object;)V
    .registers 4

    .line 517
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;

    check-cast p2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry$Helper;->setValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;Ljava/lang/Object;)V

    return-void
.end method

.method public setValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;Ljava/lang/Object;)V
    .registers 5

    .line 562
    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;->access$400(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    move-result-object p0

    .line 563
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReferenceImpl;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;->queueForValues:Ljava/lang/ref/ReferenceQueue;
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;->access$500(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueSegment;)Ljava/lang/ref/ReferenceQueue;

    move-result-object p1

    invoke-direct {v0, p1, p3, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReferenceImpl;-><init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)V

    # setter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;->valueReference:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;
    invoke-static {p2, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;->access$402(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyWeakValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;

    .line 564
    invoke-interface {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakValueReference;->clear()V

    return-void
.end method

.method public valueStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
    .registers 1

    .line 534
    sget-object p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->WEAK:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    return-object p0
.end method
