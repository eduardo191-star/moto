.class abstract Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractStrongKeyEntry;
.super Ljava/lang/Object;
.source "MapMakerInternalMap.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "AbstractStrongKeyEntry"
.end annotation


# instance fields
.field final hash:I

.field final key:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    .line 348
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 349
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractStrongKeyEntry;->key:Ljava/lang/Object;

    .line 350
    iput p2, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractStrongKeyEntry;->hash:I

    return-void
.end method


# virtual methods
.method public final getHash()I
    .registers 1

    .line 360
    iget p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractStrongKeyEntry;->hash:I

    return p0
.end method

.method public final getKey()Ljava/lang/Object;
    .registers 1

    .line 355
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractStrongKeyEntry;->key:Ljava/lang/Object;

    return-object p0
.end method

.method public getNext()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method
