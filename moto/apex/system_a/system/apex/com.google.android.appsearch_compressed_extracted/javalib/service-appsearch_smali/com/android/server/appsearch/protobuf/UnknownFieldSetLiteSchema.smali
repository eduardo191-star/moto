.class public final Lcom/android/server/appsearch/protobuf/UnknownFieldSetLiteSchema;
.super Lcom/android/server/appsearch/protobuf/UnknownFieldSchema;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# virtual methods
.method public final getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;
    .registers 3

    .line 1
    check-cast p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    iget-object p0, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 4
    .line 5
    sget-object v0, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 6
    .line 7
    if-ne p0, v0, :cond_e

    .line 8
    .line 9
    invoke-static {}, Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    iput-object p0, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/appsearch/protobuf/UnknownFieldSetLite;

    .line 14
    .line 15
    :cond_e
    return-object p0
.end method
