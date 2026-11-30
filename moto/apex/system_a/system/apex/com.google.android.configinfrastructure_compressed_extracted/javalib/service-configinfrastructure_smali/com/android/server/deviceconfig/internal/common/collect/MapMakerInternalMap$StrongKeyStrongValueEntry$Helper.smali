.class final Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;
.super Ljava/lang/Object;
.source "MapMakerInternalMap.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntryHelper;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Helper"
.end annotation


# static fields
.field private static final INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 421
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 418
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static instance()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;
    .registers 1

    .line 425
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;->INSTANCE:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic copy(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 4

    .line 418
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;

    check-cast p2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;

    check-cast p3, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;->copy(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public copy(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;
    .registers 6

    .line 452
    iget-object v0, p2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractStrongKeyEntry;->key:Ljava/lang/Object;

    iget v1, p2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractStrongKeyEntry;->hash:I

    .line 453
    invoke-virtual {p0, p1, v0, v1, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;->newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;

    move-result-object p0

    .line 454
    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;->value:Ljava/lang/Object;
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;->access$200(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;)Ljava/lang/Object;

    move-result-object p1

    # setter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;->value:Ljava/lang/Object;
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;->access$202(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public keyStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
    .registers 1

    .line 430
    sget-object p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->STRONG:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    return-object p0
.end method

.method public bridge synthetic newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 5

    .line 418
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;

    check-cast p4, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;->newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public newEntry(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;
    .registers 5

    if-nez p4, :cond_9

    .line 473
    new-instance p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p3, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;-><init>(Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1;)V

    return-object p0

    .line 474
    :cond_9
    new-instance p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$LinkedStrongKeyStrongValueEntry;

    invoke-direct {p0, p2, p3, p4}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$LinkedStrongKeyStrongValueEntry;-><init>(Ljava/lang/Object;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;)V

    return-object p0
.end method

.method public bridge synthetic newSegment(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;
    .registers 3

    .line 418
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;->newSegment(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;

    move-result-object p0

    return-object p0
.end method

.method public newSegment(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;
    .registers 3

    .line 444
    new-instance p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;

    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)V

    return-object p0
.end method

.method public bridge synthetic setValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;Ljava/lang/Object;)V
    .registers 4

    .line 418
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;

    check-cast p2, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry$Helper;->setValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;Ljava/lang/Object;)V

    return-void
.end method

.method public setValue(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;Ljava/lang/Object;)V
    .registers 4

    .line 463
    # setter for: Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;->value:Ljava/lang/Object;
    invoke-static {p2, p3}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;->access$202(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public valueStrength()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
    .registers 1

    .line 435
    sget-object p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->STRONG:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    return-object p0
.end method
