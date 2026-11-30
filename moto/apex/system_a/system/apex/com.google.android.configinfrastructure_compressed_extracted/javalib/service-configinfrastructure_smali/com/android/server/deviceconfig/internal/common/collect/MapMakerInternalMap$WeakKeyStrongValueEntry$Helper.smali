.class final Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;
.super Ljava/lang/Object;
.source "MapMakerInternalMap.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Helper"
.end annotation


# static fields
.field private static final INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 820
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 817
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static instance()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;
    .registers 1

    .line 824
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic copy(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 4

    .line 817
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;

    check-cast p2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;

    check-cast p3, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;->copy(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public copy(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;
    .registers 6

    .line 851
    invoke-virtual {p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractWeakKeyEntry;->getKey()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 856
    :cond_8
    iget v1, p2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractWeakKeyEntry;->hash:I

    invoke-virtual {p0, p1, v0, v1, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;->newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;

    move-result-object p0

    .line 857
    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;->value:Ljava/lang/Object;
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;->access$1100(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;)Ljava/lang/Object;

    move-result-object p1

    # setter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;->value:Ljava/lang/Object;
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;->access$1102(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public keyStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
    .registers 1

    .line 829
    sget-object p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->WEAK:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    return-object p0
.end method

.method public bridge synthetic newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 5

    .line 817
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;

    check-cast p4, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;->newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;
    .registers 11

    if-nez p4, :cond_d

    .line 874
    new-instance p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;->queueForKeys:Ljava/lang/ref/ReferenceQueue;
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;->access$1200(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;)Ljava/lang/ref/ReferenceQueue;

    move-result-object p1

    const/4 p4, 0x0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;-><init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1;)V

    return-object p0

    .line 875
    :cond_d
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$LinkedWeakKeyStrongValueEntry;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;->queueForKeys:Ljava/lang/ref/ReferenceQueue;
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;->access$1200(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;)Ljava/lang/ref/ReferenceQueue;

    move-result-object v1

    const/4 v5, 0x0

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$LinkedWeakKeyStrongValueEntry;-><init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1;)V

    return-object v0
.end method

.method public bridge synthetic newSegment(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;
    .registers 3

    .line 817
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;->newSegment(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;

    move-result-object p0

    return-object p0
.end method

.method public newSegment(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;
    .registers 3

    .line 842
    new-instance p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;

    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)V

    return-object p0
.end method

.method public bridge synthetic setValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;Ljava/lang/Object;)V
    .registers 4

    .line 817
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;

    check-cast p2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry$Helper;->setValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;Ljava/lang/Object;)V

    return-void
.end method

.method public setValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;Ljava/lang/Object;)V
    .registers 4

    .line 864
    # setter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;->value:Ljava/lang/Object;
    invoke-static {p2, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;->access$1102(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$WeakKeyStrongValueEntry;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public valueStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
    .registers 1

    .line 834
    sget-object p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->STRONG:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    return-object p0
.end method
