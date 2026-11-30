.class Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;
.super Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LeafByteString;
.source "ByteString.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LiteralByteString"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field protected final bytes:[B


# direct methods
.method constructor <init>([B)V
    .registers 2

    .line 1366
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LeafByteString;-><init>()V

    .line 1368
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1370
    iput-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    return-void
.end method


# virtual methods
.method public byteAt(I)B
    .registers 2

    .line 1378
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    aget-byte p0, p0, p1

    return p0
.end method

.method protected copyToInternal([BIII)V
    .registers 5

    .line 1414
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    invoke-static {p0, p2, p1, p3, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 1476
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 1480
    :cond_a
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->size()I

    move-result v1

    move-object v3, p1

    check-cast v3, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-virtual {v3}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->size()I

    move-result v3

    if-eq v1, v3, :cond_18

    return v2

    .line 1483
    :cond_18
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->size()I

    move-result v1

    if-nez v1, :cond_1f

    return v0

    .line 1487
    :cond_1f
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;

    if-eqz v0, :cond_3d

    .line 1488
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;

    .line 1491
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->peekCachedHashCode()I

    move-result v0

    .line 1492
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->peekCachedHashCode()I

    move-result v1

    if-eqz v0, :cond_34

    if-eqz v1, :cond_34

    if-eq v0, v1, :cond_34

    return v2

    .line 1497
    :cond_34
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->size()I

    move-result v0

    invoke-virtual {p0, p1, v2, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->equalsRange(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;II)Z

    move-result p0

    return p0

    .line 1500
    :cond_3d
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method final equalsRange(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;II)Z
    .registers 8

    .line 1515
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->size()I

    move-result v0

    if-gt p3, v0, :cond_6d

    add-int v0, p2, p3

    .line 1518
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->size()I

    move-result v1

    if-gt v0, v1, :cond_44

    .line 1523
    instance-of v1, p1, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;

    const/4 v2, 0x0

    if-eqz v1, :cond_37

    .line 1524
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;

    .line 1525
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 1526
    iget-object v1, p1, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 1527
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    move-result v3

    add-int/2addr v3, p3

    .line 1528
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    move-result p0

    .line 1529
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    move-result p1

    add-int/2addr p1, p2

    :goto_27
    if-ge p0, v3, :cond_35

    .line 1532
    aget-byte p2, v0, p0

    aget-byte p3, v1, p1

    if-eq p2, p3, :cond_30

    return v2

    :cond_30
    add-int/lit8 p0, p0, 0x1

    add-int/lit8 p1, p1, 0x1

    goto :goto_27

    :cond_35
    const/4 p0, 0x1

    return p0

    .line 1539
    :cond_37
    invoke-virtual {p1, p2, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->substring(II)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p1

    invoke-virtual {p0, v2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->substring(II)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 1519
    :cond_44
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ran off end of other: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1520
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1516
    :cond_6d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Length too large: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->size()I

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected getOffsetIntoBytes()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method internalByteAt(I)B
    .registers 2

    .line 1383
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    aget-byte p0, p0, p1

    return p0
.end method

.method public final isValidUtf8()Z
    .registers 3

    .line 1458
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    move-result v0

    .line 1459
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->size()I

    move-result p0

    add-int/2addr p0, v0

    invoke-static {v1, v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Utf8;->isValidUtf8([BII)Z

    move-result p0

    return p0
.end method

.method protected final partialHash(III)I
    .registers 5

    .line 1544
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    move-result p0

    add-int/2addr p0, p2

    invoke-static {p1, v0, p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->partialHash(I[BII)I

    move-result p0

    return p0
.end method

.method public size()I
    .registers 1

    .line 1388
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    array-length p0, p0

    return p0
.end method

.method public final substring(II)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 5

    .line 1396
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->size()I

    move-result v0

    invoke-static {p1, p2, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->checkRange(III)I

    move-result p2

    if-nez p2, :cond_d

    .line 1399
    sget-object p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->EMPTY:Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    return-object p0

    .line 1402
    :cond_d
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$BoundedByteString;

    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    move-result p0

    add-int/2addr p0, p1

    invoke-direct {v0, v1, p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$BoundedByteString;-><init>([BII)V

    return-object v0
.end method

.method protected final toStringInternal(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .registers 5

    .line 1450
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    move-result v2

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->size()I

    move-result p0

    invoke-direct {v0, v1, v2, p0, p1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v0
.end method

.method final writeTo(Lcom/android/server/art/jarjar/com/google/protobuf/ByteOutput;)V
    .registers 4

    .line 1445
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;->size()I

    move-result p0

    invoke-virtual {p1, v0, v1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteOutput;->writeLazy([BII)V

    return-void
.end method
