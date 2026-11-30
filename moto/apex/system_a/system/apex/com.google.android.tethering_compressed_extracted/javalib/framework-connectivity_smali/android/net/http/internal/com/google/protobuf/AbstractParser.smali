.class public abstract Landroid/net/http/internal/com/google/protobuf/AbstractParser;
.super Ljava/lang/Object;
.source "AbstractParser.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/Parser;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<MessageType::",
        "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
        ">",
        "Ljava/lang/Object;",
        "Landroid/net/http/internal/com/google/protobuf/Parser<",
        "TMessageType;>;"
    }
.end annotation


# static fields
.field private static final blacklist EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 52
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    .line 51
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TMessageType;)TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 43
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    .local p1, "message":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TMessageType;"
    if-eqz p1, :cond_16

    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_16

    .line 44
    :cond_9
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->newUninitializedMessageException(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;

    move-result-object v0

    .line 45
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    .line 46
    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 48
    :cond_16
    :goto_16
    return-object p1
.end method

.method private blacklist newUninitializedMessageException(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TMessageType;)",
            "Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;"
        }
    .end annotation

    .line 29
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    .local p1, "message":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TMessageType;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;

    if-eqz v0, :cond_c

    .line 30
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;->newUninitializedMessageException()Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;

    move-result-object v0

    return-object v0

    .line 32
    :cond_c
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;

    invoke-direct {v0, p1}, Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;-><init>(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V

    return-object v0
.end method


# virtual methods
.method public blacklist parseDelimitedFrom(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 3
    .param p1, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 249
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parseDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 4
    .param p1, "input"    # Ljava/io/InputStream;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 244
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist parseDelimitedFrom(Ljava/io/InputStream;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseDelimitedFrom(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parseDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 3
    .param p1, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 102
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 4
    .param p1, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 97
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 3
    .param p1, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 68
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 4
    .param p1, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 63
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parseFrom(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 3
    .param p1, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 214
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parseFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 4
    .param p1, "input"    # Ljava/io/InputStream;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 209
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parseFrom(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 3
    .param p1, "data"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 126
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom(Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parseFrom(Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 7
    .param p1, "data"    # Ljava/nio/ByteBuffer;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 110
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    :try_start_0
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    .line 111
    .local v0, "input":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    invoke-virtual {p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/MessageLite;
    :try_end_a
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_a} :catch_1b

    .line 113
    .local v1, "message":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TMessageType;"
    const/4 v2, 0x0

    :try_start_b
    invoke-virtual {v0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->checkLastTagWas(I)V
    :try_end_e
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_b .. :try_end_e} :catch_15

    .line 116
    nop

    .line 119
    .end local v0    # "input":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    nop

    .line 121
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0

    .line 114
    .restart local v0    # "input":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    :catch_15
    move-exception v2

    .line 115
    .local v2, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    :try_start_16
    invoke-virtual {v2, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    .end local p0    # "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    .end local p1    # "data":Ljava/nio/ByteBuffer;
    .end local p2    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    throw v3
    :try_end_1b
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_16 .. :try_end_1b} :catch_1b

    .line 117
    .end local v0    # "input":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .end local v1    # "message":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TMessageType;"
    .end local v2    # "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    .restart local p0    # "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    .restart local p1    # "data":Ljava/nio/ByteBuffer;
    .restart local p2    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    :catch_1b
    move-exception v0

    .line 118
    .local v0, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    throw v0
.end method

.method public blacklist parseFrom([B)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 3
    .param p1, "data"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 185
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parseFrom([BII)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 5
    .param p1, "data"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII)TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 174
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parseFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 6
    .param p1, "data"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .param p4, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 168
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->checkMessageInitialized(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parseFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 5
    .param p1, "data"    # [B
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 180
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parseFrom(Ljava/io/InputStream;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parseFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parseFrom(Ljava/nio/ByteBuffer;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parseFrom(Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom(Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parseFrom([B)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom([B)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parseFrom([BII)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom([BII)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parseFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parseFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parseFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public blacklist parsePartialDelimitedFrom(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 3
    .param p1, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 238
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parsePartialDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 6
    .param p1, "input"    # Ljava/io/InputStream;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 223
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    :try_start_0
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v0

    .line 224
    .local v0, "firstByte":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_9

    .line 225
    const/4 v1, 0x0

    return-object v1

    .line 227
    :cond_9
    invoke-static {v0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readRawVarint32(ILjava/io/InputStream;)I

    move-result v1
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_d} :catch_18

    .line 230
    .end local v0    # "firstByte":I
    .local v1, "size":I
    nop

    .line 231
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder$LimitedInputStream;

    invoke-direct {v0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder$LimitedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 232
    .local v0, "limitedInput":Ljava/io/InputStream;
    invoke-virtual {p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v2

    return-object v2

    .line 228
    .end local v0    # "limitedInput":Ljava/io/InputStream;
    .end local v1    # "size":I
    :catch_18
    move-exception v0

    .line 229
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {v1, v0}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public bridge synthetic blacklist parsePartialDelimitedFrom(Ljava/io/InputStream;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialDelimitedFrom(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parsePartialDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public blacklist parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 3
    .param p1, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 91
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 7
    .param p1, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 76
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    :try_start_0
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->newCodedInput()Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    .line 77
    .local v0, "input":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    invoke-virtual {p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/MessageLite;
    :try_end_a
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_a} :catch_16

    .line 79
    .local v1, "message":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TMessageType;"
    const/4 v2, 0x0

    :try_start_b
    invoke-virtual {v0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->checkLastTagWas(I)V
    :try_end_e
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_b .. :try_end_e} :catch_10

    .line 82
    nop

    .line 83
    return-object v1

    .line 80
    :catch_10
    move-exception v2

    .line 81
    .local v2, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    :try_start_11
    invoke-virtual {v2, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    .end local p0    # "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    .end local p1    # "data":Landroid/net/http/internal/com/google/protobuf/ByteString;
    .end local p2    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    throw v3
    :try_end_16
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_11 .. :try_end_16} :catch_16

    .line 84
    .end local v0    # "input":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .end local v1    # "message":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TMessageType;"
    .end local v2    # "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    .restart local p0    # "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    .restart local p1    # "data":Landroid/net/http/internal/com/google/protobuf/ByteString;
    .restart local p2    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    :catch_16
    move-exception v0

    .line 85
    .local v0, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    throw v0
.end method

.method public blacklist parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 3
    .param p1, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 57
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    return-object v0
.end method

.method public blacklist parsePartialFrom(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 3
    .param p1, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 203
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parsePartialFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 7
    .param p1, "input"    # Ljava/io/InputStream;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 191
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    .line 192
    .local v0, "codedInput":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    invoke-virtual {p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 194
    .local v1, "message":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TMessageType;"
    const/4 v2, 0x0

    :try_start_b
    invoke-virtual {v0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->checkLastTagWas(I)V
    :try_end_e
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_b .. :try_end_e} :catch_10

    .line 197
    nop

    .line 198
    return-object v1

    .line 195
    :catch_10
    move-exception v2

    .line 196
    .local v2, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    invoke-virtual {v2, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3
.end method

.method public blacklist parsePartialFrom([B)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 5
    .param p1, "data"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 161
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    array-length v0, p1

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v0, v1}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parsePartialFrom([BII)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 5
    .param p1, "data"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII)TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 150
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist parsePartialFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 9
    .param p1, "data"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .param p4, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 134
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    :try_start_0
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance([BII)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    .line 135
    .local v0, "input":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    invoke-virtual {p0, v0, p4}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/MessageLite;
    :try_end_a
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_a} :catch_16

    .line 137
    .local v1, "message":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TMessageType;"
    const/4 v2, 0x0

    :try_start_b
    invoke-virtual {v0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->checkLastTagWas(I)V
    :try_end_e
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_b .. :try_end_e} :catch_10

    .line 140
    nop

    .line 141
    return-object v1

    .line 138
    :catch_10
    move-exception v2

    .line 139
    .local v2, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    :try_start_11
    invoke-virtual {v2, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    .end local p0    # "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    .end local p1    # "data":[B
    .end local p2    # "off":I
    .end local p3    # "len":I
    .end local p4    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    throw v3
    :try_end_16
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_11 .. :try_end_16} :catch_16

    .line 142
    .end local v0    # "input":Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .end local v1    # "message":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TMessageType;"
    .end local v2    # "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    .restart local p0    # "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    .restart local p1    # "data":[B
    .restart local p2    # "off":I
    .restart local p3    # "len":I
    .restart local p4    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    :catch_16
    move-exception v0

    .line 143
    .local v0, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    throw v0
.end method

.method public blacklist parsePartialFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 5
    .param p1, "data"    # [B
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TMessageType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 156
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parsePartialFrom(Ljava/io/InputStream;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parsePartialFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parsePartialFrom([B)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom([B)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parsePartialFrom([BII)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom([BII)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parsePartialFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist parsePartialFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 25
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractParser;, "Landroid/net/http/internal/com/google/protobuf/AbstractParser<TMessageType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/AbstractParser;->parsePartialFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object p1

    return-object p1
.end method
