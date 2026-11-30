.class Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;
.source "CodedOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ArrayEncoder"
.end annotation


# instance fields
.field private final buffer:[B

.field private final limit:I

.field private final offset:I

.field private position:I


# direct methods
.method constructor <init>([BII)V
    .registers 7

    const/4 v0, 0x0

    .line 1142
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$1;)V

    if-eqz p1, :cond_35

    or-int v0, p2, p3

    .line 1146
    array-length v1, p1

    add-int v2, p2, p3

    sub-int/2addr v1, v2

    or-int/2addr v0, v1

    if-ltz v0, :cond_18

    .line 1152
    iput-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    .line 1153
    iput p2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->offset:I

    .line 1154
    iput p2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1155
    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    return-void

    .line 1147
    :cond_18
    new-instance p0, Ljava/lang/IllegalArgumentException;

    array-length p1, p1

    .line 1150
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    .line 1148
    const-string p2, "Array range is invalid. Buffer.length=%d, offset=%d, length=%d"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1144
    :cond_35
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "buffer"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public flush()V
    .registers 1

    .line 0
    return-void
.end method

.method public final spaceLeft()I
    .registers 2

    .line 1473
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public final write(B)V
    .registers 5

    .line 1304
    :try_start_0
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    aput-byte p1, v0, v1
    :try_end_a
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception p1

    .line 1306
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1307
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, p0, v2}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "Pos: %d, limit: %d, len: %d"

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final write([BII)V
    .registers 6

    .line 1402
    :try_start_0
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1403
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I
    :try_end_c
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception p1

    .line 1405
    new-instance p2, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1406
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {v0, p0, p3}, [Ljava/lang/Object;

    move-result-object p0

    const-string p3, "Pos: %d, limit: %d, len: %d"

    invoke-static {p3, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public final writeBool(IZ)V
    .registers 4

    const/4 v0, 0x0

    .line 1195
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    int-to-byte p1, p2

    .line 1196
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->write(B)V

    return-void
.end method

.method public final writeBytes(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 4

    const/4 v0, 0x2

    .line 1207
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1208
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeBytesNoTag(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    return-void
.end method

.method public final writeBytesNoTag(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 3

    .line 1234
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1235
    invoke-virtual {p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->writeTo(Lcom/android/server/art/jarjar/com/google/protobuf/ByteOutput;)V

    return-void
.end method

.method public final writeFixed32(II)V
    .registers 4

    const/4 v0, 0x5

    .line 1177
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1178
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32NoTag(I)V

    return-void
.end method

.method public final writeFixed32NoTag(I)V
    .registers 7

    .line 1342
    :try_start_0
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    and-int/lit16 v3, p1, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v1

    add-int/lit8 v3, v1, 0x2

    .line 1343
    iput v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    shr-int/lit8 v4, p1, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v0, v2

    add-int/lit8 v2, v1, 0x3

    .line 1344
    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    shr-int/lit8 v4, p1, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v0, v3

    add-int/lit8 v1, v1, 0x4

    .line 1345
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    shr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    aput-byte p1, v0, v2
    :try_end_2e
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p1

    .line 1347
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1348
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, p0, v2}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "Pos: %d, limit: %d, len: %d"

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final writeFixed64(IJ)V
    .registers 5

    const/4 v0, 0x1

    .line 1189
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1190
    invoke-virtual {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64NoTag(J)V

    return-void
.end method

.method public final writeFixed64NoTag(J)V
    .registers 10

    .line 1385
    :try_start_0
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    long-to-int v3, p1

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v1

    add-int/lit8 v3, v1, 0x2

    .line 1386
    iput v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    const/16 v4, 0x8

    shr-long v5, p1, v4

    long-to-int v5, v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v0, v2

    add-int/lit8 v2, v1, 0x3

    .line 1387
    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    const/16 v5, 0x10

    shr-long v5, p1, v5

    long-to-int v5, v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v0, v3

    add-int/lit8 v3, v1, 0x4

    .line 1388
    iput v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    const/16 v5, 0x18

    shr-long v5, p1, v5

    long-to-int v5, v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v0, v2

    add-int/lit8 v2, v1, 0x5

    .line 1389
    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    const/16 v5, 0x20

    shr-long v5, p1, v5

    long-to-int v5, v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v0, v3

    add-int/lit8 v3, v1, 0x6

    .line 1390
    iput v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    const/16 v5, 0x28

    shr-long v5, p1, v5

    long-to-int v5, v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v0, v2

    add-int/lit8 v2, v1, 0x7

    .line 1391
    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    const/16 v5, 0x30

    shr-long v5, p1, v5

    long-to-int v5, v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v0, v3

    add-int/2addr v1, v4

    .line 1392
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    const/16 v1, 0x38

    shr-long/2addr p1, v1

    long-to-int p1, p1

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    aput-byte p1, v0, v2
    :try_end_6e
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_6e} :catch_6f

    return-void

    :catch_6f
    move-exception p1

    .line 1394
    new-instance p2, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1395
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, p0, v1}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Pos: %d, limit: %d, len: %d"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public final writeInt32(II)V
    .registers 4

    const/4 v0, 0x0

    .line 1165
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1166
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32NoTag(I)V

    return-void
.end method

.method public final writeInt32NoTag(I)V
    .registers 4

    if-ltz p1, :cond_6

    .line 1314
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    return-void

    :cond_6
    int-to-long v0, p1

    .line 1317
    invoke-virtual {p0, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    return-void
.end method

.method public final writeLazy([BII)V
    .registers 4

    .line 1412
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->write([BII)V

    return-void
.end method

.method public final writeMessage(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V
    .registers 4

    const/4 v0, 0x2

    .line 1259
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1260
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeMessageNoTag(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V

    return-void
.end method

.method final writeMessage(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V
    .registers 5

    const/4 v0, 0x2

    .line 1266
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1267
    move-object p1, p2

    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;

    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1268
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->wrapper:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;

    invoke-interface {p3, p2, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->writeTo(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    return-void
.end method

.method public final writeMessageNoTag(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V
    .registers 3

    .line 1291
    invoke-interface {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1292
    invoke-interface {p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;->writeTo(Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;)V

    return-void
.end method

.method public final writeMessageSetExtension(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x3

    .line 1274
    invoke-virtual {p0, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    const/4 v2, 0x2

    .line 1275
    invoke-virtual {p0, v2, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32(II)V

    .line 1276
    invoke-virtual {p0, v1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeMessage(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V

    const/4 p1, 0x4

    .line 1277
    invoke-virtual {p0, v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    return-void
.end method

.method public final writeRawMessageSetExtension(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x3

    .line 1283
    invoke-virtual {p0, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    const/4 v2, 0x2

    .line 1284
    invoke-virtual {p0, v2, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32(II)V

    .line 1285
    invoke-virtual {p0, v1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeBytes(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    const/4 p1, 0x4

    .line 1286
    invoke-virtual {p0, v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    return-void
.end method

.method public final writeString(ILjava/lang/String;)V
    .registers 4

    const/4 v0, 0x2

    .line 1201
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1202
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeStringNoTag(Ljava/lang/String;)V

    return-void
.end method

.method public final writeStringNoTag(Ljava/lang/String;)V
    .registers 7

    .line 1434
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1438
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    .line 1439
    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v1

    .line 1440
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v2

    if-ne v2, v1, :cond_31

    add-int v1, v0, v2

    .line 1442
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1443
    iget-object v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->spaceLeft()I

    move-result v4

    invoke-static {p1, v3, v1, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Utf8;->encode(Ljava/lang/CharSequence;[BII)I

    move-result v1

    .line 1446
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    sub-int v3, v1, v0

    sub-int/2addr v3, v2

    .line 1448
    invoke-virtual {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1449
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    return-void

    :catch_2f
    move-exception v1

    goto :goto_4e

    .line 1451
    :cond_31
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Utf8;->encodedLength(Ljava/lang/CharSequence;)I

    move-result v1

    .line 1452
    invoke-virtual {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1453
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->spaceLeft()I

    move-result v3

    invoke-static {p1, v1, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Utf8;->encode(Ljava/lang/CharSequence;[BII)I

    move-result v1

    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I
    :try_end_46
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/Utf8$UnpairedSurrogateException; {:try_start_2 .. :try_end_46} :catch_2f
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2 .. :try_end_46} :catch_47

    return-void

    :catch_47
    move-exception p0

    .line 1462
    new-instance p1, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 1457
    :goto_4e
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1460
    invoke-virtual {p0, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->inefficientWriteStringNoTag(Ljava/lang/String;Lcom/android/server/art/jarjar/com/google/protobuf/Utf8$UnpairedSurrogateException;)V

    return-void
.end method

.method public final writeTag(II)V
    .registers 3

    .line 1160
    invoke-static {p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    return-void
.end method

.method public final writeUInt32(II)V
    .registers 4

    const/4 v0, 0x0

    .line 1171
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1172
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    return-void
.end method

.method public final writeUInt32NoTag(I)V
    .registers 5

    :goto_0
    and-int/lit8 v0, p1, -0x80

    if-nez v0, :cond_12

    .line 1326
    :try_start_4
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    return-void

    :catch_10
    move-exception p1

    goto :goto_24

    .line 1329
    :cond_12
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    and-int/lit8 v2, p1, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1
    :try_end_21
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_4 .. :try_end_21} :catch_10

    ushr-int/lit8 p1, p1, 0x7

    goto :goto_0

    .line 1334
    :goto_24
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1335
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, p0, v2}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "Pos: %d, limit: %d, len: %d"

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final writeUInt64(IJ)V
    .registers 5

    const/4 v0, 0x0

    .line 1183
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1184
    invoke-virtual {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    return-void
.end method

.method public final writeUInt64NoTag(J)V
    .registers 12

    .line 1354
    # getter for: Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->HAS_UNSAFE_ARRAY_OPERATIONS:Z
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->access$100()Z

    move-result v0

    const/4 v1, 0x7

    const-wide/16 v2, 0x0

    const-wide/16 v4, -0x80

    if-eqz v0, :cond_3c

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->spaceLeft()I

    move-result v0

    const/16 v6, 0xa

    if-lt v0, v6, :cond_3c

    :goto_13
    and-long v6, p1, v4

    cmp-long v0, v6, v2

    if-nez v0, :cond_28

    .line 1357
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    int-to-long v1, v1

    long-to-int p0, p1

    int-to-byte p0, p0

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putByte([BJB)V

    return-void

    .line 1360
    :cond_28
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v6, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    int-to-long v6, v6

    long-to-int v8, p1

    and-int/lit8 v8, v8, 0x7f

    or-int/lit16 v8, v8, 0x80

    int-to-byte v8, v8

    invoke-static {v0, v6, v7, v8}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putByte([BJB)V

    ushr-long/2addr p1, v1

    goto :goto_13

    :cond_3c
    :goto_3c
    and-long v6, p1, v4

    cmp-long v0, v6, v2

    if-nez v0, :cond_51

    .line 1368
    :try_start_42
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    long-to-int p1, p1

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    return-void

    :catch_4f
    move-exception p1

    goto :goto_63

    .line 1371
    :cond_51
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v6, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    long-to-int v7, p1

    and-int/lit8 v7, v7, 0x7f

    or-int/lit16 v7, v7, 0x80

    int-to-byte v7, v7

    aput-byte v7, v0, v6
    :try_end_61
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_42 .. :try_end_61} :catch_4f

    ushr-long/2addr p1, v1

    goto :goto_3c

    .line 1376
    :goto_63
    new-instance p2, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1377
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, p0, v1}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Pos: %d, limit: %d, len: %d"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method
