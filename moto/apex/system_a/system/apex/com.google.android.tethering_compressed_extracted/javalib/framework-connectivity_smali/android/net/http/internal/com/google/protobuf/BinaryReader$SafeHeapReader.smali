.class final Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;
.super Landroid/net/http/internal/com/google/protobuf/BinaryReader;
.source "BinaryReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/BinaryReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SafeHeapReader"
.end annotation


# instance fields
.field private final blacklist buffer:[B

.field private final blacklist bufferIsImmutable:Z

.field private blacklist endGroupTag:I

.field private final blacklist initialPos:I

.field private blacklist limit:I

.field private blacklist pos:I

.field private blacklist tag:I


# direct methods
.method public constructor blacklist <init>(Ljava/nio/ByteBuffer;Z)V
    .registers 5
    .param p1, "bytebuf"    # Ljava/nio/ByteBuffer;
    .param p2, "bufferIsImmutable"    # Z

    .line 78
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader;-><init>(Landroid/net/http/internal/com/google/protobuf/BinaryReader-IA;)V

    .line 79
    iput-boolean p2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->bufferIsImmutable:Z

    .line 80
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    .line 81
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->initialPos:I

    .line 82
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    .line 83
    return-void
.end method

.method private blacklist isAtEnd()Z
    .registers 3

    .line 86
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private blacklist readByte()B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1602
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    if-eq v0, v1, :cond_11

    .line 1605
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    aget-byte v0, v0, v1

    return v0

    .line 1603
    :cond_11
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method private blacklist readField(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 6
    .param p1, "fieldType"    # Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1443
    .local p2, "messageType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_a0

    .line 1479
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "unsupported field type."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1477
    :pswitch_13
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readUInt64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    .line 1475
    :pswitch_1c
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readUInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 1473
    :pswitch_25
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readStringRequireUtf8()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1471
    :pswitch_2a
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readSInt64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    .line 1469
    :pswitch_33
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readSInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 1467
    :pswitch_3c
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readSFixed64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    .line 1465
    :pswitch_45
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readSFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 1463
    :pswitch_4e
    invoke-virtual {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readMessage(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 1461
    :pswitch_53
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readInt64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    .line 1459
    :pswitch_5c
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 1457
    :pswitch_65
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readFloat()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    .line 1455
    :pswitch_6e
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readFixed64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    .line 1453
    :pswitch_77
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 1451
    :pswitch_80
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readEnum()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 1449
    :pswitch_89
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0

    .line 1447
    :pswitch_92
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0

    .line 1445
    :pswitch_97
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readBool()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_data_a0
    .packed-switch 0x1
        :pswitch_97
        :pswitch_92
        :pswitch_89
        :pswitch_80
        :pswitch_77
        :pswitch_6e
        :pswitch_65
        :pswitch_5c
        :pswitch_53
        :pswitch_4e
        :pswitch_45
        :pswitch_3c
        :pswitch_33
        :pswitch_2a
        :pswitch_25
        :pswitch_1c
        :pswitch_13
    .end packed-switch
.end method

.method private blacklist readGroup(Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 4
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 274
    .local p1, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v0

    .line 275
    .local v0, "newInstance":Ljava/lang/Object;, "TT;"
    invoke-virtual {p0, v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->mergeGroupField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 276
    invoke-interface {p1, v0}, Landroid/net/http/internal/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 277
    return-object v0
.end method

.method private blacklist readLittleEndian32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1609
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireBytes(I)V

    .line 1610
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian32_NoCheck()I

    move-result v0

    return v0
.end method

.method private blacklist readLittleEndian32_NoCheck()I
    .registers 5

    .line 1619
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1620
    .local v0, "p":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    .line 1621
    .local v1, "buffer":[B
    add-int/lit8 v2, v0, 0x4

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1622
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x2

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x3

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x18

    or-int/2addr v2, v3

    return v2
.end method

.method private blacklist readLittleEndian64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1614
    const/16 v0, 0x8

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireBytes(I)V

    .line 1615
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian64_NoCheck()J

    move-result-wide v0

    return-wide v0
.end method

.method private blacklist readLittleEndian64_NoCheck()J
    .registers 10

    .line 1629
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1630
    .local v0, "p":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    .line 1631
    .local v1, "buffer":[B
    add-int/lit8 v2, v0, 0x8

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1632
    aget-byte v2, v1, v0

    int-to-long v2, v2

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    add-int/lit8 v6, v0, 0x1

    aget-byte v6, v1, v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x8

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    add-int/lit8 v6, v0, 0x2

    aget-byte v6, v1, v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x10

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    add-int/lit8 v6, v0, 0x3

    aget-byte v6, v1, v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x18

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    add-int/lit8 v6, v0, 0x4

    aget-byte v6, v1, v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x20

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    add-int/lit8 v6, v0, 0x5

    aget-byte v6, v1, v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x28

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    add-int/lit8 v6, v0, 0x6

    aget-byte v6, v1, v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x30

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    add-int/lit8 v6, v0, 0x7

    aget-byte v6, v1, v6

    int-to-long v6, v6

    and-long/2addr v4, v6

    const/16 v6, 0x38

    shl-long/2addr v4, v6

    or-long/2addr v2, v4

    return-wide v2
.end method

.method private blacklist readMessage(Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 4
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    .local p1, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v0

    .line 229
    .local v0, "newInstance":Ljava/lang/Object;, "TT;"
    invoke-virtual {p0, v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->mergeMessageField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 230
    invoke-interface {p1, v0}, Landroid/net/http/internal/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 231
    return-object v0
.end method

.method private blacklist readVarint32()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1486
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1488
    .local v0, "i":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-eq v1, v2, :cond_99

    .line 1493
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    add-int/lit8 v2, v0, 0x1

    .end local v0    # "i":I
    .local v2, "i":I
    aget-byte v0, v1, v0

    move v1, v0

    .local v1, "x":I
    if-ltz v0, :cond_14

    .line 1494
    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1495
    return v1

    .line 1496
    :cond_14
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    sub-int/2addr v0, v2

    const/16 v3, 0x9

    if-ge v0, v3, :cond_21

    .line 1497
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint64SlowPath()J

    move-result-wide v3

    long-to-int v0, v3

    return v0

    .line 1498
    :cond_21
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    add-int/lit8 v3, v2, 0x1

    .end local v2    # "i":I
    .local v3, "i":I
    aget-byte v0, v0, v2

    shl-int/lit8 v0, v0, 0x7

    xor-int/2addr v0, v1

    move v1, v0

    if-gez v0, :cond_31

    .line 1499
    xor-int/lit8 v0, v1, -0x80

    .end local v1    # "x":I
    .local v0, "x":I
    goto/16 :goto_96

    .line 1500
    .end local v0    # "x":I
    .restart local v1    # "x":I
    :cond_31
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    add-int/lit8 v2, v3, 0x1

    .end local v3    # "i":I
    .restart local v2    # "i":I
    aget-byte v0, v0, v3

    shl-int/lit8 v0, v0, 0xe

    xor-int/2addr v0, v1

    move v1, v0

    if-ltz v0, :cond_41

    .line 1501
    xor-int/lit16 v0, v1, 0x3f80

    move v3, v2

    .end local v1    # "x":I
    .restart local v0    # "x":I
    goto :goto_96

    .line 1502
    .end local v0    # "x":I
    .restart local v1    # "x":I
    :cond_41
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    add-int/lit8 v3, v2, 0x1

    .end local v2    # "i":I
    .restart local v3    # "i":I
    aget-byte v0, v0, v2

    shl-int/lit8 v0, v0, 0x15

    xor-int/2addr v0, v1

    move v1, v0

    if-gez v0, :cond_52

    .line 1503
    const v0, -0x1fc080

    xor-int/2addr v0, v1

    .end local v1    # "x":I
    .restart local v0    # "x":I
    goto :goto_96

    .line 1505
    .end local v0    # "x":I
    .restart local v1    # "x":I
    :cond_52
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    add-int/lit8 v2, v3, 0x1

    .end local v3    # "i":I
    .restart local v2    # "i":I
    aget-byte v0, v0, v3

    .line 1506
    .local v0, "y":I
    shl-int/lit8 v3, v0, 0x1c

    xor-int/2addr v1, v3

    .line 1507
    const v3, 0xfe03f80

    xor-int/2addr v1, v3

    .line 1508
    if-gez v0, :cond_94

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    add-int/lit8 v4, v2, 0x1

    .end local v2    # "i":I
    .local v4, "i":I
    aget-byte v2, v3, v2

    if-gez v2, :cond_91

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    add-int/lit8 v3, v4, 0x1

    .end local v4    # "i":I
    .restart local v3    # "i":I
    aget-byte v2, v2, v4

    if-gez v2, :cond_8f

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    add-int/lit8 v4, v3, 0x1

    .end local v3    # "i":I
    .restart local v4    # "i":I
    aget-byte v2, v2, v3

    if-gez v2, :cond_91

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    add-int/lit8 v3, v4, 0x1

    .end local v4    # "i":I
    .restart local v3    # "i":I
    aget-byte v2, v2, v4

    if-gez v2, :cond_8f

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    add-int/lit8 v4, v3, 0x1

    .end local v3    # "i":I
    .restart local v4    # "i":I
    aget-byte v2, v2, v3

    if-ltz v2, :cond_8a

    goto :goto_91

    .line 1514
    :cond_8a
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 1508
    .end local v4    # "i":I
    .restart local v3    # "i":I
    :cond_8f
    move v0, v1

    goto :goto_96

    .end local v3    # "i":I
    .restart local v4    # "i":I
    :cond_91
    :goto_91
    move v0, v1

    move v3, v4

    goto :goto_96

    .end local v4    # "i":I
    .restart local v2    # "i":I
    :cond_94
    move v0, v1

    move v3, v2

    .line 1517
    .end local v1    # "x":I
    .end local v2    # "i":I
    .local v0, "x":I
    .restart local v3    # "i":I
    :goto_96
    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1518
    return v0

    .line 1489
    .end local v3    # "i":I
    .local v0, "i":I
    :cond_99
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method private blacklist readVarint64SlowPath()J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1590
    const-wide/16 v0, 0x0

    .line 1591
    .local v0, "result":J
    const/4 v2, 0x0

    .local v2, "shift":I
    :goto_3
    const/16 v3, 0x40

    if-ge v2, v3, :cond_18

    .line 1592
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readByte()B

    move-result v3

    .line 1593
    .local v3, "b":B
    and-int/lit8 v4, v3, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v2

    or-long/2addr v0, v4

    .line 1594
    and-int/lit16 v4, v3, 0x80

    if-nez v4, :cond_15

    .line 1595
    return-wide v0

    .line 1591
    .end local v3    # "b":B
    :cond_15
    add-int/lit8 v2, v2, 0x7

    goto :goto_3

    .line 1598
    .end local v2    # "shift":I
    :cond_18
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method private blacklist requireBytes(I)V
    .registers 4
    .param p1, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1686
    if-ltz p1, :cond_a

    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    sub-int/2addr v0, v1

    if-gt p1, v0, :cond_a

    .line 1689
    return-void

    .line 1687
    :cond_a
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method private blacklist requirePosition(I)V
    .registers 3
    .param p1, "expectedPosition"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1714
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ne v0, p1, :cond_5

    .line 1717
    return-void

    .line 1715
    :cond_5
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method private blacklist requireWireType(I)V
    .registers 3
    .param p1, "requiredWireType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1692
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-ne v0, p1, :cond_9

    .line 1695
    return-void

    .line 1693
    :cond_9
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0
.end method

.method private blacklist skipBytes(I)V
    .registers 3
    .param p1, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1666
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireBytes(I)V

    .line 1668
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v0, p1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1669
    return-void
.end method

.method private blacklist skipGroup()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1672
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->endGroupTag:I

    .line 1673
    .local v0, "prevEndGroupTag":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-static {v1, v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->endGroupTag:I

    .line 1675
    :cond_f
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->getFieldNumber()I

    move-result v1

    const v2, 0x7fffffff

    if-eq v1, v2, :cond_1f

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->skipField()Z

    move-result v1

    if-nez v1, :cond_f

    .line 1676
    nop

    .line 1679
    :cond_1f
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->endGroupTag:I

    if-ne v1, v2, :cond_28

    .line 1682
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->endGroupTag:I

    .line 1683
    return-void

    .line 1680
    :cond_28
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method private blacklist skipVarint()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1643
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    sub-int/2addr v0, v1

    const/16 v1, 0xa

    if-lt v0, v1, :cond_1d

    .line 1644
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    .line 1645
    .local v0, "buffer":[B
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1646
    .local v2, "p":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_e
    if-ge v3, v1, :cond_1d

    .line 1647
    add-int/lit8 v4, v2, 0x1

    .end local v2    # "p":I
    .local v4, "p":I
    aget-byte v2, v0, v2

    if-ltz v2, :cond_19

    .line 1648
    iput v4, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1649
    return-void

    .line 1646
    :cond_19
    add-int/lit8 v3, v3, 0x1

    move v2, v4

    goto :goto_e

    .line 1653
    .end local v0    # "buffer":[B
    .end local v3    # "i":I
    .end local v4    # "p":I
    :cond_1d
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->skipVarintSlowPath()V

    .line 1654
    return-void
.end method

.method private blacklist skipVarintSlowPath()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1657
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_f

    .line 1658
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readByte()B

    move-result v1

    if-ltz v1, :cond_c

    .line 1659
    return-void

    .line 1657
    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1662
    .end local v0    # "i":I
    :cond_f
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method private blacklist verifyPackedFixed32Length(I)V
    .registers 3
    .param p1, "bytes"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1706
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireBytes(I)V

    .line 1707
    and-int/lit8 v0, p1, 0x3

    if-nez v0, :cond_8

    .line 1711
    return-void

    .line 1709
    :cond_8
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method private blacklist verifyPackedFixed64Length(I)V
    .registers 3
    .param p1, "bytes"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1698
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireBytes(I)V

    .line 1699
    and-int/lit8 v0, p1, 0x7

    if-nez v0, :cond_8

    .line 1703
    return-void

    .line 1701
    :cond_8
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method


# virtual methods
.method public blacklist getFieldNumber()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    const v1, 0x7fffffff

    if-eqz v0, :cond_a

    .line 97
    return v1

    .line 99
    :cond_a
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    .line 100
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->endGroupTag:I

    if-ne v0, v2, :cond_17

    .line 101
    return v1

    .line 103
    :cond_17
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    return v0
.end method

.method public blacklist getTag()I
    .registers 2

    .line 108
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    return v0
.end method

.method public blacklist getTotalBytesRead()I
    .registers 3

    .line 91
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->initialPos:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public blacklist mergeGroupField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 7
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 283
    .local p1, "target":Ljava/lang/Object;, "TT;"
    .local p2, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->endGroupTag:I

    .line 284
    .local v0, "prevEndGroupTag":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-static {v1, v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->endGroupTag:I

    .line 287
    :try_start_f
    invoke-interface {p2, p1, p0, p3}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 288
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->endGroupTag:I
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_21

    if-ne v1, v2, :cond_1c

    .line 293
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->endGroupTag:I

    .line 294
    nop

    .line 295
    return-void

    .line 289
    :cond_1c
    :try_start_1c
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    .end local v0    # "prevEndGroupTag":I
    .end local p0    # "this":Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;
    .end local p1    # "target":Ljava/lang/Object;, "TT;"
    .end local p2    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    .end local p3    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    throw v1
    :try_end_21
    .catchall {:try_start_1c .. :try_end_21} :catchall_21

    .line 293
    .restart local v0    # "prevEndGroupTag":I
    .restart local p0    # "this":Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;
    .restart local p1    # "target":Ljava/lang/Object;, "TT;"
    .restart local p2    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    .restart local p3    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    :catchall_21
    move-exception v1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->endGroupTag:I

    .line 294
    throw v1
.end method

.method public blacklist mergeMessageField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 8
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 237
    .local p1, "target":Ljava/lang/Object;, "TT;"
    .local p2, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 238
    .local v0, "size":I
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireBytes(I)V

    .line 241
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    .line 242
    .local v1, "prevLimit":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v0

    .line 243
    .local v2, "newLimit":I
    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    .line 246
    :try_start_e
    invoke-interface {p2, p1, p0, p3}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 247
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I
    :try_end_13
    .catchall {:try_start_e .. :try_end_13} :catchall_1e

    if-ne v3, v2, :cond_19

    .line 252
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    .line 253
    nop

    .line 254
    return-void

    .line 248
    :cond_19
    :try_start_19
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    .end local v0    # "size":I
    .end local v1    # "prevLimit":I
    .end local v2    # "newLimit":I
    .end local p0    # "this":Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;
    .end local p1    # "target":Ljava/lang/Object;, "TT;"
    .end local p2    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    .end local p3    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    throw v3
    :try_end_1e
    .catchall {:try_start_19 .. :try_end_1e} :catchall_1e

    .line 252
    .restart local v0    # "size":I
    .restart local v1    # "prevLimit":I
    .restart local v2    # "newLimit":I
    .restart local p0    # "this":Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;
    .restart local p1    # "target":Ljava/lang/Object;, "TT;"
    .restart local p2    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    .restart local p3    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    :catchall_1e
    move-exception v3

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    .line 253
    throw v3
.end method

.method public blacklist readBool()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 183
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    if-eqz v1, :cond_b

    const/4 v0, 0x1

    :cond_b
    return v0
.end method

.method public blacklist readBoolList(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 800
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Boolean;>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_50

    .line 801
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;

    .line 802
    .local v0, "plist":Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v3

    packed-switch v3, :pswitch_data_a0

    .line 828
    :pswitch_12
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 804
    :pswitch_17
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v3

    .line 805
    .local v3, "bytes":I
    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v4, v3

    .line 806
    .local v4, "fieldEndPos":I
    :goto_1e
    iget v5, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v5, v4, :cond_2f

    .line 807
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v5

    if-eqz v5, :cond_2a

    move v5, v1

    goto :goto_2b

    :cond_2a
    move v5, v2

    :goto_2b
    invoke-virtual {v0, v5}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->addBoolean(Z)V

    goto :goto_1e

    .line 809
    :cond_2f
    invoke-direct {p0, v4}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requirePosition(I)V

    .line 810
    nop

    .line 830
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;
    .end local v3    # "bytes":I
    .end local v4    # "fieldEndPos":I
    goto :goto_7e

    .line 813
    .restart local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;
    :goto_34
    :pswitch_34
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readBool()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->addBoolean(Z)V

    .line 815
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_42

    .line 816
    return-void

    .line 818
    :cond_42
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 819
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 820
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_4f

    .line 823
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 824
    return-void

    .line 826
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_4f
    goto :goto_34

    .line 831
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;
    :cond_50
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_aa

    .line 857
    :pswitch_59
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 833
    :pswitch_5e
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 834
    .local v0, "bytes":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v3, v0

    .line 835
    .local v3, "fieldEndPos":I
    :goto_65
    iget v4, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v4, v3, :cond_7a

    .line 836
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v4

    if-eqz v4, :cond_71

    move v4, v1

    goto :goto_72

    :cond_71
    move v4, v2

    :goto_72
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_65

    .line 838
    :cond_7a
    invoke-direct {p0, v3}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requirePosition(I)V

    .line 839
    nop

    .line 860
    .end local v0    # "bytes":I
    .end local v3    # "fieldEndPos":I
    :goto_7e
    return-void

    .line 842
    :goto_7f
    :pswitch_7f
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readBool()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 844
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_91

    .line 845
    return-void

    .line 847
    :cond_91
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 848
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 849
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_9e

    .line 852
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 853
    return-void

    .line 855
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_9e
    goto :goto_7f

    nop

    :pswitch_data_a0
    .packed-switch 0x0
        :pswitch_34
        :pswitch_12
        :pswitch_17
    .end packed-switch

    :pswitch_data_aa
    .packed-switch 0x0
        :pswitch_7f
        :pswitch_59
        :pswitch_5e
    .end packed-switch
.end method

.method public blacklist readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 299
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 300
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 301
    .local v0, "size":I
    if-nez v0, :cond_d

    .line 302
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    return-object v1

    .line 305
    :cond_d
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireBytes(I)V

    .line 307
    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->bufferIsImmutable:Z

    .line 309
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    .line 307
    if-eqz v1, :cond_1d

    .line 308
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    invoke-static {v2, v1, v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->wrap([BII)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    goto :goto_23

    .line 309
    :cond_1d
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    invoke-static {v2, v1, v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFrom([BII)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    :goto_23
    nop

    .line 310
    .local v1, "bytes":Landroid/net/http/internal/com/google/protobuf/ByteString;
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 311
    return-object v1
.end method

.method public blacklist readBytesList(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 984
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/com/google/protobuf/ByteString;>;"
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_25

    .line 989
    :goto_9
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 991
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 992
    return-void

    .line 994
    :cond_17
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 995
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 996
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_24

    .line 999
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1000
    return-void

    .line 1002
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_24
    goto :goto_9

    .line 985
    :cond_25
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0
.end method

.method public blacklist readDouble()D
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 141
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readDoubleList(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 352
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Double;>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    if-eqz v0, :cond_4c

    .line 353
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    .line 354
    .local v0, "plist":Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    packed-switch v1, :pswitch_data_9a

    .line 380
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 356
    :pswitch_15
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 357
    .local v1, "bytes":I
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->verifyPackedFixed64Length(I)V

    .line 358
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v1

    .line 359
    .local v2, "fieldEndPos":I
    :goto_1f
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v3, v2, :cond_2f

    .line 360
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian64_NoCheck()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->addDouble(D)V

    goto :goto_1f

    .line 382
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;
    .end local v1    # "bytes":I
    .end local v2    # "fieldEndPos":I
    :cond_2f
    goto :goto_78

    .line 365
    .restart local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;
    :goto_30
    :pswitch_30
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readDouble()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->addDouble(D)V

    .line 367
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 368
    return-void

    .line 370
    :cond_3e
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 371
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 372
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_4b

    .line 375
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 376
    return-void

    .line 378
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_4b
    goto :goto_30

    .line 383
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;
    :cond_4c
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_a2

    .line 409
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 385
    :pswitch_5a
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 386
    .local v0, "bytes":I
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->verifyPackedFixed64Length(I)V

    .line 387
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v1, v0

    .line 388
    .local v1, "fieldEndPos":I
    :goto_64
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v2, v1, :cond_78

    .line 389
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian64_NoCheck()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_64

    .line 412
    .end local v0    # "bytes":I
    .end local v1    # "fieldEndPos":I
    :cond_78
    :goto_78
    return-void

    .line 394
    :goto_79
    :pswitch_79
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 396
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_8b

    .line 397
    return-void

    .line 399
    :cond_8b
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 400
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 401
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_98

    .line 404
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 405
    return-void

    .line 407
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_98
    goto :goto_79

    nop

    :pswitch_data_9a
    .packed-switch 0x1
        :pswitch_30
        :pswitch_15
    .end packed-switch

    :pswitch_data_a2
    .packed-switch 0x1
        :pswitch_79
        :pswitch_5a
    .end packed-switch
.end method

.method public blacklist readEnum()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 322
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 323
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    return v0
.end method

.method public blacklist readEnumList(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1069
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_45

    .line 1070
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 1071
    .local v0, "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    packed-switch v1, :pswitch_data_8c

    .line 1096
    :pswitch_10
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 1073
    :pswitch_15
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 1074
    .local v1, "bytes":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v1

    .line 1075
    .local v2, "fieldEndPos":I
    :goto_1c
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v3, v2, :cond_28

    .line 1076
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    goto :goto_1c

    .line 1098
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .end local v1    # "bytes":I
    .end local v2    # "fieldEndPos":I
    :cond_28
    goto :goto_6a

    .line 1081
    .restart local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    :goto_29
    :pswitch_29
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readEnum()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 1083
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_37

    .line 1084
    return-void

    .line 1086
    :cond_37
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1087
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 1088
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_44

    .line 1091
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1092
    return-void

    .line 1094
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_44
    goto :goto_29

    .line 1099
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    :cond_45
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_96

    .line 1124
    :pswitch_4e
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 1101
    :pswitch_53
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 1102
    .local v0, "bytes":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v1, v0

    .line 1103
    .local v1, "fieldEndPos":I
    :goto_5a
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v2, v1, :cond_6a

    .line 1104
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5a

    .line 1127
    .end local v0    # "bytes":I
    .end local v1    # "fieldEndPos":I
    :cond_6a
    :goto_6a
    return-void

    .line 1109
    :goto_6b
    :pswitch_6b
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readEnum()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1111
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 1112
    return-void

    .line 1114
    :cond_7d
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1115
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 1116
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_8a

    .line 1119
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1120
    return-void

    .line 1122
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_8a
    goto :goto_6b

    nop

    :pswitch_data_8c
    .packed-switch 0x0
        :pswitch_29
        :pswitch_10
        :pswitch_15
    .end packed-switch

    :pswitch_data_96
    .packed-switch 0x0
        :pswitch_6b
        :pswitch_4e
        :pswitch_53
    .end packed-switch
.end method

.method public blacklist readFixed32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 176
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 177
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian32()I

    move-result v0

    return v0
.end method

.method public blacklist readFixed32List(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 736
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_48

    .line 737
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 738
    .local v0, "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    sparse-switch v1, :sswitch_data_92

    .line 764
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 749
    :goto_15
    :sswitch_15
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readFixed32()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 751
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 752
    return-void

    .line 754
    :cond_23
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 755
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 756
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_30

    .line 759
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 760
    return-void

    .line 762
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_30
    goto :goto_15

    .line 740
    :sswitch_31
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 741
    .local v1, "bytes":I
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->verifyPackedFixed32Length(I)V

    .line 742
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v1

    .line 743
    .local v2, "fieldEndPos":I
    :goto_3b
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v3, v2, :cond_47

    .line 744
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian32_NoCheck()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    goto :goto_3b

    .line 766
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .end local v1    # "bytes":I
    .end local v2    # "fieldEndPos":I
    :cond_47
    goto :goto_90

    .line 767
    :cond_48
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    sparse-switch v0, :sswitch_data_9c

    .line 793
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 778
    :goto_56
    :sswitch_56
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 780
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_68

    .line 781
    return-void

    .line 783
    :cond_68
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 784
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 785
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_75

    .line 788
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 789
    return-void

    .line 791
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_75
    goto :goto_56

    .line 769
    :sswitch_76
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 770
    .local v0, "bytes":I
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->verifyPackedFixed32Length(I)V

    .line 771
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v1, v0

    .line 772
    .local v1, "fieldEndPos":I
    :goto_80
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v2, v1, :cond_90

    .line 773
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian32_NoCheck()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_80

    .line 796
    .end local v0    # "bytes":I
    .end local v1    # "fieldEndPos":I
    :cond_90
    :goto_90
    return-void

    nop

    :sswitch_data_92
    .sparse-switch
        0x2 -> :sswitch_31
        0x5 -> :sswitch_15
    .end sparse-switch

    :sswitch_data_9c
    .sparse-switch
        0x2 -> :sswitch_76
        0x5 -> :sswitch_56
    .end sparse-switch
.end method

.method public blacklist readFixed64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 171
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian64()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readFixed64List(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 672
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_48

    .line 673
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    .line 674
    .local v0, "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    packed-switch v1, :pswitch_data_92

    .line 700
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 676
    :pswitch_15
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 677
    .local v1, "bytes":I
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->verifyPackedFixed64Length(I)V

    .line 678
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v1

    .line 679
    .local v2, "fieldEndPos":I
    :goto_1f
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v3, v2, :cond_2b

    .line 680
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian64_NoCheck()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    goto :goto_1f

    .line 702
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .end local v1    # "bytes":I
    .end local v2    # "fieldEndPos":I
    :cond_2b
    goto :goto_70

    .line 685
    .restart local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    :goto_2c
    :pswitch_2c
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readFixed64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 687
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 688
    return-void

    .line 690
    :cond_3a
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 691
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 692
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_47

    .line 695
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 696
    return-void

    .line 698
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_47
    goto :goto_2c

    .line 703
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    :cond_48
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_9a

    .line 729
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 705
    :pswitch_56
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 706
    .local v0, "bytes":I
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->verifyPackedFixed64Length(I)V

    .line 707
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v1, v0

    .line 708
    .local v1, "fieldEndPos":I
    :goto_60
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v2, v1, :cond_70

    .line 709
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian64_NoCheck()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_60

    .line 732
    .end local v0    # "bytes":I
    .end local v1    # "fieldEndPos":I
    :cond_70
    :goto_70
    return-void

    .line 714
    :goto_71
    :pswitch_71
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readFixed64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 716
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_83

    .line 717
    return-void

    .line 719
    :cond_83
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 720
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 721
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_90

    .line 724
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 725
    return-void

    .line 727
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_90
    goto :goto_71

    nop

    :pswitch_data_92
    .packed-switch 0x1
        :pswitch_2c
        :pswitch_15
    .end packed-switch

    :pswitch_data_9a
    .packed-switch 0x1
        :pswitch_71
        :pswitch_56
    .end packed-switch
.end method

.method public blacklist readFloat()F
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 147
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public blacklist readFloatList(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 416
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Float;>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    if-eqz v0, :cond_4c

    .line 417
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    .line 418
    .local v0, "plist":Landroid/net/http/internal/com/google/protobuf/FloatArrayList;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    sparse-switch v1, :sswitch_data_9a

    .line 444
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 429
    :goto_15
    :sswitch_15
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readFloat()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->addFloat(F)V

    .line 431
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 432
    return-void

    .line 434
    :cond_23
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 435
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 436
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_30

    .line 439
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 440
    return-void

    .line 442
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_30
    goto :goto_15

    .line 420
    :sswitch_31
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 421
    .local v1, "bytes":I
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->verifyPackedFixed32Length(I)V

    .line 422
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v1

    .line 423
    .local v2, "fieldEndPos":I
    :goto_3b
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v3, v2, :cond_4b

    .line 424
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian32_NoCheck()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->addFloat(F)V

    goto :goto_3b

    .line 446
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/FloatArrayList;
    .end local v1    # "bytes":I
    .end local v2    # "fieldEndPos":I
    :cond_4b
    goto :goto_98

    .line 447
    :cond_4c
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    sparse-switch v0, :sswitch_data_a4

    .line 473
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 458
    :goto_5a
    :sswitch_5a
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readFloat()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 460
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 461
    return-void

    .line 463
    :cond_6c
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 464
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 465
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_79

    .line 468
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 469
    return-void

    .line 471
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_79
    goto :goto_5a

    .line 449
    :sswitch_7a
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 450
    .local v0, "bytes":I
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->verifyPackedFixed32Length(I)V

    .line 451
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v1, v0

    .line 452
    .local v1, "fieldEndPos":I
    :goto_84
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v2, v1, :cond_98

    .line 453
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian32_NoCheck()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_84

    .line 476
    .end local v0    # "bytes":I
    .end local v1    # "fieldEndPos":I
    :cond_98
    :goto_98
    return-void

    nop

    :sswitch_data_9a
    .sparse-switch
        0x2 -> :sswitch_31
        0x5 -> :sswitch_15
    .end sparse-switch

    :sswitch_data_a4
    .sparse-switch
        0x2 -> :sswitch_7a
        0x5 -> :sswitch_5a
    .end sparse-switch
.end method

.method public blacklist readGroup(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 4
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 260
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 261
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readGroup(Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public blacklist readGroupBySchemaWithCheck(Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 4
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 268
    .local p1, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 269
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readGroup(Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public blacklist readGroupList(Ljava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 7
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 961
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<TT;>;"
    .local p2, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_25

    .line 964
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    .line 966
    .local v0, "listTag":I
    :goto_b
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readGroup(Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 968
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 969
    return-void

    .line 971
    :cond_19
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 972
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 973
    .local v2, "nextTag":I
    if-eq v2, v0, :cond_24

    .line 976
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 977
    return-void

    .line 979
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_24
    goto :goto_b

    .line 962
    .end local v0    # "listTag":I
    :cond_25
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0
.end method

.method public blacklist readGroupList(Ljava/util/List;Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 5
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "TT;>;",
            "Ljava/lang/Class<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 952
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<TT;>;"
    .local p2, "targetType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    .line 953
    .local v0, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    invoke-virtual {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readGroupList(Ljava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 954
    return-void
.end method

.method public blacklist readInt32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 165
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    return v0
.end method

.method public blacklist readInt32List(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 608
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_49

    .line 609
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 610
    .local v0, "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    packed-switch v1, :pswitch_data_94

    .line 636
    :pswitch_10
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 612
    :pswitch_15
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 613
    .local v1, "bytes":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v1

    .line 614
    .local v2, "fieldEndPos":I
    :goto_1c
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v3, v2, :cond_28

    .line 615
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    goto :goto_1c

    .line 617
    :cond_28
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requirePosition(I)V

    .line 618
    nop

    .line 638
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .end local v1    # "bytes":I
    .end local v2    # "fieldEndPos":I
    goto :goto_72

    .line 621
    .restart local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    :goto_2d
    :pswitch_2d
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readInt32()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 623
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 624
    return-void

    .line 626
    :cond_3b
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 627
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 628
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_48

    .line 631
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 632
    return-void

    .line 634
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_48
    goto :goto_2d

    .line 639
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    :cond_49
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_9e

    .line 665
    :pswitch_52
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 641
    :pswitch_57
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 642
    .local v0, "bytes":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v1, v0

    .line 643
    .local v1, "fieldEndPos":I
    :goto_5e
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v2, v1, :cond_6e

    .line 644
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5e

    .line 646
    :cond_6e
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requirePosition(I)V

    .line 647
    nop

    .line 668
    .end local v0    # "bytes":I
    .end local v1    # "fieldEndPos":I
    :goto_72
    return-void

    .line 650
    :goto_73
    :pswitch_73
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 652
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_85

    .line 653
    return-void

    .line 655
    :cond_85
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 656
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 657
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_92

    .line 660
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 661
    return-void

    .line 663
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_92
    goto :goto_73

    nop

    :pswitch_data_94
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_10
        :pswitch_15
    .end packed-switch

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_73
        :pswitch_52
        :pswitch_57
    .end packed-switch
.end method

.method public blacklist readInt64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 159
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint64()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readInt64List(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 544
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_49

    .line 545
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    .line 546
    .local v0, "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    packed-switch v1, :pswitch_data_94

    .line 572
    :pswitch_10
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 548
    :pswitch_15
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 549
    .local v1, "bytes":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v1

    .line 550
    .local v2, "fieldEndPos":I
    :goto_1c
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v3, v2, :cond_28

    .line 551
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint64()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    goto :goto_1c

    .line 553
    :cond_28
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requirePosition(I)V

    .line 554
    nop

    .line 574
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .end local v1    # "bytes":I
    .end local v2    # "fieldEndPos":I
    goto :goto_72

    .line 557
    .restart local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    :goto_2d
    :pswitch_2d
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readInt64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 559
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 560
    return-void

    .line 562
    :cond_3b
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 563
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 564
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_48

    .line 567
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 568
    return-void

    .line 570
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_48
    goto :goto_2d

    .line 575
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    :cond_49
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_9e

    .line 601
    :pswitch_52
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 577
    :pswitch_57
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 578
    .local v0, "bytes":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v1, v0

    .line 579
    .local v1, "fieldEndPos":I
    :goto_5e
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v2, v1, :cond_6e

    .line 580
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint64()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5e

    .line 582
    :cond_6e
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requirePosition(I)V

    .line 583
    nop

    .line 604
    .end local v0    # "bytes":I
    .end local v1    # "fieldEndPos":I
    :goto_72
    return-void

    .line 586
    :goto_73
    :pswitch_73
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readInt64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 588
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_85

    .line 589
    return-void

    .line 591
    :cond_85
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 592
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 593
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_92

    .line 596
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 597
    return-void

    .line 599
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_92
    goto :goto_73

    nop

    :pswitch_data_94
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_10
        :pswitch_15
    .end packed-switch

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_73
        :pswitch_52
        :pswitch_57
    .end packed-switch
.end method

.method public blacklist readMap(Ljava/util/Map;Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 13
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "TK;TV;>;",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "TK;TV;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1388
    .local p1, "target":Ljava/util/Map;, "Ljava/util/Map<TK;TV;>;"
    .local p2, "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 1389
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 1390
    .local v0, "size":I
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireBytes(I)V

    .line 1393
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    .line 1394
    .local v1, "prevLimit":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v0

    .line 1395
    .local v2, "newLimit":I
    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    .line 1398
    :try_start_12
    iget-object v3, p2, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->defaultKey:Ljava/lang/Object;

    .line 1399
    .local v3, "key":Ljava/lang/Object;, "TK;"
    iget-object v4, p2, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->defaultValue:Ljava/lang/Object;

    .line 1401
    .local v4, "value":Ljava/lang/Object;, "TV;"
    :goto_16
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->getFieldNumber()I

    move-result v5

    .line 1402
    .local v5, "number":I
    const v6, 0x7fffffff

    if-ne v5, v6, :cond_28

    .line 1403
    nop

    .line 1431
    .end local v5    # "number":I
    invoke-interface {p1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_23
    .catchall {:try_start_12 .. :try_end_23} :catchall_61

    .line 1434
    nop

    .end local v3    # "key":Ljava/lang/Object;, "TK;"
    .end local v4    # "value":Ljava/lang/Object;, "TV;"
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    .line 1435
    nop

    .line 1436
    return-void

    .line 1406
    .restart local v3    # "key":Ljava/lang/Object;, "TK;"
    .restart local v4    # "value":Ljava/lang/Object;, "TV;"
    .restart local v5    # "number":I
    :cond_28
    const-string v6, "Unable to parse map entry."

    packed-switch v5, :pswitch_data_66

    .line 1419
    :try_start_2d
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->skipField()Z

    move-result v7

    goto :goto_4b

    .line 1411
    :pswitch_32
    iget-object v7, p2, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->valueType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    iget-object v8, p2, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->defaultValue:Ljava/lang/Object;

    .line 1415
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    .line 1413
    invoke-direct {p0, v7, v8, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readField(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v6

    move-object v4, v6

    .line 1417
    goto :goto_4d

    .line 1408
    :pswitch_40
    iget-object v7, p2, Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;->keyType:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    const/4 v8, 0x0

    invoke-direct {p0, v7, v8, v8}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readField(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v6

    move-object v3, v6

    .line 1409
    goto :goto_4d

    .line 1424
    :catch_49
    move-exception v7

    goto :goto_54

    .line 1419
    :goto_4b
    if-eqz v7, :cond_4e

    .line 1429
    :goto_4d
    goto :goto_5a

    .line 1420
    :cond_4e
    new-instance v7, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {v7, v6}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .end local v0    # "size":I
    .end local v1    # "prevLimit":I
    .end local v2    # "newLimit":I
    .end local v3    # "key":Ljava/lang/Object;, "TK;"
    .end local v4    # "value":Ljava/lang/Object;, "TV;"
    .end local v5    # "number":I
    .end local p0    # "this":Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;
    .end local p1    # "target":Ljava/util/Map;, "Ljava/util/Map<TK;TV;>;"
    .end local p2    # "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    .end local p3    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    throw v7
    :try_end_54
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_2d .. :try_end_54} :catch_49
    .catchall {:try_start_2d .. :try_end_54} :catchall_61

    .line 1426
    .restart local v0    # "size":I
    .restart local v1    # "prevLimit":I
    .restart local v2    # "newLimit":I
    .restart local v3    # "key":Ljava/lang/Object;, "TK;"
    .restart local v4    # "value":Ljava/lang/Object;, "TV;"
    .restart local v5    # "number":I
    .local v7, "ignore":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;
    .restart local p0    # "this":Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;
    .restart local p1    # "target":Ljava/util/Map;, "Ljava/util/Map<TK;TV;>;"
    .restart local p2    # "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    .restart local p3    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    :goto_54
    :try_start_54
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->skipField()Z

    move-result v8

    if-eqz v8, :cond_5b

    .line 1430
    .end local v5    # "number":I
    .end local v7    # "ignore":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;
    :goto_5a
    goto :goto_16

    .line 1427
    .restart local v5    # "number":I
    .restart local v7    # "ignore":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;
    :cond_5b
    new-instance v8, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    invoke-direct {v8, v6, v7}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;Ljava/io/IOException;)V

    .end local v0    # "size":I
    .end local v1    # "prevLimit":I
    .end local v2    # "newLimit":I
    .end local p0    # "this":Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;
    .end local p1    # "target":Ljava/util/Map;, "Ljava/util/Map<TK;TV;>;"
    .end local p2    # "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    .end local p3    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    throw v8
    :try_end_61
    .catchall {:try_start_54 .. :try_end_61} :catchall_61

    .line 1434
    .end local v3    # "key":Ljava/lang/Object;, "TK;"
    .end local v4    # "value":Ljava/lang/Object;, "TV;"
    .end local v5    # "number":I
    .end local v7    # "ignore":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;
    .restart local v0    # "size":I
    .restart local v1    # "prevLimit":I
    .restart local v2    # "newLimit":I
    .restart local p0    # "this":Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;
    .restart local p1    # "target":Ljava/util/Map;, "Ljava/util/Map<TK;TV;>;"
    .restart local p2    # "metadata":Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    .restart local p3    # "extensionRegistry":Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    :catchall_61
    move-exception v3

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    .line 1435
    throw v3

    nop

    :pswitch_data_66
    .packed-switch 0x1
        :pswitch_40
        :pswitch_32
    .end packed-switch
.end method

.method public blacklist readMessage(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 4
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 215
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 216
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readMessage(Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public blacklist readMessageBySchemaWithCheck(Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 4
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    .local p1, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 223
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readMessage(Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public blacklist readMessageList(Ljava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 7
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 926
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<TT;>;"
    .local p2, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_25

    .line 929
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    .line 931
    .local v0, "listTag":I
    :goto_b
    invoke-direct {p0, p2, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readMessage(Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 933
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 934
    return-void

    .line 936
    :cond_19
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 937
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 938
    .local v2, "nextTag":I
    if-eq v2, v0, :cond_24

    .line 941
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 942
    return-void

    .line 944
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_24
    goto :goto_b

    .line 927
    .end local v0    # "listTag":I
    :cond_25
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0
.end method

.method public blacklist readMessageList(Ljava/util/List;Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 5
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "TT;>;",
            "Ljava/lang/Class<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 918
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<TT;>;"
    .local p2, "targetType":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    .line 919
    .local v0, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    invoke-virtual {p0, p1, v0, p3}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readMessageList(Ljava/util/List;Landroid/net/http/internal/com/google/protobuf/Schema;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 920
    return-void
.end method

.method public blacklist readSFixed32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 328
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 329
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian32()I

    move-result v0

    return v0
.end method

.method public blacklist readSFixed32List(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1131
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_48

    .line 1132
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 1133
    .local v0, "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    sparse-switch v1, :sswitch_data_92

    .line 1159
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 1144
    :goto_15
    :sswitch_15
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readSFixed32()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 1146
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 1147
    return-void

    .line 1149
    :cond_23
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1150
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 1151
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_30

    .line 1154
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1155
    return-void

    .line 1157
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_30
    goto :goto_15

    .line 1135
    :sswitch_31
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 1136
    .local v1, "bytes":I
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->verifyPackedFixed32Length(I)V

    .line 1137
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v1

    .line 1138
    .local v2, "fieldEndPos":I
    :goto_3b
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v3, v2, :cond_47

    .line 1139
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian32_NoCheck()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    goto :goto_3b

    .line 1161
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .end local v1    # "bytes":I
    .end local v2    # "fieldEndPos":I
    :cond_47
    goto :goto_90

    .line 1162
    :cond_48
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    sparse-switch v0, :sswitch_data_9c

    .line 1188
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 1173
    :goto_56
    :sswitch_56
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readSFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1175
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_68

    .line 1176
    return-void

    .line 1178
    :cond_68
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1179
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 1180
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_75

    .line 1183
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1184
    return-void

    .line 1186
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_75
    goto :goto_56

    .line 1164
    :sswitch_76
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 1165
    .local v0, "bytes":I
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->verifyPackedFixed32Length(I)V

    .line 1166
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v1, v0

    .line 1167
    .local v1, "fieldEndPos":I
    :goto_80
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v2, v1, :cond_90

    .line 1168
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian32_NoCheck()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_80

    .line 1191
    .end local v0    # "bytes":I
    .end local v1    # "fieldEndPos":I
    :cond_90
    :goto_90
    return-void

    nop

    :sswitch_data_92
    .sparse-switch
        0x2 -> :sswitch_31
        0x5 -> :sswitch_15
    .end sparse-switch

    :sswitch_data_9c
    .sparse-switch
        0x2 -> :sswitch_76
        0x5 -> :sswitch_56
    .end sparse-switch
.end method

.method public blacklist readSFixed64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 334
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 335
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian64()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readSFixed64List(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1195
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_48

    .line 1196
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    .line 1197
    .local v0, "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    packed-switch v1, :pswitch_data_92

    .line 1223
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 1199
    :pswitch_15
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 1200
    .local v1, "bytes":I
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->verifyPackedFixed64Length(I)V

    .line 1201
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v1

    .line 1202
    .local v2, "fieldEndPos":I
    :goto_1f
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v3, v2, :cond_2b

    .line 1203
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian64_NoCheck()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    goto :goto_1f

    .line 1225
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .end local v1    # "bytes":I
    .end local v2    # "fieldEndPos":I
    :cond_2b
    goto :goto_70

    .line 1208
    .restart local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    :goto_2c
    :pswitch_2c
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readSFixed64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 1210
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 1211
    return-void

    .line 1213
    :cond_3a
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1214
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 1215
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_47

    .line 1218
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1219
    return-void

    .line 1221
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_47
    goto :goto_2c

    .line 1226
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    :cond_48
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_9a

    .line 1252
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 1228
    :pswitch_56
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 1229
    .local v0, "bytes":I
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->verifyPackedFixed64Length(I)V

    .line 1230
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v1, v0

    .line 1231
    .local v1, "fieldEndPos":I
    :goto_60
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v2, v1, :cond_70

    .line 1232
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readLittleEndian64_NoCheck()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_60

    .line 1255
    .end local v0    # "bytes":I
    .end local v1    # "fieldEndPos":I
    :cond_70
    :goto_70
    return-void

    .line 1237
    :goto_71
    :pswitch_71
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readSFixed64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1239
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_83

    .line 1240
    return-void

    .line 1242
    :cond_83
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1243
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 1244
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_90

    .line 1247
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1248
    return-void

    .line 1250
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_90
    goto :goto_71

    nop

    :pswitch_data_92
    .packed-switch 0x1
        :pswitch_2c
        :pswitch_15
    .end packed-switch

    :pswitch_data_9a
    .packed-switch 0x1
        :pswitch_71
        :pswitch_56
    .end packed-switch
.end method

.method public blacklist readSInt32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 340
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 341
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v0

    return v0
.end method

.method public blacklist readSInt32List(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1259
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_49

    .line 1260
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 1261
    .local v0, "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    packed-switch v1, :pswitch_data_94

    .line 1286
    :pswitch_10
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 1263
    :pswitch_15
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 1264
    .local v1, "bytes":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v1

    .line 1265
    .local v2, "fieldEndPos":I
    :goto_1c
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v3, v2, :cond_2c

    .line 1266
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v3

    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    goto :goto_1c

    .line 1288
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .end local v1    # "bytes":I
    .end local v2    # "fieldEndPos":I
    :cond_2c
    goto :goto_72

    .line 1271
    .restart local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    :goto_2d
    :pswitch_2d
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readSInt32()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 1273
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 1274
    return-void

    .line 1276
    :cond_3b
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1277
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 1278
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_48

    .line 1281
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1282
    return-void

    .line 1284
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_48
    goto :goto_2d

    .line 1289
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    :cond_49
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_9e

    .line 1314
    :pswitch_52
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 1291
    :pswitch_57
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 1292
    .local v0, "bytes":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v1, v0

    .line 1293
    .local v1, "fieldEndPos":I
    :goto_5e
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v2, v1, :cond_72

    .line 1294
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5e

    .line 1317
    .end local v0    # "bytes":I
    .end local v1    # "fieldEndPos":I
    :cond_72
    :goto_72
    return-void

    .line 1299
    :goto_73
    :pswitch_73
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readSInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1301
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_85

    .line 1302
    return-void

    .line 1304
    :cond_85
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1305
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 1306
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_92

    .line 1309
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1310
    return-void

    .line 1312
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_92
    goto :goto_73

    nop

    :pswitch_data_94
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_10
        :pswitch_15
    .end packed-switch

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_73
        :pswitch_52
        :pswitch_57
    .end packed-switch
.end method

.method public blacklist readSInt64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 346
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 347
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint64()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readSInt64List(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1321
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_49

    .line 1322
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    .line 1323
    .local v0, "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    packed-switch v1, :pswitch_data_94

    .line 1348
    :pswitch_10
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 1325
    :pswitch_15
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 1326
    .local v1, "bytes":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v1

    .line 1327
    .local v2, "fieldEndPos":I
    :goto_1c
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v3, v2, :cond_2c

    .line 1328
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint64()J

    move-result-wide v3

    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    goto :goto_1c

    .line 1350
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .end local v1    # "bytes":I
    .end local v2    # "fieldEndPos":I
    :cond_2c
    goto :goto_72

    .line 1333
    .restart local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    :goto_2d
    :pswitch_2d
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readSInt64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 1335
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 1336
    return-void

    .line 1338
    :cond_3b
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1339
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 1340
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_48

    .line 1343
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1344
    return-void

    .line 1346
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_48
    goto :goto_2d

    .line 1351
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    :cond_49
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_9e

    .line 1376
    :pswitch_52
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 1353
    :pswitch_57
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 1354
    .local v0, "bytes":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v1, v0

    .line 1355
    .local v1, "fieldEndPos":I
    :goto_5e
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v2, v1, :cond_72

    .line 1356
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint64()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5e

    .line 1379
    .end local v0    # "bytes":I
    .end local v1    # "fieldEndPos":I
    :cond_72
    :goto_72
    return-void

    .line 1361
    :goto_73
    :pswitch_73
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readSInt64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1363
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_85

    .line 1364
    return-void

    .line 1366
    :cond_85
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1367
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 1368
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_92

    .line 1371
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1372
    return-void

    .line 1374
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_92
    goto :goto_73

    nop

    :pswitch_data_94
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_10
        :pswitch_15
    .end packed-switch

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_73
        :pswitch_52
        :pswitch_57
    .end packed-switch
.end method

.method public blacklist readString()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 188
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readStringInternal(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist readStringInternal(Z)Ljava/lang/String;
    .registers 7
    .param p1, "requireUtf8"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 197
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 198
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 199
    .local v0, "size":I
    if-nez v0, :cond_d

    .line 200
    const-string v1, ""

    return-object v1

    .line 203
    :cond_d
    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireBytes(I)V

    .line 204
    if-eqz p1, :cond_25

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v3, v0

    invoke-static {v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Utf8;->isValidUtf8([BII)Z

    move-result v1

    if-eqz v1, :cond_20

    goto :goto_25

    .line 205
    :cond_20
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 207
    :cond_25
    :goto_25
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    sget-object v4, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 208
    .local v1, "result":Ljava/lang/String;
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 209
    return-object v1
.end method

.method public blacklist readStringList(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 864
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readStringListInternal(Ljava/util/List;Z)V

    .line 865
    return-void
.end method

.method public blacklist readStringListInternal(Ljava/util/List;Z)V
    .registers 7
    .param p2, "requireUtf8"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 874
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4a

    .line 878
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    if-eqz v0, :cond_2e

    if-nez p2, :cond_2e

    .line 879
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    .line 881
    .local v0, "lazyList":Landroid/net/http/internal/com/google/protobuf/LazyStringList;
    :goto_12
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->add(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 883
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 884
    return-void

    .line 886
    :cond_20
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 887
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 888
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_2d

    .line 891
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 892
    return-void

    .line 894
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_2d
    goto :goto_12

    .line 897
    .end local v0    # "lazyList":Landroid/net/http/internal/com/google/protobuf/LazyStringList;
    :cond_2e
    :goto_2e
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readStringInternal(Z)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 899
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 900
    return-void

    .line 902
    :cond_3c
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 903
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 904
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_49

    .line 907
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 908
    return-void

    .line 910
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_49
    goto :goto_2e

    .line 875
    :cond_4a
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0
.end method

.method public blacklist readStringListRequireUtf8(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 869
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readStringListInternal(Ljava/util/List;Z)V

    .line 870
    return-void
.end method

.method public blacklist readStringRequireUtf8()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readStringInternal(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist readUInt32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 316
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 317
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    return v0
.end method

.method public blacklist readUInt32List(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1007
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    if-eqz v0, :cond_45

    .line 1008
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 1009
    .local v0, "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    packed-switch v1, :pswitch_data_8c

    .line 1034
    :pswitch_10
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 1011
    :pswitch_15
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 1012
    .local v1, "bytes":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v1

    .line 1013
    .local v2, "fieldEndPos":I
    :goto_1c
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v3, v2, :cond_28

    .line 1014
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    goto :goto_1c

    .line 1036
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .end local v1    # "bytes":I
    .end local v2    # "fieldEndPos":I
    :cond_28
    goto :goto_6a

    .line 1019
    .restart local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    :goto_29
    :pswitch_29
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readUInt32()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 1021
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_37

    .line 1022
    return-void

    .line 1024
    :cond_37
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1025
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 1026
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_44

    .line 1029
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1030
    return-void

    .line 1032
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_44
    goto :goto_29

    .line 1037
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    :cond_45
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_96

    .line 1062
    :pswitch_4e
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 1039
    :pswitch_53
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 1040
    .local v0, "bytes":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v1, v0

    .line 1041
    .local v1, "fieldEndPos":I
    :goto_5a
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v2, v1, :cond_6a

    .line 1042
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5a

    .line 1065
    .end local v0    # "bytes":I
    .end local v1    # "fieldEndPos":I
    :cond_6a
    :goto_6a
    return-void

    .line 1047
    :goto_6b
    :pswitch_6b
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readUInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1049
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 1050
    return-void

    .line 1052
    :cond_7d
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1053
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 1054
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_8a

    .line 1057
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1058
    return-void

    .line 1060
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_8a
    goto :goto_6b

    nop

    :pswitch_data_8c
    .packed-switch 0x0
        :pswitch_29
        :pswitch_10
        :pswitch_15
    .end packed-switch

    :pswitch_data_96
    .packed-switch 0x0
        :pswitch_6b
        :pswitch_4e
        :pswitch_53
    .end packed-switch
.end method

.method public blacklist readUInt64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 152
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requireWireType(I)V

    .line 153
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint64()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readUInt64List(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 480
    .local p1, "target":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    if-eqz v0, :cond_49

    .line 481
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    .line 482
    .local v0, "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    packed-switch v1, :pswitch_data_94

    .line 508
    :pswitch_10
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v1

    throw v1

    .line 484
    :pswitch_15
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 485
    .local v1, "bytes":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v2, v1

    .line 486
    .local v2, "fieldEndPos":I
    :goto_1c
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v3, v2, :cond_28

    .line 487
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint64()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    goto :goto_1c

    .line 489
    :cond_28
    invoke-direct {p0, v2}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requirePosition(I)V

    .line 490
    nop

    .line 510
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .end local v1    # "bytes":I
    .end local v2    # "fieldEndPos":I
    goto :goto_72

    .line 493
    .restart local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    :goto_2d
    :pswitch_2d
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readUInt64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 495
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 496
    return-void

    .line 498
    :cond_3b
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 499
    .local v1, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v2

    .line 500
    .local v2, "nextTag":I
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v2, v3, :cond_48

    .line 503
    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 504
    return-void

    .line 506
    .end local v1    # "prevPos":I
    .end local v2    # "nextTag":I
    :cond_48
    goto :goto_2d

    .line 511
    .end local v0    # "plist":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    :cond_49
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_9e

    .line 537
    :pswitch_52
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 513
    :pswitch_57
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    .line 514
    .local v0, "bytes":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    add-int/2addr v1, v0

    .line 515
    .local v1, "fieldEndPos":I
    :goto_5e
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    if-ge v2, v1, :cond_6e

    .line 516
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint64()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5e

    .line 518
    :cond_6e
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->requirePosition(I)V

    .line 519
    nop

    .line 540
    .end local v0    # "bytes":I
    .end local v1    # "fieldEndPos":I
    :goto_72
    return-void

    .line 522
    :goto_73
    :pswitch_73
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readUInt64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 524
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_85

    .line 525
    return-void

    .line 527
    :cond_85
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 528
    .local v0, "prevPos":I
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v1

    .line 529
    .local v1, "nextTag":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    if-eq v1, v2, :cond_92

    .line 532
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 533
    return-void

    .line 535
    .end local v0    # "prevPos":I
    .end local v1    # "nextTag":I
    :cond_92
    goto :goto_73

    nop

    :pswitch_data_94
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_10
        :pswitch_15
    .end packed-switch

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_73
        :pswitch_52
        :pswitch_57
    .end packed-switch
.end method

.method public blacklist readVarint64()J
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1533
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1535
    .local v0, "i":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    if-eq v1, v0, :cond_cc

    .line 1539
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->buffer:[B

    .line 1542
    .local v1, "buffer":[B
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "i":I
    .local v2, "i":I
    aget-byte v0, v1, v0

    move v3, v0

    .local v3, "y":I
    if-ltz v0, :cond_13

    .line 1543
    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1544
    int-to-long v4, v3

    return-wide v4

    .line 1545
    :cond_13
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->limit:I

    sub-int/2addr v0, v2

    const/16 v4, 0x9

    if-ge v0, v4, :cond_1f

    .line 1546
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint64SlowPath()J

    move-result-wide v4

    return-wide v4

    .line 1547
    :cond_1f
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "i":I
    .restart local v0    # "i":I
    aget-byte v2, v1, v2

    shl-int/lit8 v2, v2, 0x7

    xor-int/2addr v2, v3

    move v3, v2

    if-gez v2, :cond_2e

    .line 1548
    xor-int/lit8 v2, v3, -0x80

    int-to-long v4, v2

    .local v4, "x":J
    goto/16 :goto_c9

    .line 1549
    .end local v4    # "x":J
    :cond_2e
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "i":I
    .restart local v2    # "i":I
    aget-byte v0, v1, v0

    shl-int/lit8 v0, v0, 0xe

    xor-int/2addr v0, v3

    move v3, v0

    if-ltz v0, :cond_3e

    .line 1550
    xor-int/lit16 v0, v3, 0x3f80

    int-to-long v4, v0

    move v0, v2

    .restart local v4    # "x":J
    goto/16 :goto_c9

    .line 1551
    .end local v4    # "x":J
    :cond_3e
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "i":I
    .restart local v0    # "i":I
    aget-byte v2, v1, v2

    shl-int/lit8 v2, v2, 0x15

    xor-int/2addr v2, v3

    move v3, v2

    if-gez v2, :cond_4f

    .line 1552
    const v2, -0x1fc080

    xor-int/2addr v2, v3

    int-to-long v4, v2

    .restart local v4    # "x":J
    goto/16 :goto_c9

    .line 1553
    .end local v4    # "x":J
    :cond_4f
    int-to-long v4, v3

    add-int/lit8 v2, v0, 0x1

    .end local v0    # "i":I
    .restart local v2    # "i":I
    aget-byte v0, v1, v0

    int-to-long v6, v0

    const/16 v0, 0x1c

    shl-long/2addr v6, v0

    xor-long/2addr v4, v6

    move-wide v6, v4

    .local v6, "x":J
    const-wide/16 v8, 0x0

    cmp-long v0, v4, v8

    if-ltz v0, :cond_66

    .line 1554
    const-wide/32 v4, 0xfe03f80

    xor-long/2addr v4, v6

    move v0, v2

    .end local v6    # "x":J
    .restart local v4    # "x":J
    goto :goto_c9

    .line 1555
    .end local v4    # "x":J
    .restart local v6    # "x":J
    :cond_66
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "i":I
    .restart local v0    # "i":I
    aget-byte v2, v1, v2

    int-to-long v4, v2

    const/16 v2, 0x23

    shl-long/2addr v4, v2

    xor-long/2addr v4, v6

    move-wide v6, v4

    cmp-long v2, v4, v8

    if-gez v2, :cond_7b

    .line 1556
    const-wide v4, -0x7f01fc080L

    xor-long/2addr v4, v6

    .end local v6    # "x":J
    .restart local v4    # "x":J
    goto :goto_c9

    .line 1557
    .end local v4    # "x":J
    .restart local v6    # "x":J
    :cond_7b
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "i":I
    .restart local v2    # "i":I
    aget-byte v0, v1, v0

    int-to-long v4, v0

    const/16 v0, 0x2a

    shl-long/2addr v4, v0

    xor-long/2addr v4, v6

    move-wide v6, v4

    cmp-long v0, v4, v8

    if-ltz v0, :cond_91

    .line 1558
    const-wide v4, 0x3f80fe03f80L

    xor-long/2addr v4, v6

    move v0, v2

    .end local v6    # "x":J
    .restart local v4    # "x":J
    goto :goto_c9

    .line 1559
    .end local v4    # "x":J
    .restart local v6    # "x":J
    :cond_91
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "i":I
    .restart local v0    # "i":I
    aget-byte v2, v1, v2

    int-to-long v4, v2

    const/16 v2, 0x31

    shl-long/2addr v4, v2

    xor-long/2addr v4, v6

    move-wide v6, v4

    cmp-long v2, v4, v8

    if-gez v2, :cond_a6

    .line 1560
    const-wide v4, -0x1fc07f01fc080L

    xor-long/2addr v4, v6

    .end local v6    # "x":J
    .restart local v4    # "x":J
    goto :goto_c9

    .line 1569
    .end local v4    # "x":J
    .restart local v6    # "x":J
    :cond_a6
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "i":I
    .restart local v2    # "i":I
    aget-byte v0, v1, v0

    int-to-long v4, v0

    const/16 v0, 0x38

    shl-long/2addr v4, v0

    xor-long/2addr v4, v6

    .line 1570
    .end local v6    # "x":J
    .restart local v4    # "x":J
    const-wide v6, 0xfe03f80fe03f80L

    xor-long/2addr v4, v6

    .line 1579
    cmp-long v0, v4, v8

    if-gez v0, :cond_c8

    .line 1580
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "i":I
    .restart local v0    # "i":I
    aget-byte v2, v1, v2

    int-to-long v6, v2

    cmp-long v2, v6, v8

    if-ltz v2, :cond_c3

    goto :goto_c9

    .line 1581
    :cond_c3
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 1579
    .end local v0    # "i":I
    .restart local v2    # "i":I
    :cond_c8
    move v0, v2

    .line 1585
    .end local v2    # "i":I
    .restart local v0    # "i":I
    :goto_c9
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->pos:I

    .line 1586
    return-wide v4

    .line 1536
    .end local v1    # "buffer":[B
    .end local v3    # "y":I
    .end local v4    # "x":J
    :cond_cc
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method public blacklist skipField()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->isAtEnd()Z

    move-result v0

    if-nez v0, :cond_37

    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->endGroupTag:I

    if-ne v0, v1, :cond_d

    goto :goto_37

    .line 117
    :cond_d
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->tag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_3a

    .line 134
    :pswitch_17
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 128
    :pswitch_1c
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->skipBytes(I)V

    .line 129
    return v1

    .line 131
    :pswitch_21
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->skipGroup()V

    .line 132
    return v1

    .line 125
    :pswitch_25
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->readVarint32()I

    move-result v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->skipBytes(I)V

    .line 126
    return v1

    .line 122
    :pswitch_2d
    const/16 v0, 0x8

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->skipBytes(I)V

    .line 123
    return v1

    .line 119
    :pswitch_33
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/BinaryReader$SafeHeapReader;->skipVarint()V

    .line 120
    return v1

    .line 114
    :cond_37
    :goto_37
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_33
        :pswitch_2d
        :pswitch_25
        :pswitch_21
        :pswitch_17
        :pswitch_1c
    .end packed-switch
.end method
