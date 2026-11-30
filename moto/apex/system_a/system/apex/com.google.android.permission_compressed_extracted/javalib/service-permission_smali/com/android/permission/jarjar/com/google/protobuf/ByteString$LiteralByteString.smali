.class Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;
.super Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LeafByteString;
.source "ByteString.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/google/protobuf/ByteString;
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
    .registers 3

    const/4 v0, 0x0

    .line 1376
    invoke-direct {p0, v0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LeafByteString;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/ByteString$1;)V

    .line 1378
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1380
    iput-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    return-void
.end method


# virtual methods
.method public byteAt(I)B
    .registers 2

    .line 1388
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    aget-byte p0, p0, p1

    return p0
.end method

.method protected copyToInternal([BIII)V
    .registers 5

    .line 1424
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    invoke-static {p0, p2, p1, p3, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 1487
    :cond_4
    instance-of v1, p1, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 1491
    :cond_a
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->size()I

    move-result v1

    move-object v3, p1

    check-cast v3, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-virtual {v3}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->size()I

    move-result v3

    if-eq v1, v3, :cond_18

    return v2

    .line 1494
    :cond_18
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->size()I

    move-result v1

    if-nez v1, :cond_1f

    return v0

    .line 1498
    :cond_1f
    instance-of v0, p1, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;

    if-eqz v0, :cond_3d

    .line 1499
    check-cast p1, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;

    .line 1502
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->peekCachedHashCode()I

    move-result v0

    .line 1503
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->peekCachedHashCode()I

    move-result v1

    if-eqz v0, :cond_34

    if-eqz v1, :cond_34

    if-eq v0, v1, :cond_34

    return v2

    .line 1508
    :cond_34
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->size()I

    move-result v0

    invoke-virtual {p0, p1, v2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->equalsRange(Lcom/android/permission/jarjar/com/google/protobuf/ByteString;II)Z

    move-result p0

    return p0

    .line 1511
    :cond_3d
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method final equalsRange(Lcom/android/permission/jarjar/com/google/protobuf/ByteString;II)Z
    .registers 8

    .line 1526
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->size()I

    move-result v0

    if-gt p3, v0, :cond_6a

    add-int v0, p2, p3

    .line 1529
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->size()I

    move-result v1

    if-gt v0, v1, :cond_44

    .line 1534
    instance-of v1, p1, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;

    const/4 v2, 0x0

    if-eqz v1, :cond_37

    .line 1535
    check-cast p1, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;

    .line 1536
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 1537
    iget-object v1, p1, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 1538
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    move-result v3

    add-int/2addr v3, p3

    .line 1539
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    move-result p0

    .line 1540
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    move-result p1

    add-int/2addr p1, p2

    :goto_27
    if-ge p0, v3, :cond_35

    .line 1543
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

    .line 1550
    :cond_37
    invoke-virtual {p1, p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->substring(II)Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    move-result-object p1

    invoke-virtual {p0, v2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->substring(II)Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 1530
    :cond_44
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 1531
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->size()I

    move-result p1

    .line 1530
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ran off end of other: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1531
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1527
    :cond_6a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->size()I

    move-result p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Length too large: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    .line 1393
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    aget-byte p0, p0, p1

    return p0
.end method

.method protected final partialHash(III)I
    .registers 5

    .line 1555
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    move-result p0

    add-int/2addr p0, p2

    invoke-static {p1, v0, p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->partialHash(I[BII)I

    move-result p0

    return p0
.end method

.method public size()I
    .registers 1

    .line 1398
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    array-length p0, p0

    return p0
.end method

.method public final substring(II)Lcom/android/permission/jarjar/com/google/protobuf/ByteString;
    .registers 5

    .line 1406
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->size()I

    move-result v0

    invoke-static {p1, p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->checkRange(III)I

    move-result p2

    if-nez p2, :cond_d

    .line 1409
    sget-object p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->EMPTY:Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    return-object p0

    .line 1412
    :cond_d
    new-instance v0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$BoundedByteString;

    iget-object v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    move-result p0

    add-int/2addr p0, p1

    invoke-direct {v0, v1, p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$BoundedByteString;-><init>([BII)V

    return-object v0
.end method

.method final writeTo(Lcom/android/permission/jarjar/com/google/protobuf/ByteOutput;)V
    .registers 4

    .line 1455
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->bytes:[B

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LiteralByteString;->size()I

    move-result p0

    invoke-virtual {p1, v0, v1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteOutput;->writeLazy([BII)V

    return-void
.end method
