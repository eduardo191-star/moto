.class abstract Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;
.super Ljava/lang/Object;
.source "ArrayDecoders.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;
    }
.end annotation


# static fields
.field private static volatile recursionLimit:I = 0x64


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private static checkRecursionLimit(I)V
    .registers 2

    .line 1129
    sget v0, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->recursionLimit:I

    if-ge p0, v0, :cond_5

    return-void

    .line 1130
    :cond_5
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->recursionLimitExceeded()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodeBoolList(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 13

    .line 386
    check-cast p4, Lcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;

    .line 387
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 388
    iget-wide v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_12

    move v0, v4

    goto :goto_13

    :cond_12
    move v0, v1

    :goto_13
    invoke-virtual {p4, v0}, Lcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;->addBoolean(Z)V

    :goto_16
    if-ge p2, p3, :cond_32

    .line 390
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 391
    iget v5, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v5, :cond_21

    goto :goto_32

    .line 394
    :cond_21
    invoke-static {p1, v0, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 395
    iget-wide v5, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    cmp-long v0, v5, v2

    if-eqz v0, :cond_2d

    move v0, v4

    goto :goto_2e

    :cond_2d
    move v0, v1

    :goto_2e
    invoke-virtual {p4, v0}, Lcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;->addBoolean(Z)V

    goto :goto_16

    :cond_32
    :goto_32
    return p2
.end method

.method static decodeBytes([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 5

    .line 202
    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 203
    iget v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v0, :cond_20

    .line 206
    array-length v1, p0

    sub-int/2addr v1, p1

    if-gt v0, v1, :cond_1b

    if-nez v0, :cond_13

    .line 209
    sget-object p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->EMPTY:Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    iput-object p0, p2, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    return p1

    .line 212
    :cond_13
    invoke-static {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->copyFrom([BII)Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    iput-object p0, p2, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    add-int/2addr p1, v0

    return p1

    .line 207
    :cond_1b
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 205
    :cond_20
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodeBytesList(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 8

    .line 693
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 694
    iget v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v0, :cond_53

    .line 697
    array-length v1, p1

    sub-int/2addr v1, p2

    if-gt v0, v1, :cond_4e

    if-nez v0, :cond_14

    .line 700
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->EMPTY:Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-interface {p4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    .line 702
    :cond_14
    invoke-static {p1, p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->copyFrom([BII)Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    move-result-object v1

    invoke-interface {p4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1b
    add-int/2addr p2, v0

    :goto_1c
    if-ge p2, p3, :cond_4d

    .line 706
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 707
    iget v1, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v1, :cond_27

    goto :goto_4d

    .line 710
    :cond_27
    invoke-static {p1, v0, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 711
    iget v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v0, :cond_48

    .line 714
    array-length v1, p1

    sub-int/2addr v1, p2

    if-gt v0, v1, :cond_43

    if-nez v0, :cond_3b

    .line 717
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->EMPTY:Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-interface {p4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    .line 719
    :cond_3b
    invoke-static {p1, p2, v0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->copyFrom([BII)Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    move-result-object v1

    invoke-interface {p4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    .line 715
    :cond_43
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 713
    :cond_48
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_4d
    :goto_4d
    return p2

    .line 698
    :cond_4e
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 696
    :cond_53
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodeDouble([BI)D
    .registers 2

    .line 159
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide p0

    return-wide p0
.end method

.method static decodeDoubleList(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 9

    .line 369
    check-cast p4, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;

    .line 370
    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v0

    invoke-virtual {p4, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;->addDouble(D)V

    add-int/lit8 p2, p2, 0x8

    :goto_b
    if-ge p2, p3, :cond_20

    .line 373
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 374
    iget v1, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v1, :cond_16

    goto :goto_20

    .line 377
    :cond_16
    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v1

    invoke-virtual {p4, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;->addDouble(D)V

    add-int/lit8 p2, v0, 0x8

    goto :goto_b

    :cond_20
    :goto_20
    return p2
.end method

.method static decodeExtensionOrUnknownField(I[BIILjava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 9

    ushr-int/lit8 p6, p0, 0x3

    .line 791
    iget-object v0, p7, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->extensionRegistry:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;

    .line 792
    invoke-virtual {v0, p5, p6}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;->findLiteExtensionByNumber(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;I)Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    .line 795
    invoke-static {p4}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->getMutableUnknownFields(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p4

    move-object p5, p7

    .line 794
    invoke-static/range {p0 .. p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeUnknownField(I[BIILcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0
.end method

.method static decodeFixed32([BI)I
    .registers 4

    .line 139
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method static decodeFixed32List(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 8

    .line 318
    check-cast p4, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    .line 319
    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v0

    invoke-virtual {p4, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    add-int/lit8 p2, p2, 0x4

    :goto_b
    if-ge p2, p3, :cond_20

    .line 322
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 323
    iget v1, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v1, :cond_16

    goto :goto_20

    .line 326
    :cond_16
    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result p2

    invoke-virtual {p4, p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    add-int/lit8 p2, v0, 0x4

    goto :goto_b

    :cond_20
    :goto_20
    return p2
.end method

.method static decodeFixed64([BI)J
    .registers 9

    .line 147
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x3

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x18

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x4

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x20

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x5

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x28

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x6

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x30

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x7

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x38

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method static decodeFixed64List(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 9

    .line 335
    check-cast p4, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    .line 336
    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v0

    invoke-virtual {p4, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    add-int/lit8 p2, p2, 0x8

    :goto_b
    if-ge p2, p3, :cond_20

    .line 339
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 340
    iget v1, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v1, :cond_16

    goto :goto_20

    .line 343
    :cond_16
    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v1

    invoke-virtual {p4, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    add-int/lit8 p2, v0, 0x8

    goto :goto_b

    :cond_20
    :goto_20
    return p2
.end method

.method static decodeFloat([BI)F
    .registers 2

    .line 164
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    return p0
.end method

.method static decodeFloatList(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 8

    .line 352
    check-cast p4, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;

    .line 353
    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v0

    invoke-virtual {p4, v0}, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;->addFloat(F)V

    add-int/lit8 p2, p2, 0x4

    :goto_b
    if-ge p2, p3, :cond_20

    .line 356
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 357
    iget v1, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v1, :cond_16

    goto :goto_20

    .line 360
    :cond_16
    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result p2

    invoke-virtual {p4, p2}, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;->addFloat(F)V

    add-int/lit8 p2, v0, 0x4

    goto :goto_b

    :cond_20
    :goto_20
    return p2
.end method

.method static decodeGroupField(Lcom/android/permission/jarjar/com/google/protobuf/Schema;[BIIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 13

    .line 232
    invoke-interface {p0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    .line 233
    invoke-static/range {v0 .. v6}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;[BIIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 234
    invoke-interface {v1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 235
    iput-object v0, v6, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    return p0
.end method

.method static decodeGroupList(Lcom/android/permission/jarjar/com/google/protobuf/Schema;I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 14

    and-int/lit8 v0, p1, -0x8

    or-int/lit8 v5, v0, 0x4

    move-object v1, p0

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p6

    .line 770
    invoke-static/range {v1 .. v6}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeGroupField(Lcom/android/permission/jarjar/com/google/protobuf/Schema;[BIIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 771
    iget-object p2, v6, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-interface {p5, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_12
    if-ge p0, v4, :cond_27

    .line 773
    invoke-static {v2, p0, v6}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 774
    iget p2, v6, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p1, p2, :cond_1d

    goto :goto_27

    .line 777
    :cond_1d
    invoke-static/range {v1 .. v6}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeGroupField(Lcom/android/permission/jarjar/com/google/protobuf/Schema;[BIIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 778
    iget-object p2, v6, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-interface {p5, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_27
    :goto_27
    return p0
.end method

.method static decodeMessageField(Lcom/android/permission/jarjar/com/google/protobuf/Schema;[BIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 11

    .line 221
    invoke-interface {p0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    .line 222
    invoke-static/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;[BIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 223
    invoke-interface {v1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 224
    iput-object v0, v5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    return p0
.end method

.method static decodeMessageList(Lcom/android/permission/jarjar/com/google/protobuf/Schema;I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 9

    .line 742
    invoke-static {p0, p2, p3, p4, p6}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeMessageField(Lcom/android/permission/jarjar/com/google/protobuf/Schema;[BIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p3

    .line 743
    iget-object v0, p6, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-interface {p5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_9
    if-ge p3, p4, :cond_1e

    .line 745
    invoke-static {p2, p3, p6}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 746
    iget v1, p6, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p1, v1, :cond_14

    goto :goto_1e

    .line 749
    :cond_14
    invoke-static {p0, p2, v0, p4, p6}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeMessageField(Lcom/android/permission/jarjar/com/google/protobuf/Schema;[BIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p3

    .line 750
    iget-object v0, p6, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-interface {p5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_1e
    :goto_1e
    return p3
.end method

.method static decodePackedBoolList([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 9

    .line 558
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;

    .line 559
    invoke-static {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 560
    iget v0, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v0, p1

    :goto_9
    if-ge p1, v0, :cond_1e

    .line 562
    invoke-static {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 563
    iget-wide v1, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_19

    const/4 v1, 0x1

    goto :goto_1a

    :cond_19
    const/4 v1, 0x0

    :goto_1a
    invoke-virtual {p2, v1}, Lcom/android/permission/jarjar/com/google/protobuf/BooleanArrayList;->addBoolean(Z)V

    goto :goto_9

    :cond_1e
    if-ne p1, v0, :cond_21

    return p1

    .line 566
    :cond_21
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodePackedDoubleList([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 7

    .line 536
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;

    .line 537
    invoke-static {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 538
    iget p3, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int v0, p1, p3

    .line 540
    array-length v1, p0

    if-gt v0, v1, :cond_2b

    .line 543
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;->size()I

    move-result v1

    div-int/lit8 p3, p3, 0x8

    add-int/2addr v1, p3

    invoke-virtual {p2, v1}, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;->ensureCapacity(I)V

    :goto_17
    if-ge p1, v0, :cond_23

    .line 545
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/DoubleArrayList;->addDouble(D)V

    add-int/lit8 p1, p1, 0x8

    goto :goto_17

    :cond_23
    if-ne p1, v0, :cond_26

    return p1

    .line 549
    :cond_26
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 541
    :cond_2b
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodePackedFixed32List([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 6

    .line 470
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    .line 471
    invoke-static {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 472
    iget p3, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int v0, p1, p3

    .line 474
    array-length v1, p0

    if-gt v0, v1, :cond_2b

    .line 477
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->size()I

    move-result v1

    div-int/lit8 p3, p3, 0x4

    add-int/2addr v1, p3

    invoke-virtual {p2, v1}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->ensureCapacity(I)V

    :goto_17
    if-ge p1, v0, :cond_23

    .line 479
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    add-int/lit8 p1, p1, 0x4

    goto :goto_17

    :cond_23
    if-ne p1, v0, :cond_26

    return p1

    .line 483
    :cond_26
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 475
    :cond_2b
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodePackedFixed64List([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 7

    .line 492
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    .line 493
    invoke-static {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 494
    iget p3, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int v0, p1, p3

    .line 496
    array-length v1, p0

    if-gt v0, v1, :cond_2b

    .line 499
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->size()I

    move-result v1

    div-int/lit8 p3, p3, 0x8

    add-int/2addr v1, p3

    invoke-virtual {p2, v1}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->ensureCapacity(I)V

    :goto_17
    if-ge p1, v0, :cond_23

    .line 501
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    add-int/lit8 p1, p1, 0x8

    goto :goto_17

    :cond_23
    if-ne p1, v0, :cond_26

    return p1

    .line 505
    :cond_26
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 497
    :cond_2b
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodePackedFloatList([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 6

    .line 514
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;

    .line 515
    invoke-static {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 516
    iget p3, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int v0, p1, p3

    .line 518
    array-length v1, p0

    if-gt v0, v1, :cond_2b

    .line 521
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;->size()I

    move-result v1

    div-int/lit8 p3, p3, 0x4

    add-int/2addr v1, p3

    invoke-virtual {p2, v1}, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;->ensureCapacity(I)V

    :goto_17
    if-ge p1, v0, :cond_23

    .line 523
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/FloatArrayList;->addFloat(F)V

    add-int/lit8 p1, p1, 0x4

    goto :goto_17

    :cond_23
    if-ne p1, v0, :cond_26

    return p1

    .line 527
    :cond_26
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 519
    :cond_2b
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodePackedSInt32List([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 6

    .line 575
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    .line 576
    invoke-static {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 577
    iget v0, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v0, p1

    :goto_9
    if-ge p1, v0, :cond_19

    .line 579
    invoke-static {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 580
    iget v1, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    goto :goto_9

    :cond_19
    if-ne p1, v0, :cond_1c

    return p1

    .line 583
    :cond_1c
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodePackedSInt64List([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 7

    .line 592
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    .line 593
    invoke-static {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 594
    iget v0, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v0, p1

    :goto_9
    if-ge p1, v0, :cond_19

    .line 596
    invoke-static {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 597
    iget-wide v1, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    goto :goto_9

    :cond_19
    if-ne p1, v0, :cond_1c

    return p1

    .line 600
    :cond_1c
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodePackedVarint32List([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 6

    .line 437
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    .line 438
    invoke-static {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 439
    iget v0, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v0, p1

    :goto_9
    if-ge p1, v0, :cond_15

    .line 441
    invoke-static {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 442
    iget v1, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {p2, v1}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    goto :goto_9

    :cond_15
    if-ne p1, v0, :cond_18

    return p1

    .line 445
    :cond_18
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodePackedVarint64List([BILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 7

    .line 453
    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    .line 454
    invoke-static {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 455
    iget v0, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v0, p1

    :goto_9
    if-ge p1, v0, :cond_15

    .line 457
    invoke-static {p0, p1, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 458
    iget-wide v1, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-virtual {p2, v1, v2}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    goto :goto_9

    :cond_15
    if-ne p1, v0, :cond_18

    return p1

    .line 461
    :cond_18
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodeSInt32List(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 8

    .line 403
    check-cast p4, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    .line 404
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 405
    iget v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v0

    invoke-virtual {p4, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    :goto_f
    if-ge p2, p3, :cond_28

    .line 407
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 408
    iget v1, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v1, :cond_1a

    goto :goto_28

    .line 411
    :cond_1a
    invoke-static {p1, v0, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 412
    iget v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v0}, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v0

    invoke-virtual {p4, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    goto :goto_f

    :cond_28
    :goto_28
    return p2
.end method

.method static decodeSInt64List(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 8

    .line 420
    check-cast p4, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    .line 421
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 422
    iget-wide v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v0

    invoke-virtual {p4, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    :goto_f
    if-ge p2, p3, :cond_28

    .line 424
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 425
    iget v1, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v1, :cond_1a

    goto :goto_28

    .line 428
    :cond_1a
    invoke-static {p1, v0, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 429
    iget-wide v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v0

    invoke-virtual {p4, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    goto :goto_f

    :cond_28
    :goto_28
    return p2
.end method

.method static decodeString([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 6

    .line 170
    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 171
    iget v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v0, :cond_1a

    if-nez v0, :cond_f

    .line 175
    const-string p0, ""

    iput-object p0, p2, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    return p1

    .line 178
    :cond_f
    new-instance v1, Ljava/lang/String;

    sget-object v2, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, p1, v0, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v1, p2, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    add-int/2addr p1, v0

    return p1

    .line 173
    :cond_1a
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodeStringList(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 10

    .line 611
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 612
    iget v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v0, :cond_45

    .line 615
    const-string v1, ""

    if-nez v0, :cond_10

    .line 616
    invoke-interface {p4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    .line 618
    :cond_10
    new-instance v2, Ljava/lang/String;

    sget-object v3, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p1, p2, v0, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 619
    invoke-interface {p4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1a
    add-int/2addr p2, v0

    :goto_1b
    if-ge p2, p3, :cond_44

    .line 623
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 624
    iget v2, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v2, :cond_26

    goto :goto_44

    .line 627
    :cond_26
    invoke-static {p1, v0, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 628
    iget v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v0, :cond_3f

    if-nez v0, :cond_34

    .line 632
    invoke-interface {p4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    .line 634
    :cond_34
    new-instance v2, Ljava/lang/String;

    sget-object v3, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p1, p2, v0, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 635
    invoke-interface {p4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    .line 630
    :cond_3f
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_44
    :goto_44
    return p2

    .line 614
    :cond_45
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodeStringListRequireUtf8(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 11

    .line 650
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 651
    iget v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v0, :cond_5f

    .line 654
    const-string v1, ""

    if-nez v0, :cond_10

    .line 655
    invoke-interface {p4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_10
    add-int v2, p2, v0

    .line 657
    invoke-static {p1, p2, v2}, Lcom/android/permission/jarjar/com/google/protobuf/Utf8;->isValidUtf8([BII)Z

    move-result v3

    if-eqz v3, :cond_5a

    .line 660
    new-instance v3, Ljava/lang/String;

    sget-object v4, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, p1, p2, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 661
    invoke-interface {p4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_22
    move p2, v2

    :goto_23
    if-ge p2, p3, :cond_59

    .line 665
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 666
    iget v2, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v2, :cond_2e

    goto :goto_59

    .line 669
    :cond_2e
    invoke-static {p1, v0, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 670
    iget v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v0, :cond_54

    if-nez v0, :cond_3c

    .line 674
    invoke-interface {p4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_3c
    add-int v2, p2, v0

    .line 676
    invoke-static {p1, p2, v2}, Lcom/android/permission/jarjar/com/google/protobuf/Utf8;->isValidUtf8([BII)Z

    move-result v3

    if-eqz v3, :cond_4f

    .line 679
    new-instance v3, Ljava/lang/String;

    sget-object v4, Lcom/android/permission/jarjar/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, p1, p2, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 680
    invoke-interface {p4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_22

    .line 677
    :cond_4f
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 672
    :cond_54
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_59
    :goto_59
    return p2

    .line 658
    :cond_5a
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 653
    :cond_5f
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodeStringRequireUtf8([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 4

    .line 186
    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 187
    iget v0, p2, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v0, :cond_17

    if-nez v0, :cond_f

    .line 191
    const-string p0, ""

    iput-object p0, p2, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    return p1

    .line 194
    :cond_f
    invoke-static {p0, p1, v0}, Lcom/android/permission/jarjar/com/google/protobuf/Utf8;->decodeUtf8([BII)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p2, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    add-int/2addr p1, v0

    return p1

    .line 189
    :cond_17
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodeUnknownField(I[BIILcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 14

    .line 1031
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    if-eqz v0, :cond_ac

    .line 1034
    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_9c

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8d

    const/4 v2, 0x2

    if-eq v0, v2, :cond_64

    const/4 v2, 0x3

    if-eq v0, v2, :cond_2b

    const/4 p3, 0x5

    if-ne v0, p3, :cond_26

    .line 1040
    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p4, p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    add-int/lit8 p2, p2, 0x4

    return p2

    .line 1079
    :cond_26
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidTag()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1059
    :cond_2b
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v6

    and-int/lit8 v0, p0, -0x8

    or-int/lit8 v0, v0, 0x4

    .line 1062
    iget v2, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    add-int/2addr v2, v1

    iput v2, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 1063
    invoke-static {v2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->checkRecursionLimit(I)V

    const/4 v2, 0x0

    :goto_3c
    if-ge p2, p3, :cond_47

    .line 1065
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 1066
    iget v2, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-ne v2, v0, :cond_4a

    move p2, v4

    :cond_47
    move v5, p3

    move-object v7, p5

    goto :goto_52

    :cond_4a
    move-object v3, p1

    move v5, p3

    move-object v7, p5

    .line 1070
    invoke-static/range {v2 .. v7}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeUnknownField(I[BIILcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    goto :goto_3c

    .line 1072
    :goto_52
    iget p1, v7, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    sub-int/2addr p1, v1

    iput p1, v7, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    if-gt p2, v5, :cond_5f

    if-ne v2, v0, :cond_5f

    .line 1076
    invoke-virtual {p4, p0, v6}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    return p2

    .line 1074
    :cond_5f
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_64
    move-object v3, p1

    move-object v7, p5

    .line 1046
    invoke-static {v3, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 1047
    iget p2, v7, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz p2, :cond_88

    .line 1050
    array-length p3, v3

    sub-int/2addr p3, p1

    if-gt p2, p3, :cond_83

    if-nez p2, :cond_7a

    .line 1053
    sget-object p3, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->EMPTY:Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-virtual {p4, p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    goto :goto_81

    .line 1055
    :cond_7a
    invoke-static {v3, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->copyFrom([BII)Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    move-result-object p3

    invoke-virtual {p4, p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    :goto_81
    add-int/2addr p1, p2

    return p1

    .line 1051
    :cond_83
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    .line 1049
    :cond_88
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_8d
    move-object v3, p1

    .line 1043
    invoke-static {v3, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p4, p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    add-int/lit8 p2, p2, 0x8

    return p2

    :cond_9c
    move-object v3, p1

    move-object v7, p5

    .line 1036
    invoke-static {v3, p2, v7}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 1037
    iget-wide p2, v7, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p4, p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    return p1

    .line 1032
    :cond_ac
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidTag()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method static decodeVarint32(I[BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 6

    and-int/lit8 p0, p0, 0x7f

    add-int/lit8 v0, p2, 0x1

    .line 74
    aget-byte v1, p1, p2

    if-ltz v1, :cond_e

    shl-int/lit8 p1, v1, 0x7

    or-int/2addr p0, p1

    .line 76
    iput p0, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    return v0

    :cond_e
    and-int/lit8 v1, v1, 0x7f

    shl-int/lit8 v1, v1, 0x7

    or-int/2addr p0, v1

    add-int/lit8 v1, p2, 0x2

    .line 81
    aget-byte v0, p1, v0

    if-ltz v0, :cond_1f

    shl-int/lit8 p1, v0, 0xe

    or-int/2addr p0, p1

    .line 83
    iput p0, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    return v1

    :cond_1f
    and-int/lit8 v0, v0, 0x7f

    shl-int/lit8 v0, v0, 0xe

    or-int/2addr p0, v0

    add-int/lit8 v0, p2, 0x3

    .line 88
    aget-byte v1, p1, v1

    if-ltz v1, :cond_30

    shl-int/lit8 p1, v1, 0x15

    or-int/2addr p0, p1

    .line 90
    iput p0, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    return v0

    :cond_30
    and-int/lit8 v1, v1, 0x7f

    shl-int/lit8 v1, v1, 0x15

    or-int/2addr p0, v1

    add-int/lit8 p2, p2, 0x4

    .line 95
    aget-byte v0, p1, v0

    if-ltz v0, :cond_41

    shl-int/lit8 p1, v0, 0x1c

    or-int/2addr p0, p1

    .line 97
    iput p0, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    return p2

    :cond_41
    and-int/lit8 v0, v0, 0x7f

    shl-int/lit8 v0, v0, 0x1c

    or-int/2addr p0, v0

    :goto_46
    add-int/lit8 v0, p2, 0x1

    .line 102
    aget-byte p2, p1, p2

    if-gez p2, :cond_4e

    move p2, v0

    goto :goto_46

    .line 104
    :cond_4e
    iput p0, p3, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    return v0
.end method

.method static decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 4

    add-int/lit8 v0, p1, 0x1

    .line 63
    aget-byte p1, p0, p1

    if-ltz p1, :cond_9

    .line 65
    iput p1, p2, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    return v0

    .line 68
    :cond_9
    invoke-static {p1, p0, v0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32(I[BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0
.end method

.method static decodeVarint32List(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 8

    .line 284
    check-cast p4, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;

    .line 285
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 286
    iget v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {p4, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    :goto_b
    if-ge p2, p3, :cond_20

    .line 288
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 289
    iget v1, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v1, :cond_16

    goto :goto_20

    .line 292
    :cond_16
    invoke-static {p1, v0, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 293
    iget v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {p4, v0}, Lcom/android/permission/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    goto :goto_b

    :cond_20
    :goto_20
    return p2
.end method

.method static decodeVarint64(J[BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 12

    const-wide/16 v0, 0x7f

    and-long/2addr p0, v0

    add-int/lit8 v0, p3, 0x1

    .line 125
    aget-byte p3, p2, p3

    and-int/lit8 v1, p3, 0x7f

    int-to-long v1, v1

    const/4 v3, 0x7

    shl-long/2addr v1, v3

    or-long/2addr p0, v1

    move v1, v3

    :goto_e
    if-gez p3, :cond_1e

    add-int/lit8 p3, v0, 0x1

    .line 129
    aget-byte v0, p2, v0

    add-int/2addr v1, v3

    and-int/lit8 v2, v0, 0x7f

    int-to-long v4, v2

    shl-long/2addr v4, v1

    or-long/2addr p0, v4

    move v6, v0

    move v0, p3

    move p3, v6

    goto :goto_e

    .line 133
    :cond_1e
    iput-wide p0, p4, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    return v0
.end method

.method static decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 8

    add-int/lit8 v0, p1, 0x1

    .line 113
    aget-byte p1, p0, p1

    int-to-long v1, p1

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-ltz p1, :cond_e

    .line 115
    iput-wide v1, p2, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    return v0

    .line 118
    :cond_e
    invoke-static {v1, v2, p0, v0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64(J[BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0
.end method

.method static decodeVarint64List(I[BIILcom/android/permission/jarjar/com/google/protobuf/Internal$ProtobufList;Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 8

    .line 301
    check-cast p4, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;

    .line 302
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 303
    iget-wide v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-virtual {p4, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    :goto_b
    if-ge p2, p3, :cond_20

    .line 305
    invoke-static {p1, p2, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 306
    iget v1, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v1, :cond_16

    goto :goto_20

    .line 309
    :cond_16
    invoke-static {p1, v0, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 310
    iget-wide v0, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-virtual {p4, v0, v1}, Lcom/android/permission/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    goto :goto_b

    :cond_20
    :goto_20
    return p2
.end method

.method static mergeGroupField(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;[BIIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 9

    .line 271
    check-cast p1, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;

    .line 272
    iget v0, p6, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p6, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 273
    invoke-static {v0}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->checkRecursionLimit(I)V

    move-object v1, p1

    move-object p1, p0

    move-object p0, v1

    .line 275
    invoke-virtual/range {p0 .. p6}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSchema;->parseMessage(Ljava/lang/Object;[BIIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 276
    iget p2, p6, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p6, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 277
    iput-object p1, p6, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    return p0
.end method

.method static mergeMessageField(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Schema;[BIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 12

    add-int/lit8 v0, p3, 0x1

    .line 243
    aget-byte p3, p2, p3

    if-gez p3, :cond_c

    .line 245
    invoke-static {p3, p2, v0, p5}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->decodeVarint32(I[BILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 246
    iget p3, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    :cond_c
    move v3, v0

    if-ltz p3, :cond_2d

    sub-int/2addr p4, v3

    if-gt p3, p4, :cond_2d

    .line 251
    iget p4, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    add-int/lit8 p4, p4, 0x1

    iput p4, p5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 252
    invoke-static {p4}, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders;->checkRecursionLimit(I)V

    add-int v4, v3, p3

    move-object v1, p0

    move-object v0, p1

    move-object v2, p2

    move-object v5, p5

    .line 253
    invoke-interface/range {v0 .. v5}, Lcom/android/permission/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;[BIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)V

    .line 254
    iget p0, v5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    add-int/lit8 p0, p0, -0x1

    iput p0, v5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 255
    iput-object v1, v5, Lcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    return v4

    .line 249
    :cond_2d
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/permission/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method
