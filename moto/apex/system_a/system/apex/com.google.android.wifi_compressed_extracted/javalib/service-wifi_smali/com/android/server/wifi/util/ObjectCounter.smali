.class public Lcom/android/server/wifi/util/ObjectCounter;
.super Ljava/lang/Object;
.source "ObjectCounter.java"

# interfaces
.implements Ljava/lang/Iterable;


# instance fields
.field private mCounter:Landroid/util/ArrayMap;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/util/ObjectCounter;->mCounter:Landroid/util/ArrayMap;

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/android/server/wifi/util/ObjectCounter;->mCounter:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->clear()V

    return-void
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 1

    .line 89
    iget-object p0, p0, Lcom/android/server/wifi/util/ObjectCounter;->mCounter:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/android/server/wifi/util/ObjectCounter;->mCounter:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->size()I

    move-result p0

    return p0
.end method

.method public toProto(Ljava/lang/Class;Lcom/android/server/wifi/util/ObjectCounter$ProtobufConverter;)[Ljava/lang/Object;
    .registers 6

    .line 116
    invoke-virtual {p0}, Lcom/android/server/wifi/util/ObjectCounter;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    .line 118
    invoke-virtual {p0}, Lcom/android/server/wifi/util/ObjectCounter;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 119
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {p2, v2, v1}, Lcom/android/server/wifi/util/ObjectCounter$ProtobufConverter;->convert(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    :cond_32
    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 81
    iget-object p0, p0, Lcom/android/server/wifi/util/ObjectCounter;->mCounter:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
