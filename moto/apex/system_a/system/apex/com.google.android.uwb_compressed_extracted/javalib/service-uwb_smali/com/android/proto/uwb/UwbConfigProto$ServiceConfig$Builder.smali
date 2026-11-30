.class public final Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;
.super Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;
.source "UwbConfigProto.java"

# interfaces
.implements Lcom/android/x/uwb/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 542
    invoke-static {}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/proto/uwb/UwbConfigProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setAdfStatus(I)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;
    .registers 3

    .line 754
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 755
    iget-object v0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-static {v0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->-$$Nest$msetAdfStatus(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;I)V

    return-object p0
.end method

.method public setPackageName(Ljava/lang/String;)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;
    .registers 3

    .line 671
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 672
    iget-object v0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-static {v0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->-$$Nest$msetPackageName(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;Ljava/lang/String;)V

    return-object p0
.end method

.method public setSecureBlob(Lcom/android/x/uwb/com/google/protobuf/ByteString;)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;
    .registers 3

    .line 862
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 863
    iget-object v0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-static {v0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->-$$Nest$msetSecureBlob(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;Lcom/android/x/uwb/com/google/protobuf/ByteString;)V

    return-object p0
.end method

.method public setServiceAdfOid(Lcom/android/x/uwb/com/google/protobuf/ByteString;)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;
    .registers 3

    .line 826
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 827
    iget-object v0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-static {v0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->-$$Nest$msetServiceAdfOid(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;Lcom/android/x/uwb/com/google/protobuf/ByteString;)V

    return-object p0
.end method

.method public setServiceAppletId(I)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;
    .registers 3

    .line 790
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 791
    iget-object v0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-static {v0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->-$$Nest$msetServiceAppletId(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;I)V

    return-object p0
.end method

.method public setServiceId(I)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;
    .registers 3

    .line 718
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 719
    iget-object v0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-static {v0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->-$$Nest$msetServiceId(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;I)V

    return-object p0
.end method

.method public setServiceInstanceId(Ljava/lang/String;)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;
    .registers 3

    .line 578
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 579
    iget-object v0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-static {v0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->-$$Nest$msetServiceInstanceId(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;Ljava/lang/String;)V

    return-object p0
.end method

.method public setUid(I)Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig$Builder;
    .registers 3

    .line 625
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 626
    iget-object v0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    invoke-static {v0, p1}, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;->-$$Nest$msetUid(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;I)V

    return-object p0
.end method
