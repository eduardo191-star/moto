.class public abstract Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;
.super Ljava/lang/Object;
.source "AbstractMessageLite.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/MessageLite;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder;,
        Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$InternalOneOfEnum;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<MessageType:",
        "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite<",
        "TMessageType;TBuilderType;>;BuilderType:",
        "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder<",
        "TMessageType;TBuilderType;>;>",
        "Ljava/lang/Object;",
        "Landroid/net/http/internal/com/google/protobuf/MessageLite;"
    }
.end annotation


# instance fields
.field protected blacklist memoizedHashCode:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 34
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;, "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite<TMessageType;TBuilderType;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->memoizedHashCode:I

    return-void
.end method

.method protected static blacklist addAll(Ljava/lang/Iterable;Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;",
            "Ljava/util/List<",
            "-TT;>;)V"
        }
    .end annotation

    .line 125
    .local p0, "values":Ljava/lang/Iterable;, "Ljava/lang/Iterable<TT;>;"
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<-TT;>;"
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 126
    return-void
.end method

.method protected static blacklist checkByteStringIsUtf8(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p0, "byteString"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 119
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->isValidUtf8()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 122
    return-void

    .line 120
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Byte string is not UTF-8."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist getSerializingExceptionMessage(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "target"    # Ljava/lang/String;

    .line 110
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;, "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite<TMessageType;TBuilderType;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Serializing "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 111
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " to a "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " threw an IOException (should never happen)."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 110
    return-object v0
.end method


# virtual methods
.method blacklist getMemoizedSerializedSize()I
    .registers 2

    .line 87
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;, "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite<TMessageType;TBuilderType;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method blacklist getSerializedSize(Landroid/net/http/internal/com/google/protobuf/Schema;)I
    .registers 4
    .param p1, "schema"    # Landroid/net/http/internal/com/google/protobuf/Schema;

    .line 96
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;, "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->getMemoizedSerializedSize()I

    move-result v0

    .line 97
    .local v0, "memoizedSerializedSize":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_e

    .line 98
    invoke-interface {p1, p0}, Landroid/net/http/internal/com/google/protobuf/Schema;->getSerializedSize(Ljava/lang/Object;)I

    move-result v0

    .line 99
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->setMemoizedSerializedSize(I)V

    .line 101
    :cond_e
    return v0
.end method

.method blacklist newUninitializedMessageException()Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;
    .registers 2

    .line 106
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;, "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite<TMessageType;TBuilderType;>;"
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;

    invoke-direct {v0, p0}, Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;-><init>(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V

    return-object v0
.end method

.method blacklist setMemoizedSerializedSize(I)V
    .registers 3
    .param p1, "size"    # I

    .line 91
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;, "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite<TMessageType;TBuilderType;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist toByteArray()[B
    .registers 4

    .line 54
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;, "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite<TMessageType;TBuilderType;>;"
    :try_start_0
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->getSerializedSize()I

    move-result v0

    new-array v0, v0, [B

    .line 55
    .local v0, "result":[B
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->newInstance([B)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    move-result-object v1

    .line 56
    .local v1, "output":Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 57
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->checkNoSpaceLeft()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_10} :catch_11

    .line 58
    return-object v0

    .line 59
    .end local v0    # "result":[B
    .end local v1    # "output":Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    :catch_11
    move-exception v0

    .line 60
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "byte array"

    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->getSerializingExceptionMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public blacklist toByteString()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 4

    .line 43
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;, "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite<TMessageType;TBuilderType;>;"
    :try_start_0
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->getSerializedSize()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->newCodedBuilder(I)Landroid/net/http/internal/com/google/protobuf/ByteString$CodedBuilder;

    move-result-object v0

    .line 44
    .local v0, "out":Landroid/net/http/internal/com/google/protobuf/ByteString$CodedBuilder;
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString$CodedBuilder;->getCodedOutput()Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 45
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString$CodedBuilder;->build()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_13} :catch_14

    return-object v1

    .line 46
    .end local v0    # "out":Landroid/net/http/internal/com/google/protobuf/ByteString$CodedBuilder;
    :catch_14
    move-exception v0

    .line 47
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "ByteString"

    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->getSerializingExceptionMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public blacklist writeDelimitedTo(Ljava/io/OutputStream;)V
    .registers 5
    .param p1, "output"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;, "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->getSerializedSize()I

    move-result v0

    .line 75
    .local v0, "serialized":I
    nop

    .line 77
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v1

    add-int/2addr v1, v0

    .line 76
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computePreferredBufferSize(I)I

    move-result v1

    .line 78
    .local v1, "bufferSize":I
    invoke-static {p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->newInstance(Ljava/io/OutputStream;I)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    move-result-object v2

    .line 79
    .local v2, "codedOutput":Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    invoke-virtual {v2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 80
    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 81
    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->flush()V

    .line 82
    return-void
.end method

.method public blacklist writeTo(Ljava/io/OutputStream;)V
    .registers 4
    .param p1, "output"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;, "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->getSerializedSize()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->computePreferredBufferSize(I)I

    move-result v0

    .line 67
    .local v0, "bufferSize":I
    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->newInstance(Ljava/io/OutputStream;I)Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;

    move-result-object v1

    .line 68
    .local v1, "codedOutput":Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 69
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->flush()V

    .line 70
    return-void
.end method
