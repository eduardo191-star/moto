.class public final Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;
.super Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;
.source "UwbConfigProto.java"

# interfaces
.implements Lcom/android/x/uwb/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1227
    invoke-static {}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/proto/uwb/UwbConfigProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addServiceConfig(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;)Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;
    .registers 3

    .line 1311
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1312
    iget-object v0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    invoke-static {v0, p1}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->-$$Nest$maddServiceConfig(Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;)V

    return-object p0
.end method

.method public setVersion(I)Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;
    .registers 3

    .line 1253
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1254
    iget-object v0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    invoke-static {v0, p1}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->-$$Nest$msetVersion(Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;I)V

    return-object p0
.end method
