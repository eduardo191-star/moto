.class public final Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final HAS_UNSAFE_ARRAY_OPERATIONS:Z

.field public static final logger:Ljava/util/logging/Logger;


# instance fields
.field public buffer:[B

.field public limit:I

.field public position:I

.field public wrapper:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    const-class v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    sput-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 12
    .line 13
    sget-boolean v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->HAS_UNSAFE_ARRAY_OPERATIONS:Z

    .line 14
    .line 15
    sput-boolean v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->HAS_UNSAFE_ARRAY_OPERATIONS:Z

    .line 16
    .line 17
    return-void
.end method

.method public static computeBytesSize(ILcom/android/server/healthconnect/jarjar/protobuf/ByteString;)I
    .registers 3

    .line 1
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->size()I

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    add-int/2addr v0, p1

    .line 14
    add-int/2addr v0, p0

    .line 15
    return v0
.end method

.method public static computeSInt32SizeNoTag(I)I
    .registers 2

    .line 1
    shl-int/lit8 v0, p0, 0x1

    .line 2
    .line 3
    shr-int/lit8 p0, p0, 0x1f

    .line 4
    .line 5
    xor-int/2addr p0, v0

    .line 6
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    return p0
.end method

.method public static computeSInt64SizeNoTag(J)I
    .registers 5

    .line 1
    const/4 v0, 0x1

    .line 2
    shl-long v0, p0, v0

    .line 3
    .line 4
    const/16 v2, 0x3f

    .line 5
    .line 6
    shr-long/2addr p0, v2

    .line 7
    xor-long/2addr p0, v0

    .line 8
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    return p0
.end method

.method public static computeStringSizeNoTag(Ljava/lang/String;)I
    .registers 2

    .line 1
    :try_start_0
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->encodedLength(Ljava/lang/String;)I

    .line 2
    .line 3
    .line 4
    move-result p0
    :try_end_4
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$UnpairedSurrogateException; {:try_start_0 .. :try_end_4} :catch_5

    .line 5
    goto :goto_c

    .line 6
    :catch_5
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    array-length p0, p0

    .line 13
    :goto_c
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    add-int/2addr v0, p0

    .line 18
    return v0
.end method

.method public static computeTagSize(I)I
    .registers 1

    .line 1
    shl-int/lit8 p0, p0, 0x3

    .line 2
    .line 3
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public static computeUInt32SizeNoTag(I)I
    .registers 1

    .line 1
    invoke-static {p0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    mul-int/lit8 p0, p0, 0x9

    .line 6
    .line 7
    rsub-int p0, p0, 0x160

    .line 8
    .line 9
    ushr-int/lit8 p0, p0, 0x6

    .line 10
    .line 11
    return p0
.end method

.method public static computeUInt64SizeNoTag(J)I
    .registers 2

    .line 1
    invoke-static {p0, p1}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    mul-int/lit8 p0, p0, 0x9

    .line 6
    .line 7
    rsub-int p0, p0, 0x280

    .line 8
    .line 9
    ushr-int/lit8 p0, p0, 0x6

    .line 10
    .line 11
    return p0
.end method

.method public static newInstance([B)Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;
    .registers 5

    .line 1
    array-length v0, p0

    .line 2
    new-instance v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 3
    .line 4
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    array-length v2, p0

    .line 8
    sub-int/2addr v2, v0

    .line 9
    or-int/2addr v2, v0

    .line 10
    if-ltz v2, :cond_16

    .line 11
    .line 12
    iput-object p0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    .line 13
    .line 14
    const/4 p0, 0x0

    .line 15
    iput p0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 16
    .line 17
    iput v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    return-object v1

    .line 23
    :cond_16
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 24
    .line 25
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 26
    .line 27
    array-length p0, p0

    .line 28
    new-instance v2, Ljava/lang/StringBuilder;

    .line 29
    .line 30
    const-string v3, "Array range is invalid. Buffer.length="

    .line 31
    .line 32
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    const-string p0, ", offset=0, length="

    .line 39
    .line 40
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-direct {v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    throw v1
.end method


# virtual methods
.method public final write(B)V
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 2
    .line 3
    :try_start_2
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B
    :try_end_4
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2 .. :try_end_4} :catch_e

    .line 4
    .line 5
    add-int/lit8 v2, v0, 0x1

    .line 6
    .line 7
    :try_start_6
    aput-byte p1, v1, v0
    :try_end_8
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_6 .. :try_end_8} :catch_b

    .line 8
    .line 9
    iput v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 10
    .line 11
    return-void

    .line 12
    :catch_b
    move-exception p1

    .line 13
    move v0, v2

    .line 14
    goto :goto_f

    .line 15
    :catch_e
    move-exception p1

    .line 16
    :goto_f
    new-instance v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;

    .line 17
    .line 18
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    .line 19
    .line 20
    const/4 v2, 0x1

    .line 21
    invoke-direct {v1, v0, p0, v2, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    .line 22
    .line 23
    .line 24
    throw v1
.end method

.method public final write([BII)V
    .registers 6

    .line 25
    :try_start_0
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_7
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_7} :catch_d

    .line 26
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    return-void

    :catch_d
    move-exception p1

    .line 27
    new-instance p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    invoke-direct {p2, v0, p0, p3, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw p2
.end method

.method public final writeBytesNoTag(Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;)V
    .registers 4

    .line 1
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 6
    .line 7
    .line 8
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$LiteralByteString;

    .line 9
    .line 10
    iget-object v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 11
    .line 12
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$LiteralByteString;->size()I

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    invoke-virtual {p0, v0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->write([BII)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final writeFixed32(II)V
    .registers 4

    .line 1
    const/4 v0, 0x5

    .line 2
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32NoTag(I)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final writeFixed32NoTag(I)V
    .registers 7

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    :try_start_3
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    .line 5
    .line 6
    int-to-byte v3, p1

    .line 7
    aput-byte v3, v2, v0

    .line 8
    .line 9
    add-int/lit8 v3, v0, 0x1

    .line 10
    .line 11
    shr-int/lit8 v4, p1, 0x8

    .line 12
    .line 13
    int-to-byte v4, v4

    .line 14
    aput-byte v4, v2, v3

    .line 15
    .line 16
    add-int/lit8 v3, v0, 0x2

    .line 17
    .line 18
    shr-int/lit8 v4, p1, 0x10

    .line 19
    .line 20
    int-to-byte v4, v4

    .line 21
    aput-byte v4, v2, v3

    .line 22
    .line 23
    add-int/lit8 v3, v0, 0x3

    .line 24
    .line 25
    shr-int/lit8 p1, p1, 0x18

    .line 26
    .line 27
    int-to-byte p1, p1

    .line 28
    aput-byte p1, v2, v3
    :try_end_1d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3 .. :try_end_1d} :catch_21

    .line 29
    .line 30
    add-int/2addr v0, v1

    .line 31
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 32
    .line 33
    return-void

    .line 34
    :catch_21
    move-exception p1

    .line 35
    new-instance v2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;

    .line 36
    .line 37
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    .line 38
    .line 39
    invoke-direct {v2, v0, p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    .line 40
    .line 41
    .line 42
    throw v2
.end method

.method public final writeFixed64(IJ)V
    .registers 5

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64NoTag(J)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final writeFixed64NoTag(J)V
    .registers 9

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 2
    .line 3
    const/16 v1, 0x8

    .line 4
    .line 5
    :try_start_4
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    .line 6
    .line 7
    long-to-int v3, p1

    .line 8
    int-to-byte v3, v3

    .line 9
    aput-byte v3, v2, v0

    .line 10
    .line 11
    add-int/lit8 v3, v0, 0x1

    .line 12
    .line 13
    shr-long v4, p1, v1

    .line 14
    .line 15
    long-to-int v4, v4

    .line 16
    int-to-byte v4, v4

    .line 17
    aput-byte v4, v2, v3

    .line 18
    .line 19
    add-int/lit8 v3, v0, 0x2

    .line 20
    .line 21
    const/16 v4, 0x10

    .line 22
    .line 23
    shr-long v4, p1, v4

    .line 24
    .line 25
    long-to-int v4, v4

    .line 26
    int-to-byte v4, v4

    .line 27
    aput-byte v4, v2, v3

    .line 28
    .line 29
    add-int/lit8 v3, v0, 0x3

    .line 30
    .line 31
    const/16 v4, 0x18

    .line 32
    .line 33
    shr-long v4, p1, v4

    .line 34
    .line 35
    long-to-int v4, v4

    .line 36
    int-to-byte v4, v4

    .line 37
    aput-byte v4, v2, v3

    .line 38
    .line 39
    add-int/lit8 v3, v0, 0x4

    .line 40
    .line 41
    const/16 v4, 0x20

    .line 42
    .line 43
    shr-long v4, p1, v4

    .line 44
    .line 45
    long-to-int v4, v4

    .line 46
    int-to-byte v4, v4

    .line 47
    aput-byte v4, v2, v3

    .line 48
    .line 49
    add-int/lit8 v3, v0, 0x5

    .line 50
    .line 51
    const/16 v4, 0x28

    .line 52
    .line 53
    shr-long v4, p1, v4

    .line 54
    .line 55
    long-to-int v4, v4

    .line 56
    int-to-byte v4, v4

    .line 57
    aput-byte v4, v2, v3

    .line 58
    .line 59
    add-int/lit8 v3, v0, 0x6

    .line 60
    .line 61
    const/16 v4, 0x30

    .line 62
    .line 63
    shr-long v4, p1, v4

    .line 64
    .line 65
    long-to-int v4, v4

    .line 66
    int-to-byte v4, v4

    .line 67
    aput-byte v4, v2, v3

    .line 68
    .line 69
    add-int/lit8 v3, v0, 0x7

    .line 70
    .line 71
    const/16 v4, 0x38

    .line 72
    .line 73
    shr-long/2addr p1, v4

    .line 74
    long-to-int p1, p1

    .line 75
    int-to-byte p1, p1

    .line 76
    aput-byte p1, v2, v3
    :try_end_4d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_4 .. :try_end_4d} :catch_51

    .line 77
    .line 78
    add-int/2addr v0, v1

    .line 79
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 80
    .line 81
    return-void

    .line 82
    :catch_51
    move-exception p1

    .line 83
    new-instance p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;

    .line 84
    .line 85
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    .line 86
    .line 87
    invoke-direct {p2, v0, p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    .line 88
    .line 89
    .line 90
    throw p2
.end method

.method public final writeInt32(II)V
    .registers 4

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32NoTag(I)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final writeInt32NoTag(I)V
    .registers 4

    .line 1
    if-ltz p1, :cond_6

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 4
    .line 5
    .line 6
    return-void

    .line 7
    :cond_6
    int-to-long v0, p1

    .line 8
    invoke-virtual {p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final writeStringNoTag(Ljava/lang/String;)V
    .registers 8

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 6
    .line 7
    :try_start_6
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    mul-int/lit8 v3, v3, 0x3

    .line 12
    .line 13
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 14
    .line 15
    .line 16
    move-result v3

    .line 17
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 18
    .line 19
    .line 20
    move-result v4

    .line 21
    invoke-static {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 22
    .line 23
    .line 24
    move-result v4

    .line 25
    if-ne v4, v3, :cond_32

    .line 26
    .line 27
    add-int v3, v2, v4

    .line 28
    .line 29
    iput v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 30
    .line 31
    sub-int/2addr v0, v3

    .line 32
    sget-object v5, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->processor:Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;

    .line 33
    .line 34
    invoke-virtual {v5, p1, v1, v3, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->encodeUtf8(Ljava/lang/String;[BII)I

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    iput v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 39
    .line 40
    sub-int v1, v0, v2

    .line 41
    .line 42
    sub-int/2addr v1, v4

    .line 43
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 44
    .line 45
    .line 46
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 47
    .line 48
    return-void

    .line 49
    :catch_30
    move-exception v0

    .line 50
    goto :goto_4c

    .line 51
    :cond_32
    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->encodedLength(Ljava/lang/String;)I

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 56
    .line 57
    .line 58
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 59
    .line 60
    sub-int/2addr v0, v3

    .line 61
    sget-object v4, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->processor:Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;

    .line 62
    .line 63
    invoke-virtual {v4, p1, v1, v3, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->encodeUtf8(Ljava/lang/String;[BII)I

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I
    :try_end_44
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$UnpairedSurrogateException; {:try_start_6 .. :try_end_44} :catch_30
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_6 .. :try_end_44} :catch_45

    .line 68
    .line 69
    return-void

    .line 70
    :catch_45
    move-exception p0

    .line 71
    new-instance p1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;

    .line 72
    .line 73
    invoke-direct {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    .line 74
    .line 75
    .line 76
    throw p1

    .line 77
    :goto_4c
    iput v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 78
    .line 79
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->logger:Ljava/util/logging/Logger;

    .line 80
    .line 81
    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    .line 82
    .line 83
    const-string v3, "Converting ill-formed UTF-16. Your Protocol Buffer will not round trip correctly!"

    .line 84
    .line 85
    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 86
    .line 87
    .line 88
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 89
    .line 90
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    :try_start_5d
    array-length v0, p1

    .line 95
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 96
    .line 97
    .line 98
    array-length v0, p1

    .line 99
    const/4 v1, 0x0

    .line 100
    invoke-virtual {p0, p1, v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->write([BII)V
    :try_end_66
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_5d .. :try_end_66} :catch_67

    .line 101
    .line 102
    .line 103
    return-void

    .line 104
    :catch_67
    move-exception p0

    .line 105
    new-instance p1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;

    .line 106
    .line 107
    invoke-direct {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    .line 108
    .line 109
    .line 110
    throw p1
.end method

.method public final writeTag(II)V
    .registers 3

    .line 1
    shl-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    or-int/2addr p1, p2

    .line 4
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final writeUInt32(II)V
    .registers 4

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final writeUInt32NoTag(I)V
    .registers 6

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 2
    .line 3
    :goto_2
    and-int/lit8 v1, p1, -0x80

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    .line 6
    .line 7
    if-nez v1, :cond_12

    .line 8
    .line 9
    add-int/lit8 v1, v0, 0x1

    .line 10
    .line 11
    int-to-byte p1, p1

    .line 12
    :try_start_b
    aput-byte p1, v2, v0
    :try_end_d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_b .. :try_end_d} :catch_10

    .line 13
    .line 14
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 15
    .line 16
    return-void

    .line 17
    :catch_10
    move-exception p1

    .line 18
    goto :goto_1d

    .line 19
    :cond_12
    add-int/lit8 v1, v0, 0x1

    .line 20
    .line 21
    or-int/lit16 v3, p1, 0x80

    .line 22
    .line 23
    int-to-byte v3, v3

    .line 24
    :try_start_17
    aput-byte v3, v2, v0
    :try_end_19
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_17 .. :try_end_19} :catch_10

    .line 25
    .line 26
    ushr-int/lit8 p1, p1, 0x7

    .line 27
    .line 28
    move v0, v1

    .line 29
    goto :goto_2

    .line 30
    :goto_1d
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;

    .line 31
    .line 32
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    .line 33
    .line 34
    const/4 v2, 0x1

    .line 35
    invoke-direct {v0, v1, p0, v2, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    .line 36
    .line 37
    .line 38
    throw v0
.end method

.method public final writeUInt64(IJ)V
    .registers 5

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final writeUInt64NoTag(J)V
    .registers 14

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 6
    .line 7
    sget-boolean v3, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->HAS_UNSAFE_ARRAY_OPERATIONS:Z

    .line 8
    .line 9
    const/4 v4, 0x7

    .line 10
    const-wide/16 v5, 0x0

    .line 11
    .line 12
    const-wide/16 v7, -0x80

    .line 13
    .line 14
    if-eqz v3, :cond_31

    .line 15
    .line 16
    sub-int v3, v0, v2

    .line 17
    .line 18
    const/16 v9, 0xa

    .line 19
    .line 20
    if-lt v3, v9, :cond_31

    .line 21
    .line 22
    :goto_15
    and-long v9, p1, v7

    .line 23
    .line 24
    cmp-long v0, v9, v5

    .line 25
    .line 26
    if-nez v0, :cond_24

    .line 27
    .line 28
    add-int/lit8 v0, v2, 0x1

    .line 29
    .line 30
    int-to-long v2, v2

    .line 31
    long-to-int p1, p1

    .line 32
    int-to-byte p1, p1

    .line 33
    invoke-static {v1, v2, v3, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 34
    .line 35
    .line 36
    goto :goto_3e

    .line 37
    :cond_24
    add-int/lit8 v0, v2, 0x1

    .line 38
    .line 39
    int-to-long v2, v2

    .line 40
    long-to-int v9, p1

    .line 41
    or-int/lit16 v9, v9, 0x80

    .line 42
    .line 43
    int-to-byte v9, v9

    .line 44
    invoke-static {v1, v2, v3, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 45
    .line 46
    .line 47
    ushr-long/2addr p1, v4

    .line 48
    move v2, v0

    .line 49
    goto :goto_15

    .line 50
    :cond_31
    :goto_31
    and-long v9, p1, v7

    .line 51
    .line 52
    cmp-long v3, v9, v5

    .line 53
    .line 54
    if-nez v3, :cond_43

    .line 55
    .line 56
    add-int/lit8 v3, v2, 0x1

    .line 57
    .line 58
    long-to-int p1, p1

    .line 59
    int-to-byte p1, p1

    .line 60
    :try_start_3b
    aput-byte p1, v1, v2
    :try_end_3d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3b .. :try_end_3d} :catch_41

    .line 61
    .line 62
    move v0, v3

    .line 63
    :goto_3e
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 64
    .line 65
    return-void

    .line 66
    :catch_41
    move-exception p0

    .line 67
    goto :goto_4e

    .line 68
    :cond_43
    add-int/lit8 v3, v2, 0x1

    .line 69
    .line 70
    long-to-int v9, p1

    .line 71
    or-int/lit16 v9, v9, 0x80

    .line 72
    .line 73
    int-to-byte v9, v9

    .line 74
    :try_start_49
    aput-byte v9, v1, v2
    :try_end_4b
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_49 .. :try_end_4b} :catch_41

    .line 75
    .line 76
    ushr-long/2addr p1, v4

    .line 77
    move v2, v3

    .line 78
    goto :goto_31

    .line 79
    :goto_4e
    new-instance p1, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;

    .line 80
    .line 81
    const/4 p2, 0x1

    .line 82
    invoke-direct {p1, v3, v0, p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    .line 83
    .line 84
    .line 85
    throw p1
.end method
