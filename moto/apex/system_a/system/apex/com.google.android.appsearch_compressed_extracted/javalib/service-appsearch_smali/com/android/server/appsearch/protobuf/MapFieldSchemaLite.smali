.class public final Lcom/android/server/appsearch/protobuf/MapFieldSchemaLite;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/MapFieldLite;
    .registers 3

    .line 1
    check-cast p0, Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 2
    .line 3
    check-cast p1, Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 4
    .line 5
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_20

    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/MapFieldLite;->isMutable()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-nez v0, :cond_14

    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/MapFieldLite;->mutableCopy()Lcom/android/server/appsearch/protobuf/MapFieldLite;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    :cond_14
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/MapFieldLite;->ensureMutable()V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->isEmpty()Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    if-nez v0, :cond_20

    .line 29
    .line 30
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/MapFieldLite;->putAll(Ljava/util/Map;)V

    .line 31
    .line 32
    .line 33
    :cond_20
    return-object p0
.end method
