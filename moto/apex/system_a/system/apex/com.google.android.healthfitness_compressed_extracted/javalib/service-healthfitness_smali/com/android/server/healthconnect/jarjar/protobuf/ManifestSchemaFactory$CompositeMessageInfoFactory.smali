.class public final Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/jarjar/protobuf/MessageInfoFactory;


# instance fields
.field public factories:[Lcom/android/server/healthconnect/jarjar/protobuf/MessageInfoFactory;


# virtual methods
.method public final isSupported(Ljava/lang/Class;)Z
    .registers 6

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;->factories:[Lcom/android/server/healthconnect/jarjar/protobuf/MessageInfoFactory;

    .line 2
    .line 3
    array-length v0, p0

    .line 4
    const/4 v1, 0x0

    .line 5
    move v2, v1

    .line 6
    :goto_5
    if-ge v2, v0, :cond_14

    .line 7
    .line 8
    aget-object v3, p0, v2

    .line 9
    .line 10
    invoke-interface {v3, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageInfoFactory;->isSupported(Ljava/lang/Class;)Z

    .line 11
    .line 12
    .line 13
    move-result v3

    .line 14
    if-eqz v3, :cond_11

    .line 15
    .line 16
    const/4 p0, 0x1

    .line 17
    return p0

    .line 18
    :cond_11
    add-int/lit8 v2, v2, 0x1

    .line 19
    .line 20
    goto :goto_5

    .line 21
    :cond_14
    return v1
.end method

.method public final messageInfoFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;
    .registers 6

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;->factories:[Lcom/android/server/healthconnect/jarjar/protobuf/MessageInfoFactory;

    .line 2
    .line 3
    array-length v0, p0

    .line 4
    const/4 v1, 0x0

    .line 5
    :goto_4
    if-ge v1, v0, :cond_16

    .line 6
    .line 7
    aget-object v2, p0, v1

    .line 8
    .line 9
    invoke-interface {v2, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageInfoFactory;->isSupported(Ljava/lang/Class;)Z

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    if-eqz v3, :cond_13

    .line 14
    .line 15
    invoke-interface {v2, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageInfoFactory;->messageInfoFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0

    .line 20
    :cond_13
    add-int/lit8 v1, v1, 0x1

    .line 21
    .line 22
    goto :goto_4

    .line 23
    :cond_16
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 24
    .line 25
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    const-string v0, "No factory is available for message type: "

    .line 30
    .line 31
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    throw p0
.end method
