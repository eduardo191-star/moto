.class final Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;
.super Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;
.source "MapMakerInternalMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "StrongKeyStrongValueSegment"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment<",
        "TK;TV;",
        "Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;",
        "Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment<",
        "TK;TV;>;>;"
    }
.end annotation


# direct methods
.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)V
    .registers 3

    .line 2048
    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic castForTesting(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 2

    .line 2041
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;->castForTesting(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;

    move-result-object p0

    return-object p0
.end method

.method public castForTesting(Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;
    .registers 2

    .line 2061
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueEntry;

    return-object p1
.end method

.method bridge synthetic self()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Segment;
    .registers 1

    .line 2041
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;->self()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;

    move-result-object p0

    return-object p0
.end method

.method self()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$StrongKeyStrongValueSegment;
    .registers 1

    .line 0
    return-object p0
.end method
