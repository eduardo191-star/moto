.class public abstract Lcom/android/server/appsearch/external/localstorage/converter/BlobHandleToProtoConverter;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static toBlobHandleProto(Landroid/app/appsearch/AppSearchBlobHandle;)Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;
    .registers 5

    .line 1
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchBlobHandle;->getPackageName()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchBlobHandle;->getDatabaseName()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    invoke-static {v2, v3}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchBlobHandle;->getNamespace()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 37
    .line 38
    .line 39
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 40
    .line 41
    check-cast v2, Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;

    .line 42
    .line 43
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;->-$$Nest$msetNamespace(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchBlobHandle;->getSha256Digest()[B

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    const/4 v1, 0x0

    .line 51
    array-length v2, p0

    .line 52
    invoke-static {p0, v1, v2}, Lcom/android/server/appsearch/protobuf/ByteString;->copyFrom([BII)Lcom/android/server/appsearch/protobuf/ByteString;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 57
    .line 58
    .line 59
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 60
    .line 61
    check-cast v1, Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;

    .line 62
    .line 63
    invoke-static {v1, p0}, Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;->-$$Nest$msetDigest(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;Lcom/android/server/appsearch/protobuf/ByteString;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;

    .line 71
    .line 72
    return-object p0
.end method
