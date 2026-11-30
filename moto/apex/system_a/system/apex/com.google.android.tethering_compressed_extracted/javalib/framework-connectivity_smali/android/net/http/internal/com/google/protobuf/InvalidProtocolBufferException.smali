.class public Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
.super Ljava/io/IOException;
.source "InvalidProtocolBufferException.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;
    }
.end annotation


# static fields
.field private static final whitelist serialVersionUID:J = -0x166db9773d0dffacL


# instance fields
.field private blacklist unfinishedMessage:Landroid/net/http/internal/com/google/protobuf/MessageLite;

.field private blacklist wasThrownFromInputStream:Z


# direct methods
.method public constructor blacklist <init>(Ljava/io/IOException;)V
    .registers 3
    .param p1, "e"    # Ljava/io/IOException;

    .line 36
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 20
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->unfinishedMessage:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 37
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/Exception;)V
    .registers 3
    .param p1, "e"    # Ljava/lang/Exception;

    .line 28
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 20
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->unfinishedMessage:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 29
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "description"    # Ljava/lang/String;

    .line 24
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 20
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->unfinishedMessage:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 25
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/io/IOException;)V
    .registers 4
    .param p1, "description"    # Ljava/lang/String;
    .param p2, "e"    # Ljava/io/IOException;

    .line 40
    invoke-direct {p0, p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 20
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->unfinishedMessage:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 41
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 4
    .param p1, "description"    # Ljava/lang/String;
    .param p2, "e"    # Ljava/lang/Exception;

    .line 32
    invoke-direct {p0, p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 20
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->unfinishedMessage:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 33
    return-void
.end method

.method static blacklist invalidEndTag()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 114
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    const-string v1, "Protocol message end-group tag did not match expected tag."

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static blacklist invalidTag()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 110
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    const-string v1, "Protocol message contained an invalid tag (zero)."

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static blacklist invalidUtf8()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 150
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    const-string v1, "Protocol message had invalid UTF-8."

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static blacklist invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;
    .registers 2

    .line 119
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    const-string v1, "Protocol message tag had invalid wire type."

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static blacklist malformedVarint()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 106
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    const-string v1, "CodedInputStream encountered a malformed varint."

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static blacklist negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 100
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    const-string v1, "CodedInputStream encountered an embedded string or message which claimed to have negative size."

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static blacklist parseFailure()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 146
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    const-string v1, "Failed to parse the message."

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static blacklist recursionLimitExceeded()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 133
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    const-string v1, "Protocol message had too many levels of nesting.  May be malicious.  Use setRecursionLimit() to increase the recursion depth limit."

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static blacklist sizeLimitExceeded()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 139
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    const-string v1, "Protocol message was too large.  May be malicious.  Use CodedInputStream.setSizeLimit() to increase the size limit. If reading multiple messages, consider resetting the counter between each message using CodedInputStream.resetSizeCounter()."

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static blacklist truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 92
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    const-string v1, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method blacklist getThrownFromInputStream()Z
    .registers 2

    .line 80
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->wasThrownFromInputStream:Z

    return v0
.end method

.method public blacklist getUnfinishedMessage()Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 2

    .line 58
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->unfinishedMessage:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    return-object v0
.end method

.method blacklist setThrownFromInputStream()V
    .registers 2

    .line 72
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->wasThrownFromInputStream:Z

    .line 73
    return-void
.end method

.method public blacklist setUnfinishedMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    .registers 2
    .param p1, "unfinishedMessage"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 50
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->unfinishedMessage:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 51
    return-object p0
.end method

.method public blacklist unwrapIOException()Ljava/io/IOException;
    .registers 2

    .line 88
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    instance-of v0, v0, Ljava/io/IOException;

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    check-cast v0, Ljava/io/IOException;

    goto :goto_10

    :cond_f
    move-object v0, p0

    :goto_10
    return-object v0
.end method
