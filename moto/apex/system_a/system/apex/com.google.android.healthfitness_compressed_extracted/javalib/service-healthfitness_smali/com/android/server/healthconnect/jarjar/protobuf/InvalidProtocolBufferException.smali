.class public Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;
.super Ljava/io/IOException;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x166db9773d0dffacL


# instance fields
.field private unfinishedMessage:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

.field private wasThrownFromInputStream:Z


# direct methods
.method public constructor <init>(Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;)V
    .registers 3

    const-string v0, "Unable to parse map entry."

    .line 14
    invoke-direct {p0, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    .line 15
    iput-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->unfinishedMessage:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    return-void
.end method

.method public constructor <init>(Ljava/io/IOException;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-direct {p0, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6
    .line 7
    .line 8
    const/4 p1, 0x0

    .line 9
    iput-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->unfinishedMessage:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 10
    .line 11
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 12
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 13
    iput-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->unfinishedMessage:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    return-void
.end method

.method public static invalidTag()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 2
    .line 3
    const-string v1, "Protocol message contained an invalid tag (zero)."

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public static invalidUtf8()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 2
    .line 3
    const-string v1, "Protocol message had invalid UTF-8."

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public static invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 2
    .line 3
    const-string v1, "Protocol message tag had invalid wire type."

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public static malformedVarint()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 2
    .line 3
    const-string v1, "CodedInputStream encountered a malformed varint."

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public static negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 2
    .line 3
    const-string v1, "CodedInputStream encountered an embedded string or message which claimed to have negative size."

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public static parseFailure()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 2
    .line 3
    const-string v1, "Failed to parse the message."

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public static truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 2
    .line 3
    const-string v1, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method


# virtual methods
.method public final getThrownFromInputStream()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->wasThrownFromInputStream:Z

    .line 2
    .line 3
    return p0
.end method

.method public final setThrownFromInputStream()V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->wasThrownFromInputStream:Z

    .line 3
    .line 4
    return-void
.end method

.method public final setUnfinishedMessage(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->unfinishedMessage:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 2
    .line 3
    return-void
.end method
