.class abstract Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;
.super Ljava/lang/Object;
.source "Utf8.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/Utf8;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "Processor"
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 358
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist partialIsValidUtf8(Ljava/nio/ByteBuffer;II)I
    .registers 9
    .param p0, "buffer"    # Ljava/nio/ByteBuffer;
    .param p1, "index"    # I
    .param p2, "limit"    # I

    .line 519
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Utf8;->-$$Nest$smestimateConsecutiveAscii(Ljava/nio/ByteBuffer;II)I

    move-result v0

    add-int/2addr p1, v0

    .line 527
    :goto_5
    if-lt p1, p2, :cond_9

    .line 528
    const/4 v0, 0x0

    return v0

    .line 530
    :cond_9
    add-int/lit8 v0, p1, 0x1

    .end local p1    # "index":I
    .local v0, "index":I
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    move v1, p1

    .local v1, "byte1":I
    if-gez p1, :cond_8d

    .line 533
    const/16 p1, -0x20

    const/4 v2, -0x1

    const/16 v3, -0x41

    if-ge v1, p1, :cond_2c

    .line 535
    if-lt v0, p2, :cond_1c

    .line 537
    return v1

    .line 542
    :cond_1c
    const/16 p1, -0x3e

    if-lt v1, p1, :cond_2b

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    if-le p1, v3, :cond_27

    goto :goto_2b

    .line 545
    :cond_27
    add-int/lit8 v0, v0, 0x1

    move p1, v0

    goto :goto_89

    .line 543
    :cond_2b
    :goto_2b
    return v2

    .line 546
    :cond_2c
    const/16 v4, -0x10

    if-ge v1, v4, :cond_5c

    .line 548
    add-int/lit8 v4, p2, -0x1

    if-lt v0, v4, :cond_3b

    .line 550
    sub-int p1, p2, v0

    invoke-static {p0, v1, v0, p1}, Landroid/net/http/internal/com/google/protobuf/Utf8;->-$$Nest$smincompleteStateFor(Ljava/nio/ByteBuffer;III)I

    move-result p1

    return p1

    .line 553
    :cond_3b
    add-int/lit8 v4, v0, 0x1

    .end local v0    # "index":I
    .local v4, "index":I
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    .line 554
    .local v0, "byte2":B
    if-gt v0, v3, :cond_5b

    const/16 v5, -0x60

    if-ne v1, p1, :cond_49

    if-lt v0, v5, :cond_5b

    :cond_49
    const/16 p1, -0x13

    if-ne v1, p1, :cond_4f

    if-ge v0, v5, :cond_5b

    .line 560
    :cond_4f
    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    if-le p1, v3, :cond_56

    goto :goto_5b

    .line 563
    :cond_56
    nop

    .end local v0    # "byte2":B
    add-int/lit8 v4, v4, 0x1

    .line 564
    move p1, v4

    goto :goto_89

    .line 561
    .restart local v0    # "byte2":B
    :cond_5b
    :goto_5b
    return v2

    .line 566
    .end local v4    # "index":I
    .local v0, "index":I
    :cond_5c
    add-int/lit8 p1, p2, -0x2

    if-lt v0, p1, :cond_67

    .line 568
    sub-int p1, p2, v0

    invoke-static {p0, v1, v0, p1}, Landroid/net/http/internal/com/google/protobuf/Utf8;->-$$Nest$smincompleteStateFor(Ljava/nio/ByteBuffer;III)I

    move-result p1

    return p1

    .line 572
    :cond_67
    add-int/lit8 p1, v0, 0x1

    .end local v0    # "index":I
    .restart local p1    # "index":I
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    .line 573
    .local v0, "byte2":I
    if-gt v0, v3, :cond_8c

    shl-int/lit8 v4, v1, 0x1c

    add-int/lit8 v5, v0, 0x70

    add-int/2addr v4, v5

    shr-int/lit8 v4, v4, 0x1e

    if-nez v4, :cond_8c

    add-int/lit8 v4, p1, 0x1

    .line 580
    .end local p1    # "index":I
    .restart local v4    # "index":I
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    if-gt p1, v3, :cond_8b

    add-int/lit8 p1, v4, 0x1

    .line 582
    .end local v4    # "index":I
    .restart local p1    # "index":I
    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    if-le v4, v3, :cond_89

    goto :goto_8c

    .line 586
    .end local v0    # "byte2":I
    .end local v1    # "byte1":I
    :cond_89
    :goto_89
    goto/16 :goto_5

    .line 580
    .end local p1    # "index":I
    .restart local v0    # "byte2":I
    .restart local v1    # "byte1":I
    .restart local v4    # "index":I
    :cond_8b
    move p1, v4

    .line 583
    .end local v4    # "index":I
    .restart local p1    # "index":I
    :cond_8c
    :goto_8c
    return v2

    .line 530
    .end local p1    # "index":I
    .local v0, "index":I
    :cond_8d
    move p1, v0

    goto/16 :goto_5
