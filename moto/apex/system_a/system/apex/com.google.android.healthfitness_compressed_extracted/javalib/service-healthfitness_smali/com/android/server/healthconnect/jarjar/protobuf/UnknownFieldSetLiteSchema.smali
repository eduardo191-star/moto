.class public final Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;
.super Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# virtual methods
.method public final getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;
    .registers 3

    .line 1
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    iget-object p0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 4
    .line 5
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 6
    .line 7
    if-ne p0, v0, :cond_e

    .line 8
    .line 9
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    iput-object p0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 14
    .line 15
    :cond_e
    return-object p0
.end method
