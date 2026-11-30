.class final Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;
.super Ljava/lang/Object;
.source "ArrayDecoders.java"


# annotations
.annotation runtime Landroid/net/http/internal/com/google/protobuf/CheckReturnValue;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    }
.end annotation


# static fields
.field static final blacklist DEFAULT_RECURSION_LIMIT:I = 0x64

.field private static volatile blacklist recursionLimit:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 29
    const/16 v0, 0x64

    sput v0, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->recursionLimit:I

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist checkRecursionLimit(I)V
    .registers 2
    .param p0, "depth"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1129
    sget v0, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->recursionLimit:I

    if-ge p0, v0, :cond_5

    .line 1132
    return-void

    .line 1130
    :cond_5
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->recursionLimitExceeded()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method static blacklist decodeBoolList(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 14
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[BII",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .line 386
    .local p4, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p4

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;

    .line 387
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 388
    iget-wide v1, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const/4 v2, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_13

    move v1, v2

    goto :goto_14

    :cond_13
    move v1, v5

    :goto_14
    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->addBoolean(Z)V

    .line 389
    :goto_17
    if-ge p2, p3, :cond_33

    .line 390
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 391
    .local v1, "nextPosition":I
    iget v6, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v6, :cond_22

    .line 392
    goto :goto_33

    .line 394
    :cond_22
    invoke-static {p1, v1, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 395
    iget-wide v6, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    cmp-long v6, v6, v3

    if-eqz v6, :cond_2e

    move v6, v2

    goto :goto_2f

    :cond_2e
    move v6, v5

    :goto_2f
    invoke-virtual {v0, v6}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->addBoolean(Z)V

    .line 396
    .end local v1    # "nextPosition":I
    goto :goto_17

    .line 397
    :cond_33
    :goto_33
    return p2
.end method

.method static blacklist decodeBytes([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 5
    .param p0, "data"    # [B
    .param p1, "position"    # I
    .param p2, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 202
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 203
    iget v0, p2, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 204
    .local v0, "length":I
    if-ltz v0, :cond_21

    .line 206
    array-length v1, p0

    sub-int/2addr v1, p1

    if-gt v0, v1, :cond_1c

    .line 208
    if-nez v0, :cond_13

    .line 209
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iput-object v1, p2, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 210
    return p1

    .line 212
    :cond_13
    invoke-static {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFrom([BII)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    iput-object v1, p2, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 213
    add-int v1, p1, v0

    return v1

    .line 207
    :cond_1c
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 205
    :cond_21
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method static blacklist decodeBytesList(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 11
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[BII",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 692
    .local p4, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p4

    .line 693
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<Landroid/net/http/internal/com/google/protobuf/ByteString;>;"
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 694
    iget v1, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 695
    .local v1, "length":I
    if-ltz v1, :cond_55

    .line 697
    array-length v2, p1

    sub-int/2addr v2, p2

    if-gt v1, v2, :cond_50

    .line 699
    if-nez v1, :cond_15

    .line 700
    sget-object v2, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-interface {v0, v2}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    .line 702
    :cond_15
    invoke-static {p1, p2, v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFrom([BII)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v2

    invoke-interface {v0, v2}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    .line 703
    add-int/2addr p2, v1

    .line 705
    :goto_1d
    if-ge p2, p3, :cond_4f

    .line 706
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 707
    .local v2, "nextPosition":I
    iget v3, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v3, :cond_28

    .line 708
    goto :goto_4f

    .line 710
    :cond_28
    invoke-static {p1, v2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 711
    iget v3, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 712
    .local v3, "nextLength":I
    if-ltz v3, :cond_4a

    .line 714
    array-length v4, p1

    sub-int/2addr v4, p2

    if-gt v3, v4, :cond_45

    .line 716
    if-nez v3, :cond_3c

    .line 717
    sget-object v4, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-interface {v0, v4}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    goto :goto_44

    .line 719
    :cond_3c
    invoke-static {p1, p2, v3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFrom([BII)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v4

    invoke-interface {v0, v4}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    .line 720
    add-int/2addr p2, v3

    .line 722
    .end local v2    # "nextPosition":I
    .end local v3    # "nextLength":I
    :goto_44
    goto :goto_1d

    .line 715
    .restart local v2    # "nextPosition":I
    .restart local v3    # "nextLength":I
    :cond_45
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v4

    throw v4

    .line 713
    :cond_4a
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v4

    throw v4

    .line 723
    .end local v2    # "nextPosition":I
    .end local v3    # "nextLength":I
    :cond_4f
    :goto_4f
    return p2

    .line 698
    :cond_50
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 696
    :cond_55
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method static blacklist decodeDouble([BI)D
    .registers 4
    .param p0, "data"    # [B
    .param p1, "position"    # I

    .line 159
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method static blacklist decodeDoubleList(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 10
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[BII",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .line 369
    .local p4, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p4

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    .line 370
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->addDouble(D)V

    .line 371
    add-int/lit8 p2, p2, 0x8

    .line 372
    :goto_c
    if-ge p2, p3, :cond_21

    .line 373
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 374
    .local v1, "nextPosition":I
    iget v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v2, :cond_17

    .line 375
    goto :goto_21

    .line 377
    :cond_17
    invoke-static {p1, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->addDouble(D)V

    .line 378
    add-int/lit8 p2, v1, 0x8

    .line 379
    .end local v1    # "nextPosition":I
    goto :goto_c

    .line 380
    :cond_21
    :goto_21
    return p2
.end method

.method static blacklist decodeExtension(I[BIILandroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 24
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p7, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[BII",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<",
            "**>;",
            "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<",
            "**>;",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 816
    .local p4, "message":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage<**>;"
    .local p5, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<**>;"
    .local p6, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;>;"
    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v0, p4

    move-object/from16 v9, p5

    move-object/from16 v1, p7

    iget-object v10, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->extensions:Landroid/net/http/internal/com/google/protobuf/FieldSet;

    .line 817
    .local v10, "extensions":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;>;"
    ushr-int/lit8 v4, p0, 0x3

    .line 818
    .local v4, "fieldNumber":I
    iget-object v5, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v5}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isRepeated()Z

    move-result v5

    if-eqz v5, :cond_12d

    iget-object v5, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v5}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->isPacked()Z

    move-result v5

    if-eqz v5, :cond_12d

    .line 819
    sget-object v5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    invoke-virtual {v9}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result v6

    aget v5, v5, v6

    packed-switch v5, :pswitch_data_2bc

    .line 902
    move-object v7, v0

    move v8, v4

    .end local v4    # "fieldNumber":I
    .local v8, "fieldNumber":I
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Type cannot be packed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 903
    invoke-virtual {v5}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 889
    .end local v8    # "fieldNumber":I
    .restart local v4    # "fieldNumber":I
    :pswitch_4e
    new-instance v5, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    invoke-direct {v5}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;-><init>()V

    .line 890
    .local v5, "list":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    invoke-static {v2, v3, v5, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedVarint32List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v11

    .line 891
    .end local p2    # "position":I
    .local v11, "position":I
    iget-object v3, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    .line 895
    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getEnumType()Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;

    move-result-object v6

    .line 891
    const/4 v7, 0x0

    move-object/from16 v8, p6

    move-object v3, v0

    invoke-static/range {v3 .. v8}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    .line 898
    move-object v7, v3

    move v8, v4

    .end local v4    # "fieldNumber":I
    .restart local v8    # "fieldNumber":I
    iget-object v0, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v0, v5}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 899
    move-object/from16 v12, p6

    move-object v5, v1

    goto/16 :goto_2ba

    .line 882
    .end local v5    # "list":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .end local v8    # "fieldNumber":I
    .end local v11    # "position":I
    .restart local v4    # "fieldNumber":I
    .restart local p2    # "position":I
    :pswitch_70
    move-object v7, v0

    move v8, v4

    .end local v4    # "fieldNumber":I
    .restart local v8    # "fieldNumber":I
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;-><init>()V

    .line 883
    .local v0, "list":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    invoke-static {v2, v3, v0, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedSInt64List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v11

    .line 884
    .end local p2    # "position":I
    .restart local v11    # "position":I
    iget-object v3, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v3, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 885
    move-object/from16 v12, p6

    move-object v5, v1

    goto/16 :goto_2ba

    .line 875
    .end local v0    # "list":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .end local v8    # "fieldNumber":I
    .end local v11    # "position":I
    .restart local v4    # "fieldNumber":I
    .restart local p2    # "position":I
    :pswitch_85
    move-object v7, v0

    move v8, v4

    .end local v4    # "fieldNumber":I
    .restart local v8    # "fieldNumber":I
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;-><init>()V

    .line 876
    .local v0, "list":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    invoke-static {v2, v3, v0, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedSInt32List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v11

    .line 877
    .end local p2    # "position":I
    .restart local v11    # "position":I
    iget-object v3, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v3, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 878
    move-object/from16 v12, p6

    move-object v5, v1

    goto/16 :goto_2ba

    .line 868
    .end local v0    # "list":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .end local v8    # "fieldNumber":I
    .end local v11    # "position":I
    .restart local v4    # "fieldNumber":I
    .restart local p2    # "position":I
    :pswitch_9a
    move-object v7, v0

    move v8, v4

    .end local v4    # "fieldNumber":I
    .restart local v8    # "fieldNumber":I
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;-><init>()V

    .line 869
    .local v0, "list":Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;
    invoke-static {v2, v3, v0, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedBoolList([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v11

    .line 870
    .end local p2    # "position":I
    .restart local v11    # "position":I
    iget-object v3, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v3, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 871
    move-object/from16 v12, p6

    move-object v5, v1

    goto/16 :goto_2ba

    .line 861
    .end local v0    # "list":Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;
    .end local v8    # "fieldNumber":I
    .end local v11    # "position":I
    .restart local v4    # "fieldNumber":I
    .restart local p2    # "position":I
    :pswitch_af
    move-object v7, v0

    move v8, v4

    .end local v4    # "fieldNumber":I
    .restart local v8    # "fieldNumber":I
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;-><init>()V

    .line 862
    .local v0, "list":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    invoke-static {v2, v3, v0, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedFixed32List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v11

    .line 863
    .end local p2    # "position":I
    .restart local v11    # "position":I
    iget-object v3, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v3, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 864
    move-object/from16 v12, p6

    move-object v5, v1

    goto/16 :goto_2ba

    .line 853
    .end local v0    # "list":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .end local v8    # "fieldNumber":I
    .end local v11    # "position":I
    .restart local v4    # "fieldNumber":I
    .restart local p2    # "position":I
    :pswitch_c4
    move-object v7, v0

    move v8, v4

    .end local v4    # "fieldNumber":I
    .restart local v8    # "fieldNumber":I
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;-><init>()V

    .line 854
    .local v0, "list":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    invoke-static {v2, v3, v0, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedFixed64List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v11

    .line 855
    .end local p2    # "position":I
    .restart local v11    # "position":I
    iget-object v3, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v3, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 856
    move-object/from16 v12, p6

    move-object v5, v1

    goto/16 :goto_2ba

    .line 845
    .end local v0    # "list":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .end local v8    # "fieldNumber":I
    .end local v11    # "position":I
    .restart local v4    # "fieldNumber":I
    .restart local p2    # "position":I
    :pswitch_d9
    move-object v7, v0

    move v8, v4

    .end local v4    # "fieldNumber":I
    .restart local v8    # "fieldNumber":I
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;-><init>()V

    .line 846
    .local v0, "list":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    invoke-static {v2, v3, v0, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedVarint32List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v11

    .line 847
    .end local p2    # "position":I
    .restart local v11    # "position":I
    iget-object v3, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v3, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 848
    move-object/from16 v12, p6

    move-object v5, v1

    goto/16 :goto_2ba

    .line 837
    .end local v0    # "list":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    .end local v8    # "fieldNumber":I
    .end local v11    # "position":I
    .restart local v4    # "fieldNumber":I
    .restart local p2    # "position":I
    :pswitch_ee
    move-object v7, v0

    move v8, v4

    .end local v4    # "fieldNumber":I
    .restart local v8    # "fieldNumber":I
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;-><init>()V

    .line 838
    .local v0, "list":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    invoke-static {v2, v3, v0, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedVarint64List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v11

    .line 839
    .end local p2    # "position":I
    .restart local v11    # "position":I
    iget-object v3, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v3, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 840
    move-object/from16 v12, p6

    move-object v5, v1

    goto/16 :goto_2ba

    .line 829
    .end local v0    # "list":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    .end local v8    # "fieldNumber":I
    .end local v11    # "position":I
    .restart local v4    # "fieldNumber":I
    .restart local p2    # "position":I
    :pswitch_103
    move-object v7, v0

    move v8, v4

    .end local v4    # "fieldNumber":I
    .restart local v8    # "fieldNumber":I
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;-><init>()V

    .line 830
    .local v0, "list":Landroid/net/http/internal/com/google/protobuf/FloatArrayList;
    invoke-static {v2, v3, v0, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedFloatList([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v11

    .line 831
    .end local p2    # "position":I
    .restart local v11    # "position":I
    iget-object v3, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v3, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 832
    move-object/from16 v12, p6

    move-object v5, v1

    goto/16 :goto_2ba

    .line 822
    .end local v0    # "list":Landroid/net/http/internal/com/google/protobuf/FloatArrayList;
    .end local v8    # "fieldNumber":I
    .end local v11    # "position":I
    .restart local v4    # "fieldNumber":I
    .restart local p2    # "position":I
    :pswitch_118
    move-object v7, v0

    move v8, v4

    .end local v4    # "fieldNumber":I
    .restart local v8    # "fieldNumber":I
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;-><init>()V

    .line 823
    .local v0, "list":Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;
    invoke-static {v2, v3, v0, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodePackedDoubleList([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v11

    .line 824
    .end local p2    # "position":I
    .restart local v11    # "position":I
    iget-object v3, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v3, v0}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 825
    move-object/from16 v12, p6

    move-object v5, v1

    goto/16 :goto_2ba

    .line 818
    .end local v0    # "list":Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;
    .end local v8    # "fieldNumber":I
    .end local v11    # "position":I
    .restart local v4    # "fieldNumber":I
    .restart local p2    # "position":I
    :cond_12d
    move-object v7, v0

    move v8, v4

    .line 906
    .end local v4    # "fieldNumber":I
    .restart local v8    # "fieldNumber":I
    const/4 v11, 0x0

    .line 908
    .local v11, "value":Ljava/lang/Object;
    invoke-virtual {v9}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v0

    sget-object v4, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ENUM:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    if-ne v0, v4, :cond_15e

    .line 909
    invoke-static {v2, v3, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 910
    .end local p2    # "position":I
    .local v0, "position":I
    iget-object v3, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;->getEnumType()Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;

    move-result-object v3

    iget v4, v1, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-interface {v3, v4}, Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;->findValueByNumber(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;

    move-result-object v3

    .line 911
    .local v3, "enumValue":Ljava/lang/Object;
    if-nez v3, :cond_153

    .line 912
    iget v4, v1, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    const/4 v5, 0x0

    move-object/from16 v12, p6

    invoke-static {v7, v8, v4, v5, v12}, Landroid/net/http/internal/com/google/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    .line 914
    return v0

    .line 918
    :cond_153
    move-object/from16 v12, p6

    iget v4, v1, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 919
    .end local v3    # "enumValue":Ljava/lang/Object;
    move-object v5, v1

    goto/16 :goto_2a8

    .line 920
    .end local v0    # "position":I
    .restart local p2    # "position":I
    :cond_15e
    move-object/from16 v12, p6

    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    invoke-virtual {v9}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getLiteType()Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result v4

    aget v0, v0, v4

    packed-switch v0, :pswitch_data_2dc

    move-object v5, v1

    move v0, v3

    goto/16 :goto_2a8

    .line 993
    :pswitch_173
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    .line 994
    invoke-virtual {v9}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getMessageDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    .line 995
    .local v0, "fieldSchema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    invoke-virtual {v9}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->isRepeated()Z

    move-result v4

    if-eqz v4, :cond_198

    .line 996
    move/from16 v4, p3

    invoke-static {v0, v2, v3, v4, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeMessageField(Landroid/net/http/internal/com/google/protobuf/Schema;[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 997
    .end local p2    # "position":I
    .local v3, "position":I
    iget-object v5, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    iget-object v6, v1, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v10, v5, v6}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->addRepeatedField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    move-object v1, v0

    goto :goto_1b4

    .line 999
    .end local v3    # "position":I
    .restart local p2    # "position":I
    :cond_198
    move/from16 v4, p3

    iget-object v5, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v5}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v5

    .line 1000
    .local v5, "oldValue":Ljava/lang/Object;
    if-nez v5, :cond_1ab

    .line 1001
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v5

    .line 1002
    iget-object v6, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v6, v5}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 1004
    :cond_1ab
    nop

    .line 1005
    move-object v15, v1

    move-object v1, v0

    move-object v0, v5

    move-object v5, v15

    .end local v5    # "oldValue":Ljava/lang/Object;
    .local v0, "oldValue":Ljava/lang/Object;
    .local v1, "fieldSchema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 1007
    .end local v0    # "oldValue":Ljava/lang/Object;
    .end local p2    # "position":I
    .restart local v3    # "position":I
    :goto_1b4
    return v3

    .line 971
    .end local v1    # "fieldSchema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    .end local v3    # "position":I
    .restart local p2    # "position":I
    :pswitch_1b5
    shl-int/lit8 v0, v8, 0x3

    or-int/lit8 v4, v0, 0x4

    .line 973
    .local v4, "endTag":I
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    .line 974
    invoke-virtual {v9}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getMessageDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    .line 975
    .local v0, "fieldSchema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    invoke-virtual {v9}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->isRepeated()Z

    move-result v1

    if-eqz v1, :cond_1e6

    .line 976
    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v5, p7

    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeGroupField(Landroid/net/http/internal/com/google/protobuf/Schema;[BIIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 977
    .end local p2    # "position":I
    .local v2, "position":I
    iget-object v1, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    iget-object v3, v5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v10, v1, v3}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->addRepeatedField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    move v3, v2

    move-object/from16 v2, p1

    goto :goto_20e

    .line 979
    .end local v2    # "position":I
    .restart local p2    # "position":I
    :cond_1e6
    move-object/from16 v5, p7

    iget-object v1, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->getField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;)Ljava/lang/Object;

    move-result-object v1

    .line 980
    .local v1, "oldValue":Ljava/lang/Object;
    if-nez v1, :cond_1f9

    .line 981
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v1

    .line 982
    iget-object v2, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v2, v1}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 984
    :cond_1f9
    nop

    .line 985
    move-object v2, v1

    move-object v1, v0

    move-object v0, v2

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object v6, v5

    move v5, v4

    move/from16 v4, p3

    .end local v4    # "endTag":I
    .local v0, "oldValue":Ljava/lang/Object;
    .local v1, "fieldSchema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    .local v5, "endTag":I
    invoke-static/range {v0 .. v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;[BIIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    move v4, v5

    move-object v5, v6

    .line 988
    .end local v1    # "fieldSchema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    .end local v5    # "endTag":I
    .end local p2    # "position":I
    .local v0, "fieldSchema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    .restart local v3    # "position":I
    .restart local v4    # "endTag":I
    :goto_20e
    return v3

    .line 966
    .end local v0    # "fieldSchema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    .end local v3    # "position":I
    .end local v4    # "endTag":I
    .restart local p2    # "position":I
    :pswitch_20f
    move-object v5, v1

    invoke-static {v2, v3, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeString([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 967
    .end local p2    # "position":I
    .local v0, "position":I
    iget-object v11, v5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 968
    goto/16 :goto_2a8

    .line 954
    .end local v0    # "position":I
    .restart local p2    # "position":I
    :pswitch_218
    move-object v5, v1

    invoke-static {v2, v3, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeBytes([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 955
    .end local p2    # "position":I
    .restart local v0    # "position":I
    iget-object v11, v5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 956
    goto/16 :goto_2a8

    .line 1010
    .end local v0    # "position":I
    .restart local p2    # "position":I
    :pswitch_221
    move-object v5, v1

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Shouldn\'t reach here."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 962
    :pswitch_22a
    move-object v5, v1

    invoke-static {v2, v3, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 963
    .end local p2    # "position":I
    .restart local v0    # "position":I
    iget-wide v3, v5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    .line 964
    goto/16 :goto_2a8

    .line 958
    .end local v0    # "position":I
    .restart local p2    # "position":I
    :pswitch_23b
    move-object v5, v1

    invoke-static {v2, v3, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 959
    .end local p2    # "position":I
    .restart local v0    # "position":I
    iget v1, v5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 960
    goto :goto_2a8

    .line 950
    .end local v0    # "position":I
    .restart local p2    # "position":I
    :pswitch_24b
    move-object v5, v1

    invoke-static {v2, v3, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 951
    .end local p2    # "position":I
    .restart local v0    # "position":I
    iget-wide v3, v5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v13, 0x0

    cmp-long v1, v3, v13

    if-eqz v1, :cond_25a

    const/4 v1, 0x1

    goto :goto_25b

    :cond_25a
    const/4 v1, 0x0

    :goto_25b
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    .line 952
    goto :goto_2a8

    .line 946
    .end local v0    # "position":I
    .restart local p2    # "position":I
    :pswitch_260
    move-object v5, v1

    invoke-static/range {p1 .. p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 947
    add-int/lit8 v0, v3, 0x4

    .line 948
    .end local p2    # "position":I
    .restart local v0    # "position":I
    goto :goto_2a8

    .line 941
    .end local v0    # "position":I
    .restart local p2    # "position":I
    :pswitch_26c
    move-object v5, v1

    invoke-static/range {p1 .. p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    .line 942
    add-int/lit8 v0, v3, 0x8

    .line 943
    .end local p2    # "position":I
    .restart local v0    # "position":I
    goto :goto_2a8

    .line 936
    .end local v0    # "position":I
    .restart local p2    # "position":I
    :pswitch_278
    move-object v5, v1

    invoke-static {v2, v3, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 937
    .end local p2    # "position":I
    .restart local v0    # "position":I
    iget v1, v5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 938
    goto :goto_2a8

    .line 931
    .end local v0    # "position":I
    .restart local p2    # "position":I
    :pswitch_284
    move-object v5, v1

    invoke-static {v2, v3, v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 932
    .end local p2    # "position":I
    .restart local v0    # "position":I
    iget-wide v3, v5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    .line 933
    goto :goto_2a8

    .line 926
    .end local v0    # "position":I
    .restart local p2    # "position":I
    :pswitch_290
    move-object v5, v1

    invoke-static/range {p1 .. p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    .line 927
    add-int/lit8 v0, v3, 0x4

    .line 928
    .end local p2    # "position":I
    .restart local v0    # "position":I
    goto :goto_2a8

    .line 922
    .end local v0    # "position":I
    .restart local p2    # "position":I
    :pswitch_29c
    move-object v5, v1

    invoke-static/range {p1 .. p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    .line 923
    add-int/lit8 v0, v3, 0x8

    .line 924
    .end local p2    # "position":I
    .restart local v0    # "position":I
    nop

    .line 1013
    :goto_2a8
    invoke-virtual {v9}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->isRepeated()Z

    move-result v1

    if-eqz v1, :cond_2b4

    .line 1014
    iget-object v1, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v1, v11}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->addRepeatedField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    goto :goto_2b9

    .line 1016
    :cond_2b4
    iget-object v1, v9, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;

    invoke-virtual {v10, v1, v11}, Landroid/net/http/internal/com/google/protobuf/FieldSet;->setField(Landroid/net/http/internal/com/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    .line 1019
    .end local v11    # "value":Ljava/lang/Object;
    :goto_2b9
    move v11, v0

    .end local v0    # "position":I
    .local v11, "position":I
    :goto_2ba
    return v11

    nop

    :pswitch_data_2bc
    .packed-switch 0x1
        :pswitch_118
        :pswitch_103
        :pswitch_ee
        :pswitch_ee
        :pswitch_d9
        :pswitch_d9
        :pswitch_c4
        :pswitch_c4
        :pswitch_af
        :pswitch_af
        :pswitch_9a
        :pswitch_85
        :pswitch_70
        :pswitch_4e
    .end packed-switch

    :pswitch_data_2dc
    .packed-switch 0x1
        :pswitch_29c
        :pswitch_290
        :pswitch_284
        :pswitch_284
        :pswitch_278
        :pswitch_278
        :pswitch_26c
        :pswitch_26c
        :pswitch_260
        :pswitch_260
        :pswitch_24b
        :pswitch_23b
        :pswitch_22a
        :pswitch_221
        :pswitch_218
        :pswitch_20f
        :pswitch_1b5
        :pswitch_173
    .end packed-switch
.end method

.method static blacklist decodeExtensionOrUnknownField(I[BIILjava/lang/Object;Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 19
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p4, "message"    # Ljava/lang/Object;
    .param p5, "defaultInstance"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .param p7, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[BII",
            "Ljava/lang/Object;",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;",
            "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 790
    .local p6, "unknownFieldSchema":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;, "Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema<Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;>;"
    ushr-int/lit8 v0, p0, 0x3

    .line 791
    .local v0, "number":I
    move-object/from16 v8, p7

    iget-object v1, v8, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    .line 792
    move-object/from16 v9, p5

    invoke-virtual {v1, v9, v0}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->findLiteExtensionByNumber(Landroid/net/http/internal/com/google/protobuf/MessageLite;I)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v7

    .line 793
    .local v7, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<**>;"
    if-nez v7, :cond_1d

    .line 794
    nop

    .line 795
    invoke-static {p4}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->getMutableUnknownFields(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v5

    .line 794
    move v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v6, v8

    invoke-static/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeUnknownField(I[BIILandroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    return v5

    .line 798
    :cond_1d
    move-object v1, p4

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    .line 799
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;->ensureExtensionsAreMutable()Landroid/net/http/internal/com/google/protobuf/FieldSet;

    move-result-object v10

    .line 800
    .local v10, "unused":Landroid/net/http/internal/com/google/protobuf/FieldSet;, "Landroid/net/http/internal/com/google/protobuf/FieldSet<Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtensionDescriptor;>;"
    move-object v5, p4

    check-cast v5, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    move v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object/from16 v8, p7

    move-object v6, v7

    move-object/from16 v7, p6

    .end local v7    # "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<**>;"
    .local v6, "extension":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension<**>;"
    invoke-static/range {v1 .. v8}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeExtension(I[BIILandroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$ExtendableMessage;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;Landroid/net/http/internal/com/google/protobuf/UnknownFieldSchema;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    return v5
.end method

.method static blacklist decodeFixed32([BI)I
    .registers 4
    .param p0, "data"    # [B
    .param p1, "position"    # I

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

    add-int/lit8 v1, p1, 0x3

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    return v0
.end method

.method static blacklist decodeFixed32List(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 9
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[BII",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .line 318
    .local p4, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p4

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 319
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 320
    add-int/lit8 p2, p2, 0x4

    .line 321
    :goto_c
    if-ge p2, p3, :cond_21

    .line 322
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 323
    .local v1, "nextPosition":I
    iget v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v2, :cond_17

    .line 324
    goto :goto_21

    .line 326
    :cond_17
    invoke-static {p1, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 327
    add-int/lit8 p2, v1, 0x4

    .line 328
    .end local v1    # "nextPosition":I
    goto :goto_c

    .line 329
    :cond_21
    :goto_21
    return p2
.end method

.method static blacklist decodeFixed64([BI)J
    .registers 9
    .param p0, "data"    # [B
    .param p1, "position"    # I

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

    add-int/lit8 v4, p1, 0x7

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v2, v4

    const/16 v4, 0x38

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method static blacklist decodeFixed64List(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 10
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[BII",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .line 335
    .local p4, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p4

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    .line 336
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 337
    add-int/lit8 p2, p2, 0x8

    .line 338
    :goto_c
    if-ge p2, p3, :cond_21

    .line 339
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 340
    .local v1, "nextPosition":I
    iget v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v2, :cond_17

    .line 341
    goto :goto_21

    .line 343
    :cond_17
    invoke-static {p1, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 344
    add-int/lit8 p2, v1, 0x8

    .line 345
    .end local v1    # "nextPosition":I
    goto :goto_c

    .line 346
    :cond_21
    :goto_21
    return p2
.end method

.method static blacklist decodeFloat([BI)F
    .registers 3
    .param p0, "data"    # [B
    .param p1, "position"    # I

    .line 164
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method static blacklist decodeFloatList(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 9
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[BII",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .line 352
    .local p4, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p4

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    .line 353
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/FloatArrayList;
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->addFloat(F)V

    .line 354
    add-int/lit8 p2, p2, 0x4

    .line 355
    :goto_c
    if-ge p2, p3, :cond_21

    .line 356
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 357
    .local v1, "nextPosition":I
    iget v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v2, :cond_17

    .line 358
    goto :goto_21

    .line 360
    :cond_17
    invoke-static {p1, v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->addFloat(F)V

    .line 361
    add-int/lit8 p2, v1, 0x4

    .line 362
    .end local v1    # "nextPosition":I
    goto :goto_c

    .line 363
    :cond_21
    :goto_21
    return p2
.end method

.method static blacklist decodeGroupField(Landroid/net/http/internal/com/google/protobuf/Schema;[BIIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 13
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p4, "endGroup"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;[BIII",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 232
    .local p0, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v0

    .line 233
    .local v0, "msg":Ljava/lang/Object;, "TT;"
    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    .end local p0    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    .end local p1    # "data":[B
    .end local p2    # "position":I
    .end local p3    # "limit":I
    .end local p4    # "endGroup":I
    .end local p5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .local v1, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    .local v2, "data":[B
    .local v3, "position":I
    .local v4, "limit":I
    .local v5, "endGroup":I
    .local v6, "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    invoke-static/range {v0 .. v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;[BIIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 234
    .local p0, "offset":I
    invoke-interface {v1, v0}, Landroid/net/http/internal/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 235
    iput-object v0, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 236
    return p0
.end method

.method static blacklist decodeGroupList(Landroid/net/http/internal/com/google/protobuf/Schema;I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 14
    .param p1, "tag"    # I
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "limit"    # I
    .param p6, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "*>;I[BII",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 769
    .local p0, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    .local p5, "output":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<Ljava/lang/Object;>;"
    and-int/lit8 v0, p1, -0x8

    or-int/lit8 v5, v0, 0x4

    .line 770
    .local v5, "endgroup":I
    move-object v1, p0

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p6

    .end local p0    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    .end local p2    # "data":[B
    .end local p3    # "position":I
    .end local p4    # "limit":I
    .end local p6    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .local v1, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    .local v2, "data":[B
    .local v3, "position":I
    .local v4, "limit":I
    .local v6, "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    invoke-static/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeGroupField(Landroid/net/http/internal/com/google/protobuf/Schema;[BIIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 771
    .end local v3    # "position":I
    .local p0, "position":I
    iget-object p2, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-interface {p5, p2}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    .line 772
    :goto_12
    if-ge p0, v4, :cond_27

    .line 773
    invoke-static {v2, p0, v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 774
    .local v3, "nextPosition":I
    iget p2, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p1, p2, :cond_1d

    .line 775
    goto :goto_27

    .line 777
    :cond_1d
    invoke-static/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeGroupField(Landroid/net/http/internal/com/google/protobuf/Schema;[BIIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 778
    iget-object p2, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-interface {p5, p2}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    .line 779
    .end local v3    # "nextPosition":I
    goto :goto_12

    .line 780
    :cond_27
    :goto_27
    return p0
.end method

.method static blacklist decodeMessageField(Landroid/net/http/internal/com/google/protobuf/Schema;[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 11
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p4, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;[BII",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 221
    .local p0, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v0

    .line 222
    .local v0, "msg":Ljava/lang/Object;, "TT;"
    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    .end local p0    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    .end local p1    # "data":[B
    .end local p2    # "position":I
    .end local p3    # "limit":I
    .end local p4    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .local v1, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    .local v2, "data":[B
    .local v3, "position":I
    .local v4, "limit":I
    .local v5, "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 223
    .local p0, "offset":I
    invoke-interface {v1, v0}, Landroid/net/http/internal/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 224
    iput-object v0, v5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 225
    return p0
.end method

.method static blacklist decodeMessageList(Landroid/net/http/internal/com/google/protobuf/Schema;I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 10
    .param p1, "tag"    # I
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "limit"    # I
    .param p6, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "*>;I[BII",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 741
    .local p0, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<*>;"
    .local p5, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p5

    .line 742
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<Ljava/lang/Object;>;"
    invoke-static {p0, p2, p3, p4, p6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeMessageField(Landroid/net/http/internal/com/google/protobuf/Schema;[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p3

    .line 743
    iget-object v1, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-interface {v0, v1}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    .line 744
    :goto_a
    if-ge p3, p4, :cond_1f

    .line 745
    invoke-static {p2, p3, p6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 746
    .local v1, "nextPosition":I
    iget v2, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p1, v2, :cond_15

    .line 747
    goto :goto_1f

    .line 749
    :cond_15
    invoke-static {p0, p2, v1, p4, p6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeMessageField(Landroid/net/http/internal/com/google/protobuf/Schema;[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p3

    .line 750
    iget-object v2, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-interface {v0, v2}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    .line 751
    .end local v1    # "nextPosition":I
    goto :goto_a

    .line 752
    :cond_1f
    :goto_1f
    return p3
.end method

.method static blacklist decodePackedBoolList([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 10
    .param p0, "data"    # [B
    .param p1, "position"    # I
    .param p3, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 558
    .local p2, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;

    .line 559
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 560
    iget v1, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v1, p1

    .line 561
    .local v1, "fieldLimit":I
    :goto_a
    if-ge p1, v1, :cond_1f

    .line 562
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 563
    iget-wide v2, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1a

    const/4 v2, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v2, 0x0

    :goto_1b
    invoke-virtual {v0, v2}, Landroid/net/http/internal/com/google/protobuf/BooleanArrayList;->addBoolean(Z)V

    goto :goto_a

    .line 565
    :cond_1f
    if-ne p1, v1, :cond_22

    .line 568
    return p1

    .line 566
    :cond_22
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method static blacklist decodePackedDoubleList([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 9
    .param p0, "data"    # [B
    .param p1, "position"    # I
    .param p3, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 536
    .local p2, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;

    .line 537
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 538
    iget v1, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 539
    .local v1, "packedDataByteSize":I
    add-int v2, p1, v1

    .line 540
    .local v2, "fieldLimit":I
    array-length v3, p0

    if-gt v2, v3, :cond_2c

    .line 543
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->size()I

    move-result v3

    div-int/lit8 v4, v1, 0x8

    add-int/2addr v3, v4

    invoke-virtual {v0, v3}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->ensureCapacity(I)V

    .line 544
    :goto_18
    if-ge p1, v2, :cond_24

    .line 545
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Landroid/net/http/internal/com/google/protobuf/DoubleArrayList;->addDouble(D)V

    .line 546
    add-int/lit8 p1, p1, 0x8

    goto :goto_18

    .line 548
    :cond_24
    if-ne p1, v2, :cond_27

    .line 551
    return p1

    .line 549
    :cond_27
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3

    .line 541
    :cond_2c
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3
.end method

.method static blacklist decodePackedFixed32List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 9
    .param p0, "data"    # [B
    .param p1, "position"    # I
    .param p3, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 470
    .local p2, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 471
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 472
    iget v1, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 473
    .local v1, "packedDataByteSize":I
    add-int v2, p1, v1

    .line 474
    .local v2, "fieldLimit":I
    array-length v3, p0

    if-gt v2, v3, :cond_2c

    .line 477
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->size()I

    move-result v3

    div-int/lit8 v4, v1, 0x4

    add-int/2addr v3, v4

    invoke-virtual {v0, v3}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->ensureCapacity(I)V

    .line 478
    :goto_18
    if-ge p1, v2, :cond_24

    .line 479
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 480
    add-int/lit8 p1, p1, 0x4

    goto :goto_18

    .line 482
    :cond_24
    if-ne p1, v2, :cond_27

    .line 485
    return p1

    .line 483
    :cond_27
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3

    .line 475
    :cond_2c
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3
.end method

.method static blacklist decodePackedFixed64List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 9
    .param p0, "data"    # [B
    .param p1, "position"    # I
    .param p3, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 492
    .local p2, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    .line 493
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 494
    iget v1, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 495
    .local v1, "packedDataByteSize":I
    add-int v2, p1, v1

    .line 496
    .local v2, "fieldLimit":I
    array-length v3, p0

    if-gt v2, v3, :cond_2c

    .line 499
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->size()I

    move-result v3

    div-int/lit8 v4, v1, 0x8

    add-int/2addr v3, v4

    invoke-virtual {v0, v3}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->ensureCapacity(I)V

    .line 500
    :goto_18
    if-ge p1, v2, :cond_24

    .line 501
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 502
    add-int/lit8 p1, p1, 0x8

    goto :goto_18

    .line 504
    :cond_24
    if-ne p1, v2, :cond_27

    .line 507
    return p1

    .line 505
    :cond_27
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3

    .line 497
    :cond_2c
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3
.end method

.method static blacklist decodePackedFloatList([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 9
    .param p0, "data"    # [B
    .param p1, "position"    # I
    .param p3, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 514
    .local p2, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;

    .line 515
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/FloatArrayList;
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 516
    iget v1, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 517
    .local v1, "packedDataByteSize":I
    add-int v2, p1, v1

    .line 518
    .local v2, "fieldLimit":I
    array-length v3, p0

    if-gt v2, v3, :cond_2c

    .line 521
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->size()I

    move-result v3

    div-int/lit8 v4, v1, 0x4

    add-int/2addr v3, v4

    invoke-virtual {v0, v3}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->ensureCapacity(I)V

    .line 522
    :goto_18
    if-ge p1, v2, :cond_24

    .line 523
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/http/internal/com/google/protobuf/FloatArrayList;->addFloat(F)V

    .line 524
    add-int/lit8 p1, p1, 0x4

    goto :goto_18

    .line 526
    :cond_24
    if-ne p1, v2, :cond_27

    .line 529
    return p1

    .line 527
    :cond_27
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3

    .line 519
    :cond_2c
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3
.end method

.method static blacklist decodePackedSInt32List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 7
    .param p0, "data"    # [B
    .param p1, "position"    # I
    .param p3, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 575
    .local p2, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 576
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 577
    iget v1, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v1, p1

    .line 578
    .local v1, "fieldLimit":I
    :goto_a
    if-ge p1, v1, :cond_1a

    .line 579
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 580
    iget v2, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    goto :goto_a

    .line 582
    :cond_1a
    if-ne p1, v1, :cond_1d

    .line 585
    return p1

    .line 583
    :cond_1d
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method static blacklist decodePackedSInt64List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 8
    .param p0, "data"    # [B
    .param p1, "position"    # I
    .param p3, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 592
    .local p2, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    .line 593
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 594
    iget v1, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v1, p1

    .line 595
    .local v1, "fieldLimit":I
    :goto_a
    if-ge p1, v1, :cond_1a

    .line 596
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 597
    iget-wide v2, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    goto :goto_a

    .line 599
    :cond_1a
    if-ne p1, v1, :cond_1d

    .line 602
    return p1

    .line 600
    :cond_1d
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method static blacklist decodePackedVarint32List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 7
    .param p0, "data"    # [B
    .param p1, "position"    # I
    .param p3, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 437
    .local p2, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 438
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 439
    iget v1, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v1, p1

    .line 440
    .local v1, "fieldLimit":I
    :goto_a
    if-ge p1, v1, :cond_16

    .line 441
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 442
    iget v2, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {v0, v2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    goto :goto_a

    .line 444
    :cond_16
    if-ne p1, v1, :cond_19

    .line 447
    return p1

    .line 445
    :cond_19
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method static blacklist decodePackedVarint64List([BILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 8
    .param p0, "data"    # [B
    .param p1, "position"    # I
    .param p3, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 453
    .local p2, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    .line 454
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 455
    iget v1, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v1, p1

    .line 456
    .local v1, "fieldLimit":I
    :goto_a
    if-ge p1, v1, :cond_16

    .line 457
    invoke-static {p0, p1, p3}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 458
    iget-wide v2, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-virtual {v0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    goto :goto_a

    .line 460
    :cond_16
    if-ne p1, v1, :cond_19

    .line 463
    return p1

    .line 461
    :cond_19
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method static blacklist decodeSInt32List(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 9
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[BII",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .line 403
    .local p4, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p4

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 404
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 405
    iget v1, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 406
    :goto_10
    if-ge p2, p3, :cond_29

    .line 407
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 408
    .local v1, "nextPosition":I
    iget v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v2, :cond_1b

    .line 409
    goto :goto_29

    .line 411
    :cond_1b
    invoke-static {p1, v1, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 412
    iget v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 413
    .end local v1    # "nextPosition":I
    goto :goto_10

    .line 414
    :cond_29
    :goto_29
    return p2
.end method

.method static blacklist decodeSInt64List(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 10
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[BII",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .line 420
    .local p4, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p4

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    .line 421
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 422
    iget-wide v1, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 423
    :goto_10
    if-ge p2, p3, :cond_29

    .line 424
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 425
    .local v1, "nextPosition":I
    iget v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v2, :cond_1b

    .line 426
    goto :goto_29

    .line 428
    :cond_1b
    invoke-static {p1, v1, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 429
    iget-wide v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 430
    .end local v1    # "nextPosition":I
    goto :goto_10

    .line 431
    :cond_29
    :goto_29
    return p2
.end method

.method static blacklist decodeString([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 6
    .param p0, "data"    # [B
    .param p1, "position"    # I
    .param p2, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 170
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 171
    iget v0, p2, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 172
    .local v0, "length":I
    if-ltz v0, :cond_1b

    .line 174
    if-nez v0, :cond_f

    .line 175
    const-string v1, ""

    iput-object v1, p2, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 176
    return p1

    .line 178
    :cond_f
    new-instance v1, Ljava/lang/String;

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, p1, v0, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v1, p2, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 179
    add-int v1, p1, v0

    return v1

    .line 173
    :cond_1b
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method static blacklist decodeStringList(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 13
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[BII",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 610
    .local p4, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p4

    .line 611
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<Ljava/lang/String;>;"
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 612
    iget v1, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 613
    .local v1, "length":I
    if-ltz v1, :cond_47

    .line 615
    const-string v2, ""

    if-nez v1, :cond_11

    .line 616
    invoke-interface {v0, v2}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    .line 618
    :cond_11
    new-instance v3, Ljava/lang/String;

    sget-object v4, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, p1, p2, v1, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 619
    .local v3, "value":Ljava/lang/String;
    invoke-interface {v0, v3}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    .line 620
    add-int/2addr p2, v1

    .line 622
    .end local v3    # "value":Ljava/lang/String;
    :goto_1c
    if-ge p2, p3, :cond_46

    .line 623
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 624
    .local v3, "nextPosition":I
    iget v4, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v4, :cond_27

    .line 625
    goto :goto_46

    .line 627
    :cond_27
    invoke-static {p1, v3, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 628
    iget v4, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 629
    .local v4, "nextLength":I
    if-ltz v4, :cond_41

    .line 631
    if-nez v4, :cond_35

    .line 632
    invoke-interface {v0, v2}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    goto :goto_40

    .line 634
    :cond_35
    new-instance v5, Ljava/lang/String;

    sget-object v6, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, p1, p2, v4, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 635
    .local v5, "value":Ljava/lang/String;
    invoke-interface {v0, v5}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    .line 636
    add-int/2addr p2, v4

    .line 638
    .end local v3    # "nextPosition":I
    .end local v4    # "nextLength":I
    .end local v5    # "value":Ljava/lang/String;
    :goto_40
    goto :goto_1c

    .line 630
    .restart local v3    # "nextPosition":I
    .restart local v4    # "nextLength":I
    :cond_41
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 639
    .end local v3    # "nextPosition":I
    .end local v4    # "nextLength":I
    :cond_46
    :goto_46
    return p2

    .line 614
    :cond_47
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method static blacklist decodeStringListRequireUtf8(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 13
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[BII",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 649
    .local p4, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p4

    .line 650
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<Ljava/lang/String;>;"
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 651
    iget v1, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 652
    .local v1, "length":I
    if-ltz v1, :cond_61

    .line 654
    const-string v2, ""

    if-nez v1, :cond_11

    .line 655
    invoke-interface {v0, v2}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    goto :goto_24

    .line 657
    :cond_11
    add-int v3, p2, v1

    invoke-static {p1, p2, v3}, Landroid/net/http/internal/com/google/protobuf/Utf8;->isValidUtf8([BII)Z

    move-result v3

    if-eqz v3, :cond_5c

    .line 660
    new-instance v3, Ljava/lang/String;

    sget-object v4, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, p1, p2, v1, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 661
    .local v3, "value":Ljava/lang/String;
    invoke-interface {v0, v3}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    .line 662
    add-int/2addr p2, v1

    .line 664
    .end local v3    # "value":Ljava/lang/String;
    :goto_24
    if-ge p2, p3, :cond_5b

    .line 665
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 666
    .local v3, "nextPosition":I
    iget v4, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v4, :cond_2f

    .line 667
    goto :goto_5b

    .line 669
    :cond_2f
    invoke-static {p1, v3, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 670
    iget v4, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 671
    .local v4, "nextLength":I
    if-ltz v4, :cond_56

    .line 673
    if-nez v4, :cond_3d

    .line 674
    invoke-interface {v0, v2}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    goto :goto_50

    .line 676
    :cond_3d
    add-int v5, p2, v4

    invoke-static {p1, p2, v5}, Landroid/net/http/internal/com/google/protobuf/Utf8;->isValidUtf8([BII)Z

    move-result v5

    if-eqz v5, :cond_51

    .line 679
    new-instance v5, Ljava/lang/String;

    sget-object v6, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, p1, p2, v4, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 680
    .local v5, "value":Ljava/lang/String;
    invoke-interface {v0, v5}, Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;->add(Ljava/lang/Object;)Z

    .line 681
    add-int/2addr p2, v4

    .line 683
    .end local v3    # "nextPosition":I
    .end local v4    # "nextLength":I
    .end local v5    # "value":Ljava/lang/String;
    :goto_50
    goto :goto_24

    .line 677
    .restart local v3    # "nextPosition":I
    .restart local v4    # "nextLength":I
    :cond_51
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 672
    :cond_56
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 684
    .end local v3    # "nextPosition":I
    .end local v4    # "nextLength":I
    :cond_5b
    :goto_5b
    return p2

    .line 658
    :cond_5c
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 653
    :cond_61
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method static blacklist decodeStringRequireUtf8([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 5
    .param p0, "data"    # [B
    .param p1, "position"    # I
    .param p2, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 186
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 187
    iget v0, p2, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 188
    .local v0, "length":I
    if-ltz v0, :cond_18

    .line 190
    if-nez v0, :cond_f

    .line 191
    const-string v1, ""

    iput-object v1, p2, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 192
    return p1

    .line 194
    :cond_f
    invoke-static {p0, p1, v0}, Landroid/net/http/internal/com/google/protobuf/Utf8;->decodeUtf8([BII)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 195
    add-int v1, p1, v0

    return v1

    .line 189
    :cond_18
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method static blacklist decodeUnknownField(I[BIILandroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 13
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p4, "unknownFields"    # Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1031
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    if-eqz v0, :cond_ac

    .line 1034
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_b2

    .line 1079
    :pswitch_d
    move-object v2, p1

    .end local p1    # "data":[B
    .local v2, "data":[B
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidTag()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    .line 1040
    .end local v2    # "data":[B
    .restart local p1    # "data":[B
    :pswitch_13
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p4, p0, v0}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 1041
    add-int/lit8 v0, p2, 0x4

    return v0

    .line 1059
    :pswitch_21
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->newInstance()Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;

    move-result-object v5

    .line 1060
    .local v5, "child":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    and-int/lit8 v0, p0, -0x8

    or-int/lit8 v0, v0, 0x4

    .line 1061
    .local v0, "endGroup":I
    const/4 v1, 0x0

    .line 1062
    .local v1, "lastTag":I
    iget v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 1063
    iget v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->checkRecursionLimit(I)V

    .line 1064
    :goto_35
    if-ge p2, p3, :cond_4c

    .line 1065
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 1066
    .end local p2    # "position":I
    .local v3, "position":I
    iget v1, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 1067
    if-ne v1, v0, :cond_44

    .line 1068
    move-object v2, p1

    move v4, p3

    move-object v6, p5

    move p2, v3

    goto :goto_4f

    .line 1070
    :cond_44
    move-object v2, p1

    move v4, p3

    move-object v6, p5

    .end local p1    # "data":[B
    .end local p3    # "limit":I
    .end local p5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .restart local v2    # "data":[B
    .local v4, "limit":I
    .local v6, "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    invoke-static/range {v1 .. v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeUnknownField(I[BIILandroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .end local v3    # "position":I
    .restart local p2    # "position":I
    goto :goto_35

    .line 1064
    .end local v2    # "data":[B
    .end local v4    # "limit":I
    .end local v6    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .restart local p1    # "data":[B
    .restart local p3    # "limit":I
    .restart local p5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    :cond_4c
    move-object v2, p1

    move v4, p3

    move-object v6, p5

    .line 1072
    .end local p1    # "data":[B
    .end local p3    # "limit":I
    .end local p5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .restart local v2    # "data":[B
    .restart local v4    # "limit":I
    .restart local v6    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    :goto_4f
    iget p1, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    add-int/lit8 p1, p1, -0x1

    iput p1, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 1073
    if-gt p2, v4, :cond_5d

    if-ne v1, v0, :cond_5d

    .line 1076
    invoke-virtual {p4, p0, v5}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 1077
    return p2

    .line 1074
    :cond_5d
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    .line 1046
    .end local v0    # "endGroup":I
    .end local v1    # "lastTag":I
    .end local v2    # "data":[B
    .end local v4    # "limit":I
    .end local v5    # "child":Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;
    .end local v6    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .restart local p1    # "data":[B
    .restart local p3    # "limit":I
    .restart local p5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    :pswitch_62
    move-object v2, p1

    move v4, p3

    move-object v6, p5

    .end local p1    # "data":[B
    .end local p3    # "limit":I
    .end local p5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .restart local v2    # "data":[B
    .restart local v4    # "limit":I
    .restart local v6    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    invoke-static {v2, p2, v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 1047
    .end local p2    # "position":I
    .local p1, "position":I
    iget p2, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 1048
    .local p2, "length":I
    if-ltz p2, :cond_88

    .line 1050
    array-length p3, v2

    sub-int/2addr p3, p1

    if-gt p2, p3, :cond_83

    .line 1052
    if-nez p2, :cond_79

    .line 1053
    sget-object p3, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {p4, p0, p3}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    goto :goto_80

    .line 1055
    :cond_79
    invoke-static {v2, p1, p2}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFrom([BII)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object p3

    invoke-virtual {p4, p0, p3}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 1057
    :goto_80
    add-int p3, p1, p2

    return p3

    .line 1051
    :cond_83
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p3

    throw p3

    .line 1049
    :cond_88
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p3

    throw p3

    .line 1043
    .end local v2    # "data":[B
    .end local v4    # "limit":I
    .end local v6    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .local p1, "data":[B
    .local p2, "position":I
    .restart local p3    # "limit":I
    .restart local p5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    :pswitch_8d
    move-object v2, p1

    .end local p1    # "data":[B
    .restart local v2    # "data":[B
    invoke-static {v2, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p4, p0, p1}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 1044
    add-int/lit8 p1, p2, 0x8

    return p1

    .line 1036
    .end local v2    # "data":[B
    .restart local p1    # "data":[B
    :pswitch_9c
    move-object v2, p1

    move-object v6, p5

    .end local p1    # "data":[B
    .end local p5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .restart local v2    # "data":[B
    .restart local v6    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    invoke-static {v2, p2, v6}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    .line 1037
    .end local p2    # "position":I
    .local p1, "position":I
    iget-wide p2, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p4, p0, p2}, Landroid/net/http/internal/com/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 1038
    return p1

    .line 1032
    .end local v2    # "data":[B
    .end local v6    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .local p1, "data":[B
    .restart local p2    # "position":I
    .restart local p5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    :cond_ac
    move-object v2, p1

    .end local p1    # "data":[B
    .restart local v2    # "data":[B
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidTag()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :pswitch_data_b2
    .packed-switch 0x0
        :pswitch_9c
        :pswitch_8d
        :pswitch_62
        :pswitch_21
        :pswitch_d
        :pswitch_13
    .end packed-switch
.end method

.method static blacklist decodeVarint32(I[BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 10
    .param p0, "firstByte"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;

    .line 73
    and-int/lit8 v0, p0, 0x7f

    .line 74
    .local v0, "value":I
    add-int/lit8 v1, p2, 0x1

    .end local p2    # "position":I
    .local v1, "position":I
    aget-byte p2, p1, p2

    .line 75
    .local p2, "b2":B
    if-ltz p2, :cond_e

    .line 76
    shl-int/lit8 v2, p2, 0x7

    or-int/2addr v2, v0

    iput v2, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 77
    return v1

    .line 79
    :cond_e
    and-int/lit8 v2, p2, 0x7f

    shl-int/lit8 v2, v2, 0x7

    or-int/2addr v0, v2

    .line 81
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "position":I
    .local v2, "position":I
    aget-byte v1, p1, v1

    .line 82
    .local v1, "b3":B
    if-ltz v1, :cond_1f

    .line 83
    shl-int/lit8 v3, v1, 0xe

    or-int/2addr v3, v0

    iput v3, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 84
    return v2

    .line 86
    :cond_1f
    and-int/lit8 v3, v1, 0x7f

    shl-int/lit8 v3, v3, 0xe

    or-int/2addr v0, v3

    .line 88
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "position":I
    .local v3, "position":I
    aget-byte v2, p1, v2

    .line 89
    .local v2, "b4":B
    if-ltz v2, :cond_30

    .line 90
    shl-int/lit8 v4, v2, 0x15

    or-int/2addr v4, v0

    iput v4, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 91
    return v3

    .line 93
    :cond_30
    and-int/lit8 v4, v2, 0x7f

    shl-int/lit8 v4, v4, 0x15

    or-int/2addr v0, v4

    .line 95
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "position":I
    .local v4, "position":I
    aget-byte v3, p1, v3

    .line 96
    .local v3, "b5":B
    if-ltz v3, :cond_41

    .line 97
    shl-int/lit8 v5, v3, 0x1c

    or-int/2addr v5, v0

    iput v5, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 98
    return v4

    .line 100
    :cond_41
    and-int/lit8 v5, v3, 0x7f

    shl-int/lit8 v5, v5, 0x1c

    or-int/2addr v0, v5

    .line 102
    :goto_46
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "position":I
    .local v5, "position":I
    aget-byte v4, p1, v4

    if-gez v4, :cond_4e

    move v4, v5

    goto :goto_46

    .line 104
    :cond_4e
    iput v0, p3, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 105
    return v5
.end method

.method static blacklist decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 5
    .param p0, "data"    # [B
    .param p1, "position"    # I
    .param p2, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;

    .line 63
    add-int/lit8 v0, p1, 0x1

    .end local p1    # "position":I
    .local v0, "position":I
    aget-byte p1, p0, p1

    .line 64
    .local p1, "value":I
    if-ltz p1, :cond_9

    .line 65
    iput p1, p2, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 66
    return v0

    .line 68
    :cond_9
    invoke-static {p1, p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32(I[BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    return v1
.end method

.method static blacklist decodeVarint32List(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 9
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[BII",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .line 284
    .local p4, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p4

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/IntArrayList;

    .line 285
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/IntArrayList;
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 286
    iget v1, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 287
    :goto_c
    if-ge p2, p3, :cond_21

    .line 288
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 289
    .local v1, "nextPosition":I
    iget v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v2, :cond_17

    .line 290
    goto :goto_21

    .line 292
    :cond_17
    invoke-static {p1, v1, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 293
    iget v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {v0, v2}, Landroid/net/http/internal/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 294
    .end local v1    # "nextPosition":I
    goto :goto_c

    .line 295
    :cond_21
    :goto_21
    return p2
.end method

.method static blacklist decodeVarint64(J[BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 12
    .param p0, "firstByte"    # J
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;

    .line 124
    const-wide/16 v0, 0x7f

    and-long/2addr v0, p0

    .line 125
    .local v0, "value":J
    add-int/lit8 v2, p3, 0x1

    .end local p3    # "position":I
    .local v2, "position":I
    aget-byte p3, p2, p3

    .line 126
    .local p3, "next":B
    const/4 v3, 0x7

    .line 127
    .local v3, "shift":I
    and-int/lit8 v4, p3, 0x7f

    int-to-long v4, v4

    const/4 v6, 0x7

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    .line 128
    :goto_e
    if-gez p3, :cond_1d

    .line 129
    add-int/lit8 v4, v2, 0x1

    .end local v2    # "position":I
    .local v4, "position":I
    aget-byte p3, p2, v2

    .line 130
    add-int/lit8 v3, v3, 0x7

    .line 131
    and-int/lit8 v2, p3, 0x7f

    int-to-long v5, v2

    shl-long/2addr v5, v3

    or-long/2addr v0, v5

    move v2, v4

    goto :goto_e

    .line 133
    .end local v4    # "position":I
    .restart local v2    # "position":I
    :cond_1d
    iput-wide v0, p4, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    .line 134
    return v2
.end method

.method static blacklist decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 8
    .param p0, "data"    # [B
    .param p1, "position"    # I
    .param p2, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;

    .line 113
    add-int/lit8 v0, p1, 0x1

    .end local p1    # "position":I
    .local v0, "position":I
    aget-byte p1, p0, p1

    int-to-long v1, p1

    .line 114
    .local v1, "value":J
    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-ltz p1, :cond_e

    .line 115
    iput-wide v1, p2, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    .line 116
    return v0

    .line 118
    :cond_e
    invoke-static {v1, v2, p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64(J[BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p1

    return p1
.end method

.method static blacklist decodeVarint64List(I[BIILandroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 10
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[BII",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
            "*>;",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .line 301
    .local p4, "list":Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;, "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<*>;"
    move-object v0, p4

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LongArrayList;

    .line 302
    .local v0, "output":Landroid/net/http/internal/com/google/protobuf/LongArrayList;
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 303
    iget-wide v1, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 304
    :goto_c
    if-ge p2, p3, :cond_21

    .line 305
    invoke-static {p1, p2, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 306
    .local v1, "nextPosition":I
    iget v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq p0, v2, :cond_17

    .line 307
    goto :goto_21

    .line 309
    :cond_17
    invoke-static {p1, v1, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 310
    iget-wide v2, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-virtual {v0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 311
    .end local v1    # "nextPosition":I
    goto :goto_c

    .line 312
    :cond_21
    :goto_21
    return p2
.end method

.method static blacklist mergeGroupField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;[BIIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 14
    .param p0, "msg"    # Ljava/lang/Object;
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "limit"    # I
    .param p5, "endGroup"    # I
    .param p6, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;[BIII",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 271
    .local p1, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageSchema;

    .line 272
    .local v0, "messageSchema":Landroid/net/http/internal/com/google/protobuf/MessageSchema;, "Landroid/net/http/internal/com/google/protobuf/MessageSchema<TT;>;"
    iget v1, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 273
    iget v1, p6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->checkRecursionLimit(I)V

    .line 274
    nop

    .line 275
    move-object v1, p0

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    .end local p0    # "msg":Ljava/lang/Object;
    .end local p2    # "data":[B
    .end local p3    # "position":I
    .end local p4    # "limit":I
    .end local p5    # "endGroup":I
    .end local p6    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .local v1, "msg":Ljava/lang/Object;
    .local v2, "data":[B
    .local v3, "position":I
    .local v4, "limit":I
    .local v5, "endGroup":I
    .local v6, "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    invoke-virtual/range {v0 .. v6}, Landroid/net/http/internal/com/google/protobuf/MessageSchema;->parseMessage(Ljava/lang/Object;[BIIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    .line 276
    .local p0, "endPosition":I
    iget p2, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    add-int/lit8 p2, p2, -0x1

    iput p2, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 277
    iput-object v1, v6, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 278
    return p0
.end method

.method static blacklist mergeMessageField(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Schema;[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 12
    .param p0, "msg"    # Ljava/lang/Object;
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "limit"    # I
    .param p5, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Landroid/net/http/internal/com/google/protobuf/Schema<",
            "TT;>;[BII",
            "Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 243
    .local p1, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    add-int/lit8 v0, p3, 0x1

    .end local p3    # "position":I
    .local v0, "position":I
    aget-byte p3, p2, p3

    .line 244
    .local p3, "length":I
    if-gez p3, :cond_e

    .line 245
    invoke-static {p3, p2, v0, p5}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32(I[BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 246
    iget p3, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    move v3, v0

    goto :goto_f

    .line 244
    :cond_e
    move v3, v0

    .line 248
    .end local v0    # "position":I
    .local v3, "position":I
    :goto_f
    if-ltz p3, :cond_34

    sub-int v0, p4, v3

    if-gt p3, v0, :cond_34

    .line 251
    iget v0, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 252
    iget v0, p5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->checkRecursionLimit(I)V

    .line 253
    add-int v4, v3, p3

    move-object v1, p0

    move-object v0, p1

    move-object v2, p2

    move-object v5, p5

    .end local p0    # "msg":Ljava/lang/Object;
    .end local p1    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    .end local p2    # "data":[B
    .end local p5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .local v0, "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    .local v1, "msg":Ljava/lang/Object;
    .local v2, "data":[B
    .local v5, "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    invoke-interface/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)V

    .line 254
    iget p0, v5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    add-int/lit8 p0, p0, -0x1

    iput p0, v5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 255
    iput-object v1, v5, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 256
    add-int p0, v3, p3

    return p0

    .line 248
    .end local v0    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    .end local v1    # "msg":Ljava/lang/Object;
    .end local v2    # "data":[B
    .end local v5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .restart local p0    # "msg":Ljava/lang/Object;
    .restart local p1    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    .restart local p2    # "data":[B
    .restart local p5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    :cond_34
    move-object v1, p0

    move-object v0, p1

    move-object v2, p2

    move-object v5, p5

    .line 249
    .end local p0    # "msg":Ljava/lang/Object;
    .end local p1    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    .end local p2    # "data":[B
    .end local p5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .restart local v0    # "schema":Landroid/net/http/internal/com/google/protobuf/Schema;, "Landroid/net/http/internal/com/google/protobuf/Schema<TT;>;"
    .restart local v1    # "msg":Ljava/lang/Object;
    .restart local v2    # "data":[B
    .restart local v5    # "registers":Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public static blacklist setRecursionLimit(I)V
    .registers 1
    .param p0, "limit"    # I

    .line 1125
    sput p0, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->recursionLimit:I

    .line 1126
    return-void
.end method

.method static blacklist skipField(I[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I
    .registers 8
    .param p0, "tag"    # I
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p4, "registers"    # Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1086
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    if-eqz v0, :cond_44

    .line 1089
    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_4a

    .line 1116
    :pswitch_d
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidTag()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 1094
    :pswitch_12
    add-int/lit8 v0, p2, 0x4

    return v0

    .line 1101
    :pswitch_15
    and-int/lit8 v0, p0, -0x8

    or-int/lit8 v0, v0, 0x4

    .line 1102
    .local v0, "endGroup":I
    const/4 v1, 0x0

    .line 1103
    .local v1, "lastTag":I
    :goto_1a
    if-ge p2, p3, :cond_2a

    .line 1104
    invoke-static {p1, p2, p4}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 1105
    iget v1, p4, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 1106
    if-ne v1, v0, :cond_25

    .line 1107
    goto :goto_2a

    .line 1109
    :cond_25
    invoke-static {v1, p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->skipField(I[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    goto :goto_1a

    .line 1111
    :cond_2a
    :goto_2a
    if-gt p2, p3, :cond_2f

    if-ne v1, v0, :cond_2f

    .line 1114
    return p2

    .line 1112
    :cond_2f
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 1098
    .end local v0    # "endGroup":I
    .end local v1    # "lastTag":I
    :pswitch_34
    invoke-static {p1, p2, p4}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint32([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 1099
    iget v0, p4, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v0, p2

    return v0

    .line 1096
    :pswitch_3c
    add-int/lit8 v0, p2, 0x8

    return v0

    .line 1091
    :pswitch_3f
    invoke-static {p1, p2, p4}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders;->decodeVarint64([BILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 1092
    return p2

    .line 1087
    :cond_44
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidTag()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    nop

    :pswitch_data_4a
    .packed-switch 0x0
        :pswitch_3f
        :pswitch_3c
        :pswitch_34
        :pswitch_15
        :pswitch_d
        :pswitch_12
    .end packed-switch
.end method
