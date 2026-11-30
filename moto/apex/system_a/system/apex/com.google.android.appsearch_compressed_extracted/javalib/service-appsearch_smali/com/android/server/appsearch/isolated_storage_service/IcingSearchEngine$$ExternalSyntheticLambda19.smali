.class public final synthetic Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda19;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda19;->$r8$classId:I

    .line 2
    .line 3
    check-cast p1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 4
    .line 5
    packed-switch p0, :pswitch_data_32

    .line 6
    .line 7
    .line 8
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto$Builder;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 13
    .line 14
    .line 15
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 16
    .line 17
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;

    .line 18
    .line 19
    invoke-static {v0, p1}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;

    .line 27
    .line 28
    return-object p0

    .line 29
    :pswitch_1c
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BatchGetResultProto$Builder;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 34
    .line 35
    .line 36
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 37
    .line 38
    check-cast v0, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 39
    .line 40
    invoke-static {v0, p1}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 48
    .line 49
    return-object p0

    .line 50
    nop

    .line 51
    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_1c
    .end packed-switch
.end method
