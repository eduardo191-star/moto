.class abstract Lcom/android/server/deviceconfig/internal/common/collect/Maps$SortedKeySet;
.super Lcom/android/server/deviceconfig/internal/common/collect/Maps$KeySet;
.source "Maps.java"

# interfaces
.implements Ljava/util/SortedSet;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/Maps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SortedKeySet"
.end annotation


# direct methods
.method constructor <init>(Ljava/util/SortedMap;)V
    .registers 2

    .line 3910
    invoke-direct {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$KeySet;-><init>(Ljava/util/Map;)V

    return-void
.end method


# virtual methods
.method public comparator()Ljava/util/Comparator;
    .registers 1

    .line 3921
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$SortedKeySet;->map()Ljava/util/SortedMap;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/SortedMap;->comparator()Ljava/util/Comparator;

    move-result-object p0

    return-object p0
.end method

.method public first()Ljava/lang/Object;
    .registers 1

    .line 3942
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$SortedKeySet;->map()Ljava/util/SortedMap;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/SortedMap;->firstKey()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public last()Ljava/lang/Object;
    .registers 1

    .line 3948
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$SortedKeySet;->map()Ljava/util/SortedMap;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/SortedMap;->lastKey()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method abstract map()Ljava/util/SortedMap;
.end method
