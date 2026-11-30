.class public final Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;


# virtual methods
.method public final getCreationTimestampMs()J
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getCreationTimestampMs()J

    .line 6
    .line 7
    .line 8
    move-result-wide v0

    .line 9
    return-wide v0
.end method

.method public final getNamespace()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getNamespace()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public final getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public final getPropertiesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getPropertiesCount()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final getSchema()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getSchema()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public final getScore()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getScore()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final getTtlMs()J
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getTtlMs()J

    .line 6
    .line 7
    .line 8
    move-result-wide v0

    .line 9
    return-wide v0
.end method

.method public final getUri()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getUri()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method
