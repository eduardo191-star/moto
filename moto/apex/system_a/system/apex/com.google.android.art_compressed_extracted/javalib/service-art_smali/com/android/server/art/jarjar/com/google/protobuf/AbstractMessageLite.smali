.class public abstract Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;
.super Ljava/lang/Object;
.source "AbstractMessageLite.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;
    }
.end annotation


# instance fields
.field protected memoizedHashCode:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->memoizedHashCode:I

    return-void
.end method

.method protected static addAll(Ljava/lang/Iterable;Ljava/util/List;)V
    .registers 2

    .line 123
    invoke-static {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    return-void
.end method

.method protected static checkByteStringIsUtf8(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 2

    .line 111
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->isValidUtf8()Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 112
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Byte string is not UTF-8."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getSerializingExceptionMessage(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Serializing "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " to a "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " threw an IOException (should never happen)."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method abstract getSerializedSize(Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I
.end method

.method newUninitializedMessageException()Lcom/android/server/art/jarjar/com/google/protobuf/UninitializedMessageException;
    .registers 2

    .line 98
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/UninitializedMessageException;

    invoke-direct {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UninitializedMessageException;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V

    return-object v0
.end method

.method public toByteArray()[B
    .registers 4

    .line 46
    :try_start_0
    invoke-interface {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v0

    new-array v0, v0, [B

    .line 47
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->newInstance([B)Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    move-result-object v1

    .line 48
    invoke-interface {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;->writeTo(Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;)V

    .line 49
    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->checkNoSpaceLeft()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v0

    :catch_11
    move-exception v0

    .line 52
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "byte array"

    invoke-direct {p0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->getSerializingExceptionMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public writeTo(Ljava/io/OutputStream;)V
    .registers 3

    .line 58
    invoke-interface {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computePreferredBufferSize(I)I

    move-result v0

    .line 59
    invoke-static {p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->newInstance(Ljava/io/OutputStream;I)Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;

    move-result-object p1

    .line 60
    invoke-interface {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;->writeTo(Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;)V

    .line 61
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->flush()V

    return-void
.end method
