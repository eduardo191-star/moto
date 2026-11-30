.class abstract Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractWeakKeyEntry;
.super Ljava/lang/ref/WeakReference;
.source "MapMakerInternalMap.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "AbstractWeakKeyEntry"
.end annotation


# instance fields
.field final hash:I


# direct methods
.method constructor <init>(Ljava/lang/ref/ReferenceQueue;Ljava/lang/Object;I)V
    .registers 4

    .line 672
    invoke-direct {p0, p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    .line 673
    iput p3, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractWeakKeyEntry;->hash:I

    return-void
.end method


# virtual methods
.method public final getHash()I
    .registers 1

    .line 683
    iget p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$AbstractWeakKeyEntry;->hash:I

    return p0
.end method

.method public final getKey()Ljava/lang/Object;
    .registers 1

    .line 678
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getNext()Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$InternalEntry;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method
