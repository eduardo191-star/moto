.class abstract Lcom/android/server/deviceconfig/internal/common/collect/Maps$IteratorBasedAbstractMap;
.super Ljava/util/AbstractMap;
.source "Maps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/Maps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "IteratorBasedAbstractMap"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 3698
    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 1

    .line 3723
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$IteratorBasedAbstractMap;->entryIterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Iterators;->clear(Ljava/util/Iterator;)V

    return-void
.end method

.method abstract entryIterator()Ljava/util/Iterator;
.end method

.method public entrySet()Ljava/util/Set;
    .registers 2

    .line 3708
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/Maps$IteratorBasedAbstractMap$1;

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$IteratorBasedAbstractMap$1;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/Maps$IteratorBasedAbstractMap;)V

    return-object v0
.end method
