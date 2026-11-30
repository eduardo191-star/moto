.class Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;
.super Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;
.source "CodedOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;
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

    .line 1103
    invoke-direct {p0, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$1;)V

    if-eqz p1, :cond_37

    or-int v0, p2, p3

    .line 1107
    array-length v1, p1

    add-int v2, p2, p3

    sub-int/2addr v1, v2

    or-int/2addr v0, v1

    if-ltz v0, :cond_18

    .line 1116
    iput-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    .line 1117
    iput p2, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->offset:I

    .line 1118
    iput p2, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1119
    iput v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    return-void

    .line 1108
    :cond_18
    new-instance p0, Ljava/lang/IllegalArgumentException;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    array-length p1, p1

    .line 1112
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 1113
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 1114
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    .line 1109
    const-string p2, "Array range is invalid. Buffer.length=%d, offset=%d, length=%d"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1105
    :cond_37
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "buffer"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final spaceLeft()I
    .registers 2

    .line 1428
    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    iget p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public final write(B)V
    .registers 5

    .line 1253
    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1255
    :try_start_2
    iget-object v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B
    :try_end_4
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2 .. :try_end_4} :catch_e

    add-int/lit8 v2, v0, 0x1

    :try_start_6
    aput-byte p1, v1, v0
    :try_end_8
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_6 .. :try_end_8} :catch_b

    .line 1259
    iput v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    return-void

    :catch_b
    move-exception p1

    move v0, v2

    goto :goto_f

    :catch_e
    move-exception p1

    .line 1257
    :goto_f
    new-instance v1, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    const/4 v2, 0x1

    invoke-direct {v1, v0, p0, v2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw v1
.end method

.method public final write([BII)V
    .registers 6

    .line 1359
    :try_start_0
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_7
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_7} :catch_d

    .line 1363
    iget p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    return-void

    :catch_d
    move-exception p1

    .line 1361
    new-instance p2, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    iget p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    invoke-direct {p2, v0, p0, p3, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw p2
.end method

.method public final writeBool(IZ)V
    .registers 4

    const/4 v0, 0x0

    .line 1159
    invoke-virtual {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    int-to-byte p1, p2

    .line 1160
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->write(B)V

    return-void
.end method

.method public final writeBytes(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)V
    .registers 4

    const/4 v0, 0x2

    .line 1171
    invoke-virtual {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1172
    invoke-virtual {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeBytesNoTag(Lcom/android/permission/jarjar/com/google/protobuf/ByteString;)V

    return-void
.end method

.method public final writeBytesNoTag(Lcom/android/permission/jarjar/com/google/protobuf/ByteString;)V
    .registers 3

    .line 1198
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1199
    invoke-virtual {p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->writeTo(Lcom/android/permission/jarjar/com/google/protobuf/ByteOutput;)V

    return-void
.end method

.method public final writeFixed32(II)V
    .registers 4

    const/4 v0, 0x5

    .line 1141
    invoke-virtual {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1142
    invoke-virtual {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32NoTag(I)V

    return-void
.end method

.method public final writeFixed32NoTag(I)V
    .registers 7

    .line 1293
    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    const/4 v1, 0x4

    .line 1295
    :try_start_3
    iget-object v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    int-to-byte v3, p1

    aput-byte v3, v2, v0

    add-int/lit8 v3, v0, 0x1

    shr-int/lit8 v4, p1, 0x8

    int-to-byte v4, v4

    .line 1296
    aput-byte v4, v2, v3

    add-int/lit8 v3, v0, 0x2

    shr-int/lit8 v4, p1, 0x10

    int-to-byte v4, v4

    .line 1297
    aput-byte v4, v2, v3

    add-int/lit8 v3, v0, 0x3

    shr-int/lit8 p1, p1, 0x18

    int-to-byte p1, p1

    .line 1298
    aput-byte p1, v2, v3
    :try_end_1d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3 .. :try_end_1d} :catch_21

    add-int/2addr v0, v1

    .line 1303
    iput v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    return-void

    :catch_21
    move-exception p1

    .line 1300
    new-instance v2, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    invoke-direct {v2, v0, p0, v1, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw v2
.end method

.method public final writeFixed64(IJ)V
    .registers 5

    const/4 v0, 0x1

    .line 1153
    invoke-virtual {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1154
    invoke-virtual {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64NoTag(J)V

    return-void
.end method

.method public final writeFixed64NoTag(J)V
    .registers 9

    .line 1339
    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    const/16 v1, 0x8

    .line 1341
    :try_start_4
    iget-object v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    long-to-int v3, p1

    int-to-byte v3, v3

    aput-byte v3, v2, v0

    add-int/lit8 v3, v0, 0x1

    shr-long v4, p1, v1

    long-to-int v4, v4

    int-to-byte v4, v4

    .line 1342
    aput-byte v4, v2, v3

    add-int/lit8 v3, v0, 0x2

    const/16 v4, 0x10

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    .line 1343
    aput-byte v4, v2, v3

    add-int/lit8 v3, v0, 0x3

    const/16 v4, 0x18

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    .line 1344
    aput-byte v4, v2, v3

    add-int/lit8 v3, v0, 0x4

    const/16 v4, 0x20

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    .line 1345
    aput-byte v4, v2, v3

    add-int/lit8 v3, v0, 0x5

    const/16 v4, 0x28

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    .line 1346
    aput-byte v4, v2, v3

    add-int/lit8 v3, v0, 0x6

    const/16 v4, 0x30

    shr-long v4, p1, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    .line 1347
    aput-byte v4, v2, v3

    add-int/lit8 v3, v0, 0x7

    const/16 v4, 0x38

    shr-long/2addr p1, v4

    long-to-int p1, p1

    int-to-byte p1, p1

    .line 1348
    aput-byte p1, v2, v3
    :try_end_4d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_4 .. :try_end_4d} :catch_51

    add-int/2addr v0, v1

    .line 1353
    iput v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    return-void

    :catch_51
    move-exception p1

    .line 1350
    new-instance p2, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    invoke-direct {p2, v0, p0, v1, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw p2
.end method

.method public final writeInt32(II)V
    .registers 4

    const/4 v0, 0x0

    .line 1129
    invoke-virtual {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1130
    invoke-virtual {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32NoTag(I)V

    return-void
.end method

.method public final writeInt32NoTag(I)V
    .registers 4

    if-ltz p1, :cond_6

    .line 1265
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    return-void

    :cond_6
    int-to-long v0, p1

    .line 1268
    invoke-virtual {p0, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    return-void
.end method

.method public final writeLazy([BII)V
    .registers 4

    .line 1368
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->write([BII)V

    return-void
.end method

.method public final writeMessage(ILcom/android/permission/jarjar/com/google/protobuf/MessageLite;)V
    .registers 4

    const/4 v0, 0x2

    .line 1223
    invoke-virtual {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1224
    invoke-virtual {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeMessageNoTag(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)V

    return-void
.end method

.method public final writeMessageNoTag(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)V
    .registers 3

    .line 1247
    invoke-interface {p1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1248
    invoke-interface {p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;->writeTo(Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;)V

    return-void
.end method

.method public final writeMessageSetExtension(ILcom/android/permission/jarjar/com/google/protobuf/MessageLite;)V
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x3

    .line 1230
    invoke-virtual {p0, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    const/4 v2, 0x2

    .line 1231
    invoke-virtual {p0, v2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32(II)V

    .line 1232
    invoke-virtual {p0, v1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeMessage(ILcom/android/permission/jarjar/com/google/protobuf/MessageLite;)V

    const/4 p1, 0x4

    .line 1233
    invoke-virtual {p0, v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    return-void
.end method

.method public final writeRawMessageSetExtension(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)V
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x3

    .line 1239
    invoke-virtual {p0, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    const/4 v2, 0x2

    .line 1240
    invoke-virtual {p0, v2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32(II)V

    .line 1241
    invoke-virtual {p0, v1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeBytes(ILcom/android/permission/jarjar/com/google/protobuf/ByteString;)V

    const/4 p1, 0x4

    .line 1242
    invoke-virtual {p0, v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    return-void
.end method

.method public final writeString(ILjava/lang/String;)V
    .registers 4

    const/4 v0, 0x2

    .line 1165
    invoke-virtual {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1166
    invoke-virtual {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeStringNoTag(Ljava/lang/String;)V

    return-void
.end method

.method public final writeStringNoTag(Ljava/lang/String;)V
    .registers 7

    .line 1389
    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1393
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    .line 1394
    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v1

    .line 1395
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v2

    if-ne v2, v1, :cond_31

    add-int v1, v0, v2

    .line 1397
    iput v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1398
    iget-object v3, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->spaceLeft()I

    move-result v4

    invoke-static {p1, v3, v1, v4}, Lcom/android/permission/jarjar/com/google/protobuf/Utf8;->encode(Ljava/lang/String;[BII)I

    move-result v1

    .line 1401
    iput v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    sub-int v3, v1, v0

    sub-int/2addr v3, v2

    .line 1403
    invoke-virtual {p0, v3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1404
    iput v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    return-void

    :catch_2f
    move-exception v1

    goto :goto_4e

    .line 1406
    :cond_31
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/Utf8;->encodedLength(Ljava/lang/String;)I

    move-result v1

    .line 1407
    invoke-virtual {p0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 1408
    iget-object v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    iget v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->spaceLeft()I

    move-result v3

    invoke-static {p1, v1, v2, v3}, Lcom/android/permission/jarjar/com/google/protobuf/Utf8;->encode(Ljava/lang/String;[BII)I

    move-result v1

    iput v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I
    :try_end_46
    .catch Lcom/android/permission/jarjar/com/google/protobuf/Utf8$UnpairedSurrogateException; {:try_start_2 .. :try_end_46} :catch_2f
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2 .. :try_end_46} :catch_47

    return-void

    :catch_47
    move-exception p0

    .line 1417
    new-instance p1, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 1412
    :goto_4e
    iput v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1415
    invoke-virtual {p0, p1, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->inefficientWriteStringNoTag(Ljava/lang/String;Lcom/android/permission/jarjar/com/google/protobuf/Utf8$UnpairedSurrogateException;)V

    return-void
.end method

.method public final writeTag(II)V
    .registers 3

    .line 1124
    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    return-void
.end method

.method public final writeUInt32(II)V
    .registers 4

    const/4 v0, 0x0

    .line 1135
    invoke-virtual {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1136
    invoke-virtual {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    return-void
.end method

.method public final writeUInt32NoTag(I)V
    .registers 6

    .line 1274
    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    :goto_2
    and-int/lit8 v1, p1, -0x80

    .line 1281
    iget-object v2, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    if-nez v1, :cond_12

    add-int/lit8 v1, v0, 0x1

    int-to-byte p1, p1

    .line 1278
    :try_start_b
    aput-byte p1, v2, v0
    :try_end_d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_b .. :try_end_d} :catch_10

    .line 1288
    iput v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    return-void

    :catch_10
    move-exception p1

    goto :goto_1d

    :cond_12
    add-int/lit8 v1, v0, 0x1

    or-int/lit16 v3, p1, 0x80

    int-to-byte v3, v3

    .line 1281
    :try_start_17
    aput-byte v3, v2, v0
    :try_end_19
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_17 .. :try_end_19} :catch_10

    ushr-int/lit8 p1, p1, 0x7

    move v0, v1

    goto :goto_2

    .line 1286
    :goto_1d
    new-instance v0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    const/4 v2, 0x1

    invoke-direct {v0, v1, p0, v2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw v0
.end method

.method public final writeUInt64(IJ)V
    .registers 5

    const/4 v0, 0x0

    .line 1147
    invoke-virtual {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1148
    invoke-virtual {p0, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    return-void
.end method

.method public final writeUInt64NoTag(J)V
    .registers 13

    .line 1308
    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1309
    # getter for: Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->HAS_UNSAFE_ARRAY_OPERATIONS:Z
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream;->access$100()Z

    move-result v1

    const/4 v2, 0x7

    const-wide/16 v3, 0x0

    const-wide/16 v5, -0x80

    if-eqz v1, :cond_33

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->spaceLeft()I

    move-result v1

    const/16 v7, 0xa

    if-lt v1, v7, :cond_33

    :goto_15
    and-long v7, p1, v5

    cmp-long v1, v7, v3

    .line 1315
    iget-object v7, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    if-nez v1, :cond_26

    add-int/lit8 v1, v0, 0x1

    int-to-long v2, v0

    long-to-int p1, p1

    int-to-byte p1, p1

    .line 1312
    invoke-static {v7, v2, v3, p1}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putByte([BJB)V

    goto :goto_41

    :cond_26
    add-int/lit8 v1, v0, 0x1

    int-to-long v8, v0

    long-to-int v0, p1

    or-int/lit16 v0, v0, 0x80

    int-to-byte v0, v0

    .line 1315
    invoke-static {v7, v8, v9, v0}, Lcom/android/permission/jarjar/com/google/protobuf/UnsafeUtil;->putByte([BJB)V

    ushr-long/2addr p1, v2

    move v0, v1

    goto :goto_15

    :cond_33
    :goto_33
    and-long v7, p1, v5

    cmp-long v1, v7, v3

    .line 1326
    iget-object v7, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    if-nez v1, :cond_46

    add-int/lit8 v1, v0, 0x1

    long-to-int p1, p1

    int-to-byte p1, p1

    .line 1323
    :try_start_3f
    aput-byte p1, v7, v0
    :try_end_41
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3f .. :try_end_41} :catch_44

    .line 1334
    :goto_41
    iput v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    return-void

    :catch_44
    move-exception p1

    goto :goto_51

    :cond_46
    add-int/lit8 v1, v0, 0x1

    long-to-int v8, p1

    or-int/lit16 v8, v8, 0x80

    int-to-byte v8, v8

    .line 1326
    :try_start_4c
    aput-byte v8, v7, v0
    :try_end_4e
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_4c .. :try_end_4e} :catch_44

    ushr-long/2addr p1, v2

    move v0, v1

    goto :goto_33

    .line 1331
    :goto_51
    new-instance p2, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    iget p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    const/4 v0, 0x1

    invoke-direct {p2, v1, p0, v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(IIILjava/lang/Throwable;)V

    throw p2
.end method
