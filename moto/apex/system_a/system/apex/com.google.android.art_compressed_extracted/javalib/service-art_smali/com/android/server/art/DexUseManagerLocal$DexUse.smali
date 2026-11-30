.class Lcom/android/server/art/DexUseManagerLocal$DexUse;
.super Ljava/lang/Object;
.source "DexUseManagerLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexUseManagerLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DexUse"
.end annotation


# instance fields
.field mPackageDexUseByOwningPackageName:Ljava/util/Map;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1106
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$DexUse;->mPackageDexUseByOwningPackageName:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal$DexUse;-><init>()V

    return-void
.end method


# virtual methods
.method fromProto(Lcom/android/server/art/proto/DexUseProto;Ljava/util/function/Function;Ljava/util/function/BiFunction;)V
    .registers 7

    .line 1120
    invoke-virtual {p1}, Lcom/android/server/art/proto/DexUseProto;->getPackageDexUseList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/PackageDexUseProto;

    .line 1121
    new-instance v1, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;-><init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V

    .line 1122
    invoke-virtual {v1, v0, p2, p3}, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->fromProto(Lcom/android/server/art/proto/PackageDexUseProto;Ljava/util/function/Function;Ljava/util/function/BiFunction;)V

    .line 1123
    iget-object v2, p0, Lcom/android/server/art/DexUseManagerLocal$DexUse;->mPackageDexUseByOwningPackageName:Ljava/util/Map;

    .line 1124
    invoke-virtual {v0}, Lcom/android/server/art/proto/PackageDexUseProto;->getOwningPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/art/Utils;->assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1123
    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_2b
    return-void
.end method

.method toProto(Lcom/android/server/art/proto/DexUseProto$Builder;)V
    .registers 5

    .line 1109
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$DexUse;->mPackageDexUseByOwningPackageName:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 1111
    invoke-static {}, Lcom/android/server/art/proto/PackageDexUseProto;->newBuilder()Lcom/android/server/art/proto/PackageDexUseProto$Builder;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/art/proto/PackageDexUseProto$Builder;->setOwningPackageName(Ljava/lang/String;)Lcom/android/server/art/proto/PackageDexUseProto$Builder;

    move-result-object v1

    .line 1112
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    invoke-virtual {v0, v1}, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->toProto(Lcom/android/server/art/proto/PackageDexUseProto$Builder;)V

    .line 1113
    invoke-virtual {p1, v1}, Lcom/android/server/art/proto/DexUseProto$Builder;->addPackageDexUse(Lcom/android/server/art/proto/PackageDexUseProto$Builder;)Lcom/android/server/art/proto/DexUseProto$Builder;

    goto :goto_a

    :cond_31
    return-void
.end method
