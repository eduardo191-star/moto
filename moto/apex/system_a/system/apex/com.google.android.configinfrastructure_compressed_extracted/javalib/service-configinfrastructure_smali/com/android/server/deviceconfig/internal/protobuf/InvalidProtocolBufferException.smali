.class public Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;
.super Ljava/io/IOException;
.source "InvalidProtocolBufferException.java"


# static fields
.field private static final serialVersionUID:J = -0x166db9773d0dffacL


# instance fields
.field private unfinishedMessage:Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;

.field private wasThrownFromInputStream:Z


# direct methods
.method public constructor <init>(Ljava/io/IOException;)V
    .registers 3

    .line 36
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    .line 20
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->unfinishedMessage:Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 24
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 20
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->unfinishedMessage:Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;

    return-void
.end method

.method static invalidTag()Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 110
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    const-string v1, "Protocol message contained an invalid tag (zero)."

    invoke-direct {v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static invalidUtf8()Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 149
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    const-string v1, "Protocol message had invalid UTF-8."

    invoke-direct {v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static negativeSize()Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 100
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    const-string v1, "CodedInputStream encountered an embedded string or message which claimed to have negative size."

    invoke-direct {v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static parseFailure()Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 145
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    const-string v1, "Failed to parse the message."

    invoke-direct {v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static recursionLimitExceeded()Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 133
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    const-string v1, "Protocol message had too many levels of nesting.  May be malicious.  Use setRecursionLimit() to increase the recursion depth limit."

    invoke-direct {v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static truncatedMessage()Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 92
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    const-string v1, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    invoke-direct {v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method getThrownFromInputStream()Z
    .registers 1

    .line 80
    iget-boolean p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->wasThrownFromInputStream:Z

    return p0
.end method

.method public setUnfinishedMessage(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;)Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->unfinishedMessage:Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;

    return-object p0
.end method
