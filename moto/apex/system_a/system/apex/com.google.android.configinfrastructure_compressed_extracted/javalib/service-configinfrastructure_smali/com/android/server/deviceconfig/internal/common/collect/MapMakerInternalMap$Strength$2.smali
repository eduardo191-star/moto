.class final enum Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength$2;
.super Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
.source "MapMakerInternalMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4010
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 257
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;-><init>(Ljava/lang/String;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1;)V

    return-void
.end method


# virtual methods
.method defaultEquivalence()Lcom/android/server/deviceconfig/internal/common/base/Equivalence;
    .registers 1

    .line 260
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/base/Equivalence;->identity()Lcom/android/server/deviceconfig/internal/common/base/Equivalence;

    move-result-object p0

    return-object p0
.end method
