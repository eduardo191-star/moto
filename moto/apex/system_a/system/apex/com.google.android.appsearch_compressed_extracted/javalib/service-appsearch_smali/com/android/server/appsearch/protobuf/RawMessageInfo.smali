.class public final Lcom/android/server/appsearch/protobuf/RawMessageInfo;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public defaultInstance:Lcom/android/server/appsearch/protobuf/MessageLite;

.field public flags:I

.field public info:Ljava/lang/String;

.field public objects:[Ljava/lang/Object;


# virtual methods
.method public final getSyntax()Lcom/android/server/appsearch/protobuf/ProtoSyntax;
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/protobuf/RawMessageInfo;->flags:I

    .line 2
    .line 3
    and-int/lit8 v0, p0, 0x1

    .line 4
    .line 5
    if-eqz v0, :cond_9

    .line 6
    .line 7
    sget-object p0, Lcom/android/server/appsearch/protobuf/ProtoSyntax;->PROTO2:Lcom/android/server/appsearch/protobuf/ProtoSyntax;

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_9
    const/4 v0, 0x4

    .line 11
    and-int/2addr p0, v0

    .line 12
    if-ne p0, v0, :cond_10

    .line 13
    .line 14
    sget-object p0, Lcom/android/server/appsearch/protobuf/ProtoSyntax;->EDITIONS:Lcom/android/server/appsearch/protobuf/ProtoSyntax;

    .line 15
    .line 16
    return-object p0

    .line 17
    :cond_10
    sget-object p0, Lcom/android/server/appsearch/protobuf/ProtoSyntax;->PROTO3:Lcom/android/server/appsearch/protobuf/ProtoSyntax;

    .line 18
    .line 19
    return-object p0
.end method
