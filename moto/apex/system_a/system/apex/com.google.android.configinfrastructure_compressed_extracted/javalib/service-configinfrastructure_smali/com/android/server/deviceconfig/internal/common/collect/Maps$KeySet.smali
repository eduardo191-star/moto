.class abstract Lcom/android/server/deviceconfig/internal/common/collect/Maps$KeySet;
.super Lcom/android/server/deviceconfig/internal/common/collect/Sets$ImprovedAbstractSet;
.source "Maps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/Maps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "KeySet"
.end annotation


# instance fields
.field final map:Ljava/util/Map;


# direct methods
.method constructor <init>(Ljava/util/Map;)V
    .registers 2

    .line 3854
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Sets$ImprovedAbstractSet;-><init>()V

    .line 3855
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/Maps$KeySet;->map:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 1

    .line 3893
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$KeySet;->map()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .registers 2

    .line 3879
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$KeySet;->map()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .registers 1

    .line 3874
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$KeySet;->map()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 1

    .line 3864
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$KeySet;->map()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps;->keyIterator(Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method abstract map()Ljava/util/Map;
.end method

.method public remove(Ljava/lang/Object;)Z
    .registers 3

    .line 3884
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$KeySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 3885
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$KeySet;->map()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public size()I
    .registers 1

    .line 3869
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Maps$KeySet;->map()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method
