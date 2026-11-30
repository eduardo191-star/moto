.class public final Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# direct methods
.method public static mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;
    .registers 5

    .line 1
    invoke-static {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 6
    .line 7
    move-object v1, v0

    .line 8
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;

    .line 9
    .line 10
    iget-boolean v1, v1, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;->isMutable:Z

    .line 11
    .line 12
    if-nez v1, :cond_1f

    .line 13
    .line 14
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-nez v1, :cond_16

    .line 19
    .line 20
    const/16 v1, 0xa

    .line 21
    .line 22
    goto :goto_18

    .line 23
    :cond_16
    mul-int/lit8 v1, v1, 0x2

    .line 24
    .line 25
    :goto_18
    invoke-interface {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-static {p0, p1, p2, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    :cond_1f
    return-object v0
.end method
