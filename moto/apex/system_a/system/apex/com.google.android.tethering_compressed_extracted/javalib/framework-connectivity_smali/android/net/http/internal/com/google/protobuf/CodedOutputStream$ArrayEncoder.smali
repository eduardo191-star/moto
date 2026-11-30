.class Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;
.super Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
.source "CodedOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ArrayEncoder"
.end annotation


# instance fields
.field private final blacklist buffer:[B

.field private final blacklist limit:I

.field private final blacklist offset:I

.field private blacklist position:I


# direct methods
.method constructor blacklist <init>([BII)V
    .registers 9
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .line 1142
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;-><init>(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream-IA;)V

    .line 1143
    if-eqz p1, :cond_39

    .line 1146
    or-int v0, p2, p3

    array-length v1, p1

    add-int v2, p2, p3

    sub-int/2addr v1, v2

    or-int/2addr v0, v1

    if-ltz v0, :cond_1a

    .line 1155
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    .line 1156
    iput p2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->offset:I

    .line 1157
    iput p2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1158
    add-int v0, p2, p3

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    .line 1159
    return-void

    .line 1147
    :cond_1a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    array-length v2, p1

    .line 1151
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 1152
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 1153
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v2

    .line 1148
    const-string v3, "Array range is invalid. Buffer.length=%d, offset=%d, length=%d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1144
    :cond_39
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "buffer"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist flush()V
    .registers 1

    .line 1463
    return-void
.end method

.method public final blacklist getTotalBytesWritten()I
    .registers 3

    .line 1472
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->offset:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public final blacklist spaceLeft()I
    .registers 3

    .line 1467
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public final blacklist write(B)V
    .registers 7
    .param p1, "value"    # B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1292
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1294
    .local v0, "position":I
    :try_start_2
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B
    :try_end_4
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2 .. :try_end_4} :catch_e

    add-int/lit8 v2, v0, 0x1

    .end local v0    # "position":I
    .local v2, "position":I
    :try_start_6
    aput-byte p1, v1, v0
    :try_end_8
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_6 .. :try_end_8} :catch_c

    .line 1297
    nop

    .line 1298
    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1299
    return-void

    .line 1295
    :catch_c
    move-exception v0

    goto :goto_11

    .end local v2    # "position":I
    .restart local v0    # "position":I
    :catch_e
    move-exception v1

    move v2, v0

    move-object v0, v1

    .line 1296
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    .restart local v2    # "position":I
    :goto_11
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    const/4 v4, 0x1

    invoke-direct {v1, v2, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw v1
.end method

.method public final blacklist write(Ljava/nio/ByteBuffer;)V
    .registers 7
    .param p1, "value"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1412
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 1414
    .local v0, "length":I
    :try_start_4
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    invoke-virtual {p1, v1, v2, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 1415
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    add-int/2addr v1, v0

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I
    :try_end_10
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_4 .. :try_end_10} :catch_12

    .line 1418
    nop

    .line 1419
    return-void

    .line 1416
    :catch_12
    move-exception v1

    .line 1417
    .local v1, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    invoke-direct {v2, v3, v4, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw v2
.end method

.method public final blacklist write([BII)V
    .registers 8
    .param p1, "value"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1398
    :try_start_0
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_7
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_7} :catch_e

    .line 1401
    nop

    .line 1402
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    add-int/2addr v0, p3

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1403
    return-void

    .line 1399
    :catch_e
    move-exception v0

    .line 1400
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    invoke-direct {v1, v2, v3, p3, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw v1
.end method

.method public final blacklist writeBool(IZ)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1198
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1199
    int-to-byte v0, p2

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->write(B)V

    .line 1200
    return-void
.end method

.method public final blacklist writeByteArray(I[B)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1216
    const/4 v0, 0x0

    array-length v1, p2

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeByteArray(I[BII)V

    .line 1217
    return-void
.end method

.method public final blacklist writeByteArray(I[BII)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # [B
    .param p3, "offset"    # I
    .param p4, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1223
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1224
    invoke-virtual {p0, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeByteArrayNoTag([BII)V

    .line 1225
    return-void
.end method

.method public final blacklist writeByteArrayNoTag([BII)V
    .registers 4
    .param p1, "value"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1244
    invoke-virtual {p0, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1245
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->write([BII)V

    .line 1246
    return-void
.end method

.method public final blacklist writeByteBuffer(ILjava/nio/ByteBuffer;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1230
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1231
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1232
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeRawBytes(Ljava/nio/ByteBuffer;)V

    .line 1233
    return-void
.end method

.method public final blacklist writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1210
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1211
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeBytesNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 1212
    return-void
.end method

.method public final blacklist writeBytesNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1237
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1238
    invoke-virtual {p1, p0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeTo(Landroid/net/http/internal/com/google/protobuf/ByteOutput;)V

    .line 1239
    return-void
.end method

.method public final blacklist writeFixed32(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1180
    const/4 v0, 0x5

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1181
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32NoTag(I)V

    .line 1182
    return-void
.end method

.method public final blacklist writeFixed32NoTag(I)V
    .registers 7
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1332
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1334
    .local v0, "position":I
    :try_start_2
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    int-to-byte v2, p1

    aput-byte v2, v1, v0

    .line 1335
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    add-int/lit8 v2, v0, 0x1

    shr-int/lit8 v3, p1, 0x8

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    .line 1336
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    add-int/lit8 v2, v0, 0x2

    shr-int/lit8 v3, p1, 0x10

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    .line 1337
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    add-int/lit8 v2, v0, 0x3

    shr-int/lit8 v3, p1, 0x18

    int-to-byte v3, v3

    aput-byte v3, v1, v2
    :try_end_22
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2 .. :try_end_22} :catch_28

    .line 1340
    nop

    .line 1342
    add-int/lit8 v1, v0, 0x4

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1343
    return-void

    .line 1338
    :catch_28
    move-exception v1

    .line 1339
    .local v1, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    const/4 v4, 0x4

    invoke-direct {v2, v0, v3, v4, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw v2
.end method

.method public final blacklist writeFixed64(IJ)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1192
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1193
    invoke-virtual {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64NoTag(J)V

    .line 1194
    return-void
.end method

.method public final blacklist writeFixed64NoTag(J)V
    .registers 9
    .param p1, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1378
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1380
    .local v0, "position":I
    const/16 v1, 0x8

    :try_start_4
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    long-to-int v3, p1

    int-to-byte v3, v3

    aput-byte v3, v2, v0

    .line 1381
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    add-int/lit8 v3, v0, 0x1

    shr-long v4, p1, v1

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 1382
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    add-int/lit8 v3, v0, 0x2

    const/16 v4, 0x10

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 1383
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    add-int/lit8 v3, v0, 0x3

    const/16 v4, 0x18

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 1384
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    add-int/lit8 v3, v0, 0x4

    const/16 v4, 0x20

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 1385
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    add-int/lit8 v3, v0, 0x5

    const/16 v4, 0x28

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 1386
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    add-int/lit8 v3, v0, 0x6

    const/16 v4, 0x30

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 1387
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    add-int/lit8 v3, v0, 0x7

    const/16 v4, 0x38

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v2, v3
    :try_end_5c
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_4 .. :try_end_5c} :catch_62

    .line 1390
    nop

    .line 1392
    add-int/lit8 v1, v0, 0x8

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1393
    return-void

    .line 1388
    :catch_62
    move-exception v2

    .line 1389
    .local v2, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v3, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    invoke-direct {v3, v0, v4, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw v3
.end method

.method public final blacklist writeInt32(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1168
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1169
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32NoTag(I)V

    .line 1170
    return-void
.end method

.method public final blacklist writeInt32NoTag(I)V
    .registers 4
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1303
    if-ltz p1, :cond_6

    .line 1304
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    goto :goto_a

    .line 1307
    :cond_6
    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    .line 1309
    :goto_a
    return-void
.end method

.method public final blacklist writeLazy(Ljava/nio/ByteBuffer;)V
    .registers 2
    .param p1, "value"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1423
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->write(Ljava/nio/ByteBuffer;)V

    .line 1424
    return-void
.end method

.method public final blacklist writeLazy([BII)V
    .registers 4
    .param p1, "value"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1407
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->write([BII)V

    .line 1408
    return-void
.end method

.method public final blacklist writeMessage(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1262
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1263
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeMessageNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 1264
    return-void
.end method

.method public final blacklist writeMessageNoTag(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1286
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1287
    invoke-interface {p1, p0}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 1288
    return-void
.end method

.method public final blacklist writeMessageSetExtension(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1269
    const/4 v0, 0x1

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1270
    const/4 v2, 0x2

    invoke-virtual {p0, v2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32(II)V

    .line 1271
    invoke-virtual {p0, v1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeMessage(ILandroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 1272
    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1273
    return-void
.end method

.method public final blacklist writeRawBytes(Ljava/nio/ByteBuffer;)V
    .registers 5
    .param p1, "value"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1250
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1251
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->write([BII)V

    goto :goto_20

    .line 1253
    :cond_16
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1254
    .local v0, "duplicated":Ljava/nio/ByteBuffer;
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->clear(Ljava/nio/Buffer;)V

    .line 1255
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->write(Ljava/nio/ByteBuffer;)V

    .line 1257
    .end local v0    # "duplicated":Ljava/nio/ByteBuffer;
    :goto_20
    return-void
.end method

.method public final blacklist writeRawMessageSetExtension(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1278
    const/4 v0, 0x1

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1279
    const/4 v2, 0x2

    invoke-virtual {p0, v2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32(II)V

    .line 1280
    invoke-virtual {p0, v1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 1281
    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1282
    return-void
.end method

.method public final blacklist writeString(ILjava/lang/String;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1204
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1205
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeStringNoTag(Ljava/lang/String;)V

    .line 1206
    return-void
.end method

.method public final blacklist writeStringNoTag(Ljava/lang/String;)V
    .registers 10
    .param p1, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1428
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1432
    .local v0, "oldPosition":I
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    .line 1433
    .local v1, "maxLength":I
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    move-result v2

    .line 1434
    .local v2, "maxLengthVarIntSize":I
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    move-result v3

    .line 1435
    .local v3, "minLengthVarIntSize":I
    if-ne v3, v2, :cond_31

    .line 1436
    add-int v4, v0, v3

    iput v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1437
    iget-object v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->spaceLeft()I

    move-result v6

    invoke-static {p1, v4, v5, v6}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encode(Ljava/lang/String;[BII)I

    move-result v4

    .line 1440
    .local v4, "newPosition":I
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1441
    sub-int v5, v4, v0

    sub-int/2addr v5, v3

    .line 1442
    .local v5, "length":I
    invoke-virtual {p0, v5}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1443
    iput v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1444
    .end local v4    # "newPosition":I
    .end local v5    # "length":I
    goto :goto_54

    .line 1445
    :cond_31
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encodedLength(Ljava/lang/String;)I

    move-result v4

    .line 1446
    .local v4, "length":I
    invoke-virtual {p0, v4}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1447
    iget-object v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->spaceLeft()I

    move-result v7

    invoke-static {p1, v5, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encode(Ljava/lang/String;[BII)I

    move-result v5

    iput v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I
    :try_end_46
    .catch Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException; {:try_start_2 .. :try_end_46} :catch_4e
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2 .. :try_end_46} :catch_47

    goto :goto_54

    .line 1455
    .end local v1    # "maxLength":I
    .end local v2    # "maxLengthVarIntSize":I
    .end local v3    # "minLengthVarIntSize":I
    .end local v4    # "length":I
    :catch_47
    move-exception v1

    .line 1456
    .local v1, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {v2, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    .line 1449
    .end local v1    # "e":Ljava/lang/IndexOutOfBoundsException;
    :catch_4e
    move-exception v1

    .line 1451
    .local v1, "e":Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1454
    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->inefficientWriteStringNoTag(Ljava/lang/String;Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;)V

    .line 1457
    .end local v1    # "e":Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;
    :goto_54
    nop

    .line 1458
    return-void
.end method

.method public final blacklist writeTag(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "wireType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1163
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1164
    return-void
.end method

.method public final blacklist writeUInt32(II)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1174
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1175
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1176
    return-void
.end method

.method public final blacklist writeUInt32NoTag(I)V
    .registers 7
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1313
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1316
    .local v0, "position":I
    :goto_2
    and-int/lit8 v1, p1, -0x80

    .line 1320
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    .line 1316
    if-nez v1, :cond_12

    .line 1317
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "position":I
    .local v1, "position":I
    int-to-byte v3, p1

    :try_start_b
    aput-byte v3, v2, v0
    :try_end_d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_b .. :try_end_d} :catch_1d

    .line 1318
    nop

    .line 1326
    nop

    .line 1327
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1328
    return-void

    .line 1320
    .end local v1    # "position":I
    .restart local v0    # "position":I
    :cond_12
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "position":I
    .restart local v1    # "position":I
    or-int/lit16 v3, p1, 0x80

    int-to-byte v3, v3

    :try_start_17
    aput-byte v3, v2, v0
    :try_end_19
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_17 .. :try_end_19} :catch_1d

    .line 1321
    ushr-int/lit8 p1, p1, 0x7

    move v0, v1

    goto :goto_2

    .line 1324
    :catch_1d
    move-exception v0

    .line 1325
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    const/4 v4, 0x1

    invoke-direct {v2, v1, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw v2
.end method

.method public final blacklist writeUInt64(IJ)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1186
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1187
    invoke-virtual {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    .line 1188
    return-void
.end method

.method public final blacklist writeUInt64NoTag(J)V
    .registers 13
    .param p1, "value"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1347
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1348
    .local v0, "position":I
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->-$$Nest$sfgetHAS_UNSAFE_ARRAY_OPERATIONS()Z

    move-result v1

    const/4 v2, 0x7

    const-wide/16 v3, 0x0

    const-wide/16 v5, -0x80

    if-eqz v1, :cond_33

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->spaceLeft()I

    move-result v1

    const/16 v7, 0xa

    if-lt v1, v7, :cond_33

    .line 1350
    :goto_15
    and-long v7, p1, v5

    cmp-long v1, v7, v3

    .line 1354
    iget-object v7, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    .line 1350
    if-nez v1, :cond_26

    .line 1351
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "position":I
    .local v1, "position":I
    int-to-long v2, v0

    long-to-int v0, p1

    int-to-byte v0, v0

    invoke-static {v7, v2, v3, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 1352
    goto :goto_43

    .line 1354
    .end local v1    # "position":I
    .restart local v0    # "position":I
    :cond_26
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "position":I
    .restart local v1    # "position":I
    int-to-long v8, v0

    long-to-int v0, p1

    or-int/lit16 v0, v0, 0x80

    int-to-byte v0, v0

    invoke-static {v7, v8, v9, v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 1355
    ushr-long/2addr p1, v2

    move v0, v1

    goto :goto_15

    .line 1361
    .end local v1    # "position":I
    .restart local v0    # "position":I
    :cond_33
    :goto_33
    and-long v7, p1, v5

    cmp-long v1, v7, v3

    .line 1365
    iget-object v7, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    .line 1361
    if-nez v1, :cond_46

    .line 1362
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "position":I
    .restart local v1    # "position":I
    long-to-int v2, p1

    int-to-byte v2, v2

    :try_start_3f
    aput-byte v2, v7, v0
    :try_end_41
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3f .. :try_end_41} :catch_51

    .line 1363
    nop

    .line 1371
    nop

    .line 1373
    :goto_43
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1374
    return-void

    .line 1365
    .end local v1    # "position":I
    .restart local v0    # "position":I
    :cond_46
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "position":I
    .restart local v1    # "position":I
    long-to-int v8, p1

    or-int/lit16 v8, v8, 0x80

    int-to-byte v8, v8

    :try_start_4c
    aput-byte v8, v7, v0
    :try_end_4e
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_4c .. :try_end_4e} :catch_51

    .line 1366
    ushr-long/2addr p1, v2

    move v0, v1

    goto :goto_33

    .line 1369
    :catch_51
    move-exception v0

    .line 1370
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    const/4 v4, 0x1

    invoke-direct {v2, v1, v3, v4, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw v2
.end method
