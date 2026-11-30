.class final Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$BoundedByteString;
.super Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$LiteralByteString;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BoundedByteString"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final bytesLength:I

.field private final bytesOffset:I


# direct methods
.method public constructor <init>([BII)V
    .registers 5

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$LiteralByteString;-><init>([B)V

    .line 2
    .line 3
    .line 4
    add-int v0, p2, p3

    .line 5
    .line 6
    array-length p1, p1

    .line 7
    invoke-static {p2, v0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->checkRange(III)I

    .line 8
    .line 9
    .line 10
    iput p2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$BoundedByteString;->bytesOffset:I

    .line 11
    .line 12
    iput p3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$BoundedByteString;->bytesLength:I

    .line 13
    .line 14
    return-void
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    new-instance p0, Ljava/io/InvalidObjectException;

    .line 2
    .line 3
    const-string p1, "BoundedByteStream instances are not to be serialized directly"

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method


# virtual methods
.method public final byteAt(I)B
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$BoundedByteString;->bytesLength:I

    .line 2
    .line 3
    add-int/lit8 v1, p1, 0x1

    .line 4
    .line 5
    sub-int v1, v0, v1

    .line 6
    .line 7
    or-int/2addr v1, p1

    .line 8
    if-gez v1, :cond_3b

    .line 9
    .line 10
    if-gez p1, :cond_1f

    .line 11
    .line 12
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    .line 13
    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    const-string v1, "Index < 0: "

    .line 17
    .line 18
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    invoke-direct {p0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    throw p0

    .line 32
    :cond_1f
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    .line 33
    .line 34
    new-instance v1, Ljava/lang/StringBuilder;

    .line 35
    .line 36
    const-string v2, "Index > length: "

    .line 37
    .line 38
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    const-string p1, ", "

    .line 45
    .line 46
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    invoke-direct {p0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    throw p0

    .line 60
    :cond_3b
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 61
    .line 62
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$BoundedByteString;->bytesOffset:I

    .line 63
    .line 64
    add-int/2addr p0, p1

    .line 65
    aget-byte p0, v0, p0

    .line 66
    .line 67
    return p0
.end method

.method public final getOffsetIntoBytes()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$BoundedByteString;->bytesOffset:I

    .line 2
    .line 3
    return p0
.end method

.method public final internalByteAt(I)B
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 2
    .line 3
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$BoundedByteString;->bytesOffset:I

    .line 4
    .line 5
    add-int/2addr p0, p1

    .line 6
    aget-byte p0, v0, p0

    .line 7
    .line 8
    return p0
.end method

.method public final size()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$BoundedByteString;->bytesLength:I

    .line 2
    .line 3
    return p0
.end method

.method public writeReplace()Ljava/lang/Object;
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$BoundedByteString;->bytesLength:I

    .line 2
    .line 3
    if-nez v0, :cond_7

    .line 4
    .line 5
    sget-object p0, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    .line 6
    .line 7
    goto :goto_12

    .line 8
    :cond_7
    new-array v1, v0, [B

    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 11
    .line 12
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$BoundedByteString;->bytesOffset:I

    .line 13
    .line 14
    const/4 v3, 0x0

    .line 15
    invoke-static {v2, p0, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 16
    .line 17
    .line 18
    move-object p0, v1

    .line 19
    :goto_12
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$LiteralByteString;

    .line 20
    .line 21
    invoke-direct {v0, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$LiteralByteString;-><init>([B)V

    .line 22
    .line 23
    .line 24
    return-object v0
.end method