.end method


# virtual methods
.method final blacklist decodeUtf8(Ljava/nio/ByteBuffer;II)Ljava/lang/String;
    .registers 7
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "index"    # I
    .param p3, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 604
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 605
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    .line 606
    .local v0, "offset":I
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    add-int v2, v0, p2

    invoke-virtual {p0, v1, v2, p3}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->decodeUtf8([BII)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 607
    .end local v0    # "offset":I
    :cond_15
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 608
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->decodeUtf8Direct(Ljava/nio/ByteBuffer;II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 610
    :cond_20
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->decodeUtf8Default(Ljava/nio/ByteBuffer;II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method abstract blacklist decodeUtf8([BII)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation
.end method

.method final blacklist decodeUtf8Default(Ljava/nio/ByteBuffer;II)Ljava/lang/String;
    .registers 14
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "index"    # I
    .param p3, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 624
    or-int v0, p2, p3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    sub-int/2addr v1, p2

    sub-int/2addr v1, p3

    or-int/2addr v0, v1

    if-ltz v0, :cond_c0

    .line 629
    move v0, p2

    .line 630
    .local v0, "offset":I
    add-int v1, v0, p3

    .line 634
    .local v1, "limit":I
    new-array v6, p3, [C

    .line 635
    .local v6, "resultArr":[C
    const/4 v2, 0x0

    .line 639
    .local v2, "resultPos":I
    :goto_11
    if-ge v0, v1, :cond_27

    .line 640
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    .line 641
    .local v3, "b":B
    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/Utf8$DecodeUtil;->-$$Nest$smisOneByte(B)Z

    move-result v4

    if-nez v4, :cond_1e

    .line 642
    goto :goto_27

    .line 644
    :cond_1e
    add-int/lit8 v0, v0, 0x1

    .line 645
    add-int/lit8 v4, v2, 0x1

    .end local v2    # "resultPos":I
    .local v4, "resultPos":I
    invoke-static {v3, v6, v2}, Landroid/net/http/internal/com/google/protobuf/Utf8$DecodeUtil;->-$$Nest$smhandleOneByte(B[CI)V

    .line 646
    .end local v3    # "b":B
    move v2, v4

    goto :goto_11

    .line 648
    .end local v4    # "resultPos":I
    .restart local v2    # "resultPos":I
    :cond_27
    :goto_27
    move v7, v2

    .end local v2    # "resultPos":I
    .local v7, "resultPos":I
    :goto_28
    if-ge v0, v1, :cond_b9

    .line 649
    add-int/lit8 v2, v0, 0x1

    move v3, v2

    .end local v0    # "offset":I
    .local v3, "offset":I
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    .line 650
    .local v2, "byte1":B
    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/Utf8$DecodeUtil;->-$$Nest$smisOneByte(B)Z

    move-result v0

    if-eqz v0, :cond_55

    .line 651
    add-int/lit8 v0, v7, 0x1

    .end local v7    # "resultPos":I
    .local v0, "resultPos":I
    invoke-static {v2, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Utf8$DecodeUtil;->-$$Nest$smhandleOneByte(B[CI)V

    .line 654
    :goto_3c
    if-ge v3, v1, :cond_52

    .line 655
    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    .line 656
    .local v4, "b":B
    invoke-static {v4}, Landroid/net/http/internal/com/google/protobuf/Utf8$DecodeUtil;->-$$Nest$smisOneByte(B)Z

    move-result v5

    if-nez v5, :cond_49

    .line 657
    goto :goto_52

    .line 659
    :cond_49
    add-int/lit8 v3, v3, 0x1

    .line 660
    add-int/lit8 v5, v0, 0x1

    .end local v0    # "resultPos":I
    .local v5, "resultPos":I
    invoke-static {v4, v6, v0}, Landroid/net/http/internal/com/google/protobuf/Utf8$DecodeUtil;->-$$Nest$smhandleOneByte(B[CI)V

    .line 661
    .end local v4    # "b":B
    move v0, v5

    goto :goto_3c

    .line 692
    .end local v2    # "byte1":B
    .end local v5    # "resultPos":I
    .restart local v0    # "resultPos":I
    :cond_52
    :goto_52
    move v7, v0

    move v0, v3

    goto :goto_b2

    .line 662
    .end local v0    # "resultPos":I
    .restart local v2    # "byte1":B
    .restart local v7    # "resultPos":I
    :cond_55
    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/Utf8$DecodeUtil;->-$$Nest$smisTwoBytes(B)Z

    move-result v0

    if-eqz v0, :cond_6f

    .line 663
    if-ge v3, v1, :cond_6a

    .line 666
    add-int/lit8 v0, v3, 0x1

    .line 667
    .end local v3    # "offset":I
    .local v0, "offset":I
    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    add-int/lit8 v4, v7, 0x1

    .line 666
    .end local v7    # "resultPos":I
    .local v4, "resultPos":I
    invoke-static {v2, v3, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Utf8$DecodeUtil;->-$$Nest$smhandleTwoBytes(BB[CI)V

    move v7, v4

    goto :goto_b2

    .line 664
    .end local v0    # "offset":I
    .end local v4    # "resultPos":I
    .restart local v3    # "offset":I
    .restart local v7    # "resultPos":I
    :cond_6a
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 668
    :cond_6f
    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/Utf8$DecodeUtil;->-$$Nest$smisThreeBytes(B)Z

    move-result v0

    if-eqz v0, :cond_92

    .line 669
    add-int/lit8 v0, v1, -0x1

    if-ge v3, v0, :cond_8d

    .line 672
    add-int/lit8 v0, v3, 0x1

    .line 674
    .end local v3    # "offset":I
    .restart local v0    # "offset":I
    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    add-int/lit8 v4, v0, 0x1

    .line 675
    .end local v0    # "offset":I
    .local v4, "offset":I
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    add-int/lit8 v5, v7, 0x1

    .line 672
    .end local v7    # "resultPos":I
    .restart local v5    # "resultPos":I
    invoke-static {v2, v3, v0, v6, v7}, Landroid/net/http/internal/com/google/protobuf/Utf8$DecodeUtil;->-$$Nest$smhandleThreeBytes(BBB[CI)V

    move v0, v4

    move v7, v5

    goto :goto_b2

    .line 670
    .end local v4    # "offset":I
    .end local v5    # "resultPos":I
    .restart local v3    # "offset":I
    .restart local v7    # "resultPos":I
    :cond_8d
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 679
    :cond_92
    add-int/lit8 v0, v1, -0x2

    if-ge v3, v0, :cond_b4

    .line 682
    add-int/lit8 v0, v3, 0x1

    .line 684
    .end local v3    # "offset":I
    .restart local v0    # "offset":I
    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    add-int/lit8 v4, v0, 0x1

    .line 685
    .end local v0    # "offset":I
    .restart local v4    # "offset":I
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    add-int/lit8 v8, v4, 0x1

    .line 686
    .end local v4    # "offset":I
    .local v8, "offset":I
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    add-int/lit8 v9, v7, 0x1

    .line 682
    .end local v7    # "resultPos":I
    .local v9, "resultPos":I
    move v4, v0

    .restart local v7    # "resultPos":I
    invoke-static/range {v2 .. v7}, Landroid/net/http/internal/com/google/protobuf/Utf8$DecodeUtil;->-$$Nest$smhandleFourBytes(BBBB[CI)V

    .line 690
    .end local v7    # "resultPos":I
    add-int/lit8 v9, v9, 0x1

    move v0, v8

    move v7, v9

    .line 692
    .end local v2    # "byte1":B
    .end local v8    # "offset":I
    .end local v9    # "resultPos":I
    .restart local v0    # "offset":I
    .restart local v7    # "resultPos":I
    :goto_b2
    goto/16 :goto_28

    .line 680
    .end local v0    # "offset":I
    .restart local v2    # "byte1":B
    .restart local v3    # "offset":I
    :cond_b4
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 694
    .end local v2    # "byte1":B
    .end local v3    # "offset":I
    .restart local v0    # "offset":I
    :cond_b9
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x0

    invoke-direct {v2, v6, v3, v7}, Ljava/lang/String;-><init>([CII)V

    return-object v2

    .line 625
    .end local v0    # "offset":I
    .end local v1    # "limit":I
    .end local v6    # "resultArr":[C
    .end local v7    # "resultPos":I
    :cond_c0
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    .line 626
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "buffer limit=%d, index=%d, limit=%d"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method abstract blacklist decodeUtf8Direct(Ljava/nio/ByteBuffer;II)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation
.end method

.method abstract blacklist encodeUtf8(Ljava/lang/String;[BII)I
.end method

.method final blacklist encodeUtf8(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    .registers 7
    .param p1, "in"    # Ljava/lang/String;
    .param p2, "out"    # Ljava/nio/ByteBuffer;

    .line 747
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 748
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    .line 749
    .local v0, "offset":I
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    invoke-static {p1, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Utf8;->encode(Ljava/lang/String;[BII)I

    move-result v1

    .line 750
    .local v1, "endIndex":I
    sub-int v2, v1, v0

    invoke-static {p2, v2}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->position(Ljava/nio/Buffer;I)V

    .line 751
    .end local v0    # "offset":I
    .end local v1    # "endIndex":I
    goto :goto_2e

    :cond_21
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 752
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->encodeUtf8Direct(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    goto :goto_2e

    .line 754
    :cond_2b
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->encodeUtf8Default(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    .line 756
    :goto_2e
    return-void
.end method

.method final blacklist encodeUtf8Default(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    .registers 12
    .param p1, "in"    # Ljava/lang/String;
    .param p2, "out"    # Ljava/nio/ByteBuffer;

    .line 766
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 767
    .local v0, "inLength":I
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    .line 768
    .local v1, "outIx":I
    const/4 v2, 0x0

    .line 776
    .local v2, "inIx":I
    :goto_9
    const/16 v3, 0x80

    if-ge v2, v0, :cond_20

    :try_start_d
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    move v5, v4

    .local v5, "c":C
    if-ge v4, v3, :cond_20

    .line 777
    add-int v3, v1, v2

    int-to-byte v4, v5

    invoke-virtual {p2, v3, v4}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 776
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 825
    .end local v5    # "c":C
    :catch_1d
    move-exception v3

    goto/16 :goto_cc

    .line 779
    :cond_20
    if-ne v2, v0, :cond_28

    .line 781
    add-int v3, v1, v2

    invoke-static {p2, v3}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->position(Ljava/nio/Buffer;I)V

    .line 782
    return-void

    .line 785
    :cond_28
    add-int/2addr v1, v2

    .line 786
    :goto_29
    if-ge v2, v0, :cond_c7

    .line 787
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 788
    .local v4, "c":C
    if-ge v4, v3, :cond_37

    .line 790
    int-to-byte v5, v4

    invoke-virtual {p2, v1, v5}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;
    :try_end_35
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_d .. :try_end_35} :catch_1d

    goto/16 :goto_c1

    .line 791
    :cond_37
    const/16 v5, 0x800

    if-ge v4, v5, :cond_53

    .line 795
    add-int/lit8 v5, v1, 0x1

    .end local v1    # "outIx":I
    .local v5, "outIx":I
    ushr-int/lit8 v6, v4, 0x6

    or-int/lit16 v6, v6, 0xc0

    int-to-byte v6, v6

    :try_start_42
    invoke-virtual {p2, v1, v6}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 796
    and-int/lit8 v1, v4, 0x3f

    or-int/2addr v1, v3

    int-to-byte v1, v1

    invoke-virtual {p2, v5, v1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;
    :try_end_4c
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_42 .. :try_end_4c} :catch_4f

    move v1, v5

    goto/16 :goto_c1

    .line 825
    .end local v4    # "c":C
    :catch_4f
    move-exception v3

    move v1, v5

    goto/16 :goto_cc

    .line 797
    .end local v5    # "outIx":I
    .restart local v1    # "outIx":I
    .restart local v4    # "c":C
    :cond_53
    const v5, 0xd800

    if-lt v4, v5, :cond_a5

    const v5, 0xdfff

    if-ge v5, v4, :cond_5e

    goto :goto_a5

    .line 811
    :cond_5e
    add-int/lit8 v5, v2, 0x1

    if-eq v5, v0, :cond_9f

    add-int/lit8 v2, v2, 0x1

    :try_start_64
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    move v6, v5

    .local v6, "low":C
    invoke-static {v4, v5}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    move-result v5

    if-eqz v5, :cond_9f

    .line 815
    invoke-static {v4, v6}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v5
    :try_end_73
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_64 .. :try_end_73} :catch_1d

    .line 816
    .local v5, "codePoint":I
    add-int/lit8 v7, v1, 0x1

    .end local v1    # "outIx":I
    .local v7, "outIx":I
    ushr-int/lit8 v8, v5, 0x12

    or-int/lit16 v8, v8, 0xf0

    int-to-byte v8, v8

    :try_start_7a
    invoke-virtual {p2, v1, v8}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;
    :try_end_7d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_7a .. :try_end_7d} :catch_9c

    .line 817
    add-int/lit8 v1, v7, 0x1

    .end local v7    # "outIx":I
    .restart local v1    # "outIx":I
    ushr-int/lit8 v8, v5, 0xc

    and-int/lit8 v8, v8, 0x3f

    or-int/2addr v8, v3

    int-to-byte v8, v8

    :try_start_85
    invoke-virtual {p2, v7, v8}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;
    :try_end_88
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_85 .. :try_end_88} :catch_1d

    .line 818
    add-int/lit8 v7, v1, 0x1

    .end local v1    # "outIx":I
    .restart local v7    # "outIx":I
    ushr-int/lit8 v8, v5, 0x6

    and-int/lit8 v8, v8, 0x3f

    or-int/2addr v8, v3

    int-to-byte v8, v8

    :try_start_90
    invoke-virtual {p2, v1, v8}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 819
    and-int/lit8 v1, v5, 0x3f

    or-int/2addr v1, v3

    int-to-byte v1, v1

    invoke-virtual {p2, v7, v1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;
    :try_end_9a
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_90 .. :try_end_9a} :catch_9c

    move v1, v7

    goto :goto_c1

    .line 825
    .end local v4    # "c":C
    .end local v5    # "codePoint":I
    .end local v6    # "low":C
    :catch_9c
    move-exception v3

    move v1, v7

    goto :goto_cc

    .line 812
    .end local v7    # "outIx":I
    .restart local v1    # "outIx":I
    .restart local v4    # "c":C
    :cond_9f
    :try_start_9f
    new-instance v3, Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;

    invoke-direct {v3, v2, v0}, Landroid/net/http/internal/com/google/protobuf/Utf8$UnpairedSurrogateException;-><init>(II)V

    .end local v0    # "inLength":I
    .end local v1    # "outIx":I
    .end local v2    # "inIx":I
    .end local p0    # "this":Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;
    .end local p1    # "in":Ljava/lang/String;
    .end local p2    # "out":Ljava/nio/ByteBuffer;
    throw v3
    :try_end_a5
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_9f .. :try_end_a5} :catch_1d

    .line 802
    .restart local v0    # "inLength":I
    .restart local v1    # "outIx":I
    .restart local v2    # "inIx":I
    .restart local p0    # "this":Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;
    .restart local p1    # "in":Ljava/lang/String;
    .restart local p2    # "out":Ljava/nio/ByteBuffer;
    :cond_a5
    :goto_a5
    add-int/lit8 v5, v1, 0x1

    .end local v1    # "outIx":I
    .local v5, "outIx":I
    ushr-int/lit8 v6, v4, 0xc

    or-int/lit16 v6, v6, 0xe0

    int-to-byte v6, v6

    :try_start_ac
    invoke-virtual {p2, v1, v6}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;
    :try_end_af
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_ac .. :try_end_af} :catch_4f

    .line 803
    add-int/lit8 v1, v5, 0x1

    .end local v5    # "outIx":I
    .restart local v1    # "outIx":I
    ushr-int/lit8 v6, v4, 0x6

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v6, v3

    int-to-byte v6, v6

    :try_start_b7
    invoke-virtual {p2, v5, v6}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 804
    and-int/lit8 v5, v4, 0x3f

    or-int/2addr v5, v3

    int-to-byte v5, v5

    invoke-virtual {p2, v1, v5}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    .line 786
    :goto_c1
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_29

    .line 824
    .end local v4    # "c":C
    :cond_c7
    invoke-static {p2, v1}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->position(Ljava/nio/Buffer;I)V
    :try_end_ca
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_b7 .. :try_end_ca} :catch_1d

    .line 833
    nop

    .line 834
    return-void

    .line 830
    .local v3, "e":Ljava/lang/IndexOutOfBoundsException;
    :goto_cc
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    sub-int v5, v1, v5

    add-int/lit8 v5, v5, 0x1

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/2addr v4, v5

    .line 831
    .local v4, "badWriteIndex":I
    new-instance v5, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Failed writing "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 832
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " at index "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v5
.end method

.method abstract blacklist encodeUtf8Direct(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
.end method

.method final blacklist isValidUtf8(Ljava/nio/ByteBuffer;II)Z
    .registers 6
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "index"    # I
    .param p3, "limit"    # I

    .line 395
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->partialIsValidUtf8(ILjava/nio/ByteBuffer;II)I

    move-result v1

    if-nez v1, :cond_8

    const/4 v0, 0x1

    :cond_8
    return v0
.end method

.method final blacklist isValidUtf8([BII)Z
    .registers 6
    .param p1, "bytes"    # [B
    .param p2, "index"    # I
    .param p3, "limit"    # I

    .line 368
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->partialIsValidUtf8(I[BII)I

    move-result v1

    if-nez v1, :cond_8

    const/4 v0, 0x1

    :cond_8
    return v0
.end method

.method final blacklist partialIsValidUtf8(ILjava/nio/ByteBuffer;II)I
    .registers 9
    .param p1, "state"    # I
    .param p2, "buffer"    # Ljava/nio/ByteBuffer;
    .param p3, "index"    # I
    .param p4, "limit"    # I

    .line 406
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 407
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    .line 408
    .local v0, "offset":I
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    add-int v2, v0, p3

    add-int v3, v0, p4

    invoke-virtual {p0, p1, v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->partialIsValidUtf8(I[BII)I

    move-result v1

    return v1

    .line 409
    .end local v0    # "offset":I
    :cond_17
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 410
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->partialIsValidUtf8Direct(ILjava/nio/ByteBuffer;II)I

    move-result v0

    return v0

    .line 412
    :cond_22
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->partialIsValidUtf8Default(ILjava/nio/ByteBuffer;II)I

    move-result v0

    return v0
.end method

.method abstract blacklist partialIsValidUtf8(I[BII)I
.end method

.method final blacklist partialIsValidUtf8Default(ILjava/nio/ByteBuffer;II)I
    .registers 12
    .param p1, "state"    # I
    .param p2, "buffer"    # Ljava/nio/ByteBuffer;
    .param p3, "index"    # I
    .param p4, "limit"    # I

    .line 426
    if-eqz p1, :cond_95

    .line 434
    if-lt p3, p4, :cond_5

    .line 435
    return p1

    .line 438
    :cond_5
    int-to-byte v0, p1

    .line 440
    .local v0, "byte1":B
    const/16 v1, -0x20

    const/4 v2, -0x1

    const/16 v3, -0x41

    if-ge v0, v1, :cond_1f

    .line 445
    const/16 v1, -0x3e

    if-lt v0, v1, :cond_1e

    add-int/lit8 v1, p3, 0x1

    .line 447
    .end local p3    # "index":I
    .local v1, "index":I
    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p3

    if-le p3, v3, :cond_1b

    move p3, v1

    goto :goto_1e

    :cond_1b
    move p3, v1

    goto/16 :goto_95

    .line 448
    .end local v1    # "index":I
    .restart local p3    # "index":I
    :cond_1e
    :goto_1e
    return v2

    .line 450
    :cond_1f
    const/16 v4, -0x10

    if-ge v0, v4, :cond_52

    .line 454
    shr-int/lit8 v4, p1, 0x8

    not-int v4, v4

    int-to-byte v4, v4

    .line 455
    .local v4, "byte2":B
    if-nez v4, :cond_37

    .line 456
    add-int/lit8 v5, p3, 0x1

    .end local p3    # "index":I
    .local v5, "index":I
    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    .line 457
    if-lt v5, p4, :cond_36

    .line 458
    invoke-static {v0, v4}, Landroid/net/http/internal/com/google/protobuf/Utf8;->-$$Nest$smincompleteStateFor(II)I

    move-result p3

    return p3

    .line 457
    :cond_36
    move p3, v5

    .line 461
    .end local v5    # "index":I
    .restart local p3    # "index":I
    :cond_37
    if-gt v4, v3, :cond_51

    const/16 v5, -0x60

    if-ne v0, v1, :cond_3f

    if-lt v4, v5, :cond_51

    :cond_3f
    const/16 v1, -0x13

    if-ne v0, v1, :cond_45

    if-ge v4, v5, :cond_51

    :cond_45
    add-int/lit8 v1, p3, 0x1

    .line 467
    .end local p3    # "index":I
    .restart local v1    # "index":I
    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p3

    if-le p3, v3, :cond_4f

    move p3, v1

    goto :goto_51

    .line 470
    .end local v4    # "byte2":B
    :cond_4f
    move p3, v1

    goto :goto_95

    .line 468
    .end local v1    # "index":I
    .restart local v4    # "byte2":B
    .restart local p3    # "index":I
    :cond_51
    :goto_51
    return v2

    .line 474
    .end local v4    # "byte2":B
    :cond_52
    shr-int/lit8 v1, p1, 0x8

    not-int v1, v1

    int-to-byte v1, v1

    .line 475
    .local v1, "byte2":B
    const/4 v4, 0x0

    .line 476
    .local v4, "byte3":B
    if-nez v1, :cond_68

    .line 477
    add-int/lit8 v5, p3, 0x1

    .end local p3    # "index":I
    .restart local v5    # "index":I
    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    .line 478
    if-lt v5, p4, :cond_66

    .line 479
    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/Utf8;->-$$Nest$smincompleteStateFor(II)I

    move-result p3

    return p3

    .line 478
    :cond_66
    move p3, v5

    goto :goto_6b

    .line 482
    .end local v5    # "index":I
    .restart local p3    # "index":I
    :cond_68
    shr-int/lit8 v5, p1, 0x10

    int-to-byte v4, v5

    .line 484
    :goto_6b
    if-nez v4, :cond_7b

    .line 485
    add-int/lit8 v5, p3, 0x1

    .end local p3    # "index":I
    .restart local v5    # "index":I
    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    .line 486
    if-lt v5, p4, :cond_7a

    .line 487
    invoke-static {v0, v1, v4}, Landroid/net/http/internal/com/google/protobuf/Utf8;->-$$Nest$smincompleteStateFor(III)I

    move-result p3

    return p3

    .line 486
    :cond_7a
    move p3, v5

    .line 495
    .end local v5    # "index":I
    .restart local p3    # "index":I
    :cond_7b
    if-gt v1, v3, :cond_94

    shl-int/lit8 v5, v0, 0x1c

    add-int/lit8 v6, v1, 0x70

    add-int/2addr v5, v6

    shr-int/lit8 v5, v5, 0x1e

    if-nez v5, :cond_94

    if-gt v4, v3, :cond_94

    add-int/lit8 v5, p3, 0x1

    .line 504
    .end local p3    # "index":I
    .restart local v5    # "index":I
    invoke-virtual {p2, p3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p3

    if-le p3, v3, :cond_92

    move p3, v5

    goto :goto_94

    :cond_92
    move p3, v5

    goto :goto_95

    .line 505
    .end local v5    # "index":I
    .restart local p3    # "index":I
    :cond_94
    :goto_94
    return v2

    .line 511
    .end local v0    # "byte1":B
    .end local v1    # "byte2":B
    .end local v4    # "byte3":B
    :cond_95
    :goto_95
    invoke-static {p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/Utf8$Processor;->partialIsValidUtf8(Ljava/nio/ByteBuffer;II)I

    move-result v0

    return v0
.end method

.method abstract blacklist partialIsValidUtf8Direct(ILjava/nio/ByteBuffer;II)I
.end method
