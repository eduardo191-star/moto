.class public final Lcom/android/server/appsearch/icing/proto/ResultSpecProto$Builder;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# virtual methods
.method public final addResultGroupings(Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping$Builder;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 5
    .line 6
    check-cast p0, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 7
    .line 8
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    check-cast p1, Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping;

    .line 13
    .line 14
    invoke-static {p0, p1}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->-$$Nest$maddResultGroupings(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto$ResultGrouping;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method
